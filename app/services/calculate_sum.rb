# frozen_string_literal: true

class CalculateSum
  def initialize(key)
    @key = key
    @sum = 0
    @cached_data = []
    @data_to_remove = []
  end

  def call
    @cached_data = Rails.cache.read(@key)
    raise StandardError, I18n.t('metrics.not_data_error') unless @cached_data.present?

    calculate_sum
    override_cached_data

    @sum
  end

  private

  def calculate_sum
    @cached_data.each do |d|
      if d[:timestamp] > 1.hour.ago
        @sum += d[:value]
      else
        @data_to_remove << d
      end
    end
  end

  def override_cached_data
    @cached_data -= @data_to_remove

    Rails.cache.write(@key, @cached_data, { expires_in: 1.hour })
  end
end
