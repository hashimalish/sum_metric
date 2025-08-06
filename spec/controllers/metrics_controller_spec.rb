# frozen_string_literal: true

require 'rails_helper'

RSpec.describe MetricsController, type: :controller do
  it 'Stores the key value in cache' do
    post :store_value, params: { key: 'active', value: 40 }, as: :json
    expect(response).to have_http_status(:ok)
  end

  it 'Value should be rounded to nearest integer' do
    post :store_value, params: { key: 'value_test', value: 40.4 }, as: :json
    expect(response).to have_http_status(:ok)

    cached_value = Rails.cache.read('value_test')&.last
    expect(cached_value[:value]).to eql(40)
  end

  it 'Returns OK when key is present in cache' do
    Rails.cache.write('active', [{ value: 40, timestamp: Time.current }], { expires_in: 1.hour })

    get :sum, params: { key: 'active' }, as: :json
    expect(response).to have_http_status(:ok)
  end

  it 'Returns total value' do
    Rails.cache.write('active', [{ value: 40, timestamp: Time.current }, { value: 30, timestamp: Time.current }],
                      { expires_in: 1.hour })

    get :sum, params: { key: 'active' }, as: :json
    parsed_resp = JSON.parse(response.body)
    expect(parsed_resp['value']).to eql(70)
  end

  it 'Returns total of values stored within last hour' do
    Rails.cache.write('active', [{ value: 40, timestamp: Time.current }, { value: 30, timestamp: 2.hours.ago }],
                      { expires_in: 1.hour })

    get :sum, params: { key: 'active' }, as: :json
    parsed_resp = JSON.parse(response.body)
    expect(parsed_resp['value']).to eql(40)
  end

  it 'Returns error if key is not present in cache' do
    Rails.cache.write('active', [{ value: 40, timestamp: Time.current }], { expires_in: 1.hour })

    get :sum, params: { key: 'active_visitors' }, as: :json
    expect(response).to have_http_status(:not_found)
  end
end
