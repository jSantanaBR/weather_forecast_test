json.extract! forecast, :id, :address, :zip, :cached, :created_at, :updated_at
json.url forecast_url(forecast, format: :json)
