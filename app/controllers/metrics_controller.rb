# frozen_string_literal: true

class MetricsController < ApplicationController
  before_action :cache_values, only: :store_value

  def store_value
    render json: { message: I18n.t('metrics.processing_done') }, status: :ok
  end

  def sum
    render json: { value: sum_cached_values(permitted_params[:key]) }, status: :ok
  end

  private

  def permitted_params
    params.permit(:key, :value)
  end

  def cache_values
    existing_value = Rails.cache.read(permitted_params[:key]).presence || []
    existing_value << { value: permitted_params[:value]&.round, timestamp: Time.current }

    Rails.cache.write(permitted_params[:key], existing_value, { expires_in: 1.hour })
  end

  def sum_cached_values(key)
    CalculateSum.new(key).call
  end
end
