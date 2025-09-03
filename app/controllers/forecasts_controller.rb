# frozen_string_literal: true

class ForecastsController < ApplicationController
  before_action :fetch_weather, only: [:create, :show]

  def new; end

  def create
    redirect_to new_forecast_path and return unless @weather.present?
    redirect_to forecast_path(params[:postal_code])
  end

  def show
    redirect_to new_forecast_path and return unless @weather.present? 
  end

  private

  # Fetches the weather for the given postal code, with caching and error handling.
  # Caches the result for 30 minutes to reduce API calls.
  def fetch_weather
    cache_key = "#{params[:postal_code]}/weather"
    begin
      @weather = Rails.cache.fetch(cache_key, expires_in: 30.minutes) do
        OpenWeather::Client.new.current_weather(zip: params[:postal_code])
      end
    rescue Faraday::ResourceNotFound
      flash[:alert] = 'Postal code not found - try again.'
      Rails.cache.delete(cache_key)
    rescue Faraday::ConnectionFailed
      flash[:alert] = 'Unable to connect to weather service - try again later.'
      Rails.cache.delete(cache_key)
    rescue OpenWeather::Errors::Fault => e
      flash[:alert] = e.message
      Rails.cache.delete(cache_key)
    end
  end

  def to_param
    "#{params[:postal_code]}-#{params.dig(:country_code, 'US')}"
  end
end
