module ExceptionHandler
  extend ActiveSupport::Concern

  included do
    rescue_from StandardError do |e|
      render json: { message: "Error: #{e}" }, status: :not_found
    end
  end
end
