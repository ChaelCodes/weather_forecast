# frozen_string_literal: true

require 'rails_helper'

RSpec.describe 'Forecasts', type: :request do
  describe 'GET /show' do
    it 'returns http success' do
      get '/forecasts/30319'
      expect(response).to have_http_status(:success)
    end

    context 'with invalid postal code' do
      it 'redirects to new page', :skip do
        get '/forecasts/hello'
        expect(response).to redirect_to(new_forecast_path)
      end
    end
  end

  describe 'GET /new' do
    it 'returns http success' do
      get '/forecasts/new'
      expect(response).to have_http_status(:success)
    end
  end

  describe 'POST /create' do
    it 'returns http success' do
      post '/forecasts', params: { postal_code: '30319' }
      expect(response).to redirect_to(forecast_path("30319"))
    end

    context 'with blank postal code' do
      it 'redirects to new page, and reports error', :aggregate_failures do
        post '/forecasts', params: { postal_code: '' }
        expect(response).to redirect_to(new_forecast_path)
        expect(flash[:alert]).to eq('Nothing to geocode')
      end
    end

    context 'with invalid postal code' do
      it 'redirects to new page, and reports error', :aggregate_failures do
        post '/forecasts', params: { postal_code: 'hello' }
        expect(response).to redirect_to(new_forecast_path)
        expect(flash[:alert]).to eq('Postal code not found - try again.')
      end
    end
  end
end
