require 'httparty'

class WeatherFetcher
  include HTTParty
  base_uri 'https://api.open-meteo.com/v1'

  def fetch_by_zip(zip)
    coords = geocode(zip)
    return "Não foi possível obter coordenadas para #{zip}" unless coords

    lat, lon, address = coords[:lat], coords[:lon], coords[:address]

    response = self.class.get("/forecast", query: {
      latitude: lat,
      longitude: lon,
      current_weather: true,
      daily: "temperature_2m_max,temperature_2m_min",
      timezone: "auto"
    })

    return "Erro Open-Meteo: #{response.code}" unless response.code == 200

    data = response.parsed_response

    {
      provider: "open-meteo",
      location_name: address,
      current_temp: data.dig("current_weather", "temperature"),
      high: data.dig("daily", "temperature_2m_max")&.first,
      low: data.dig("daily", "temperature_2m_min")&.first,
      forecast: format_forecast(data["daily"])
    }
  end

  private

  def geocode(zip)
    result = Geocoder.search(zip).first
    return nil unless result

    {
      lat: result.latitude,
      lon: result.longitude,
      address: result.address
    }
  end

  def format_forecast(daily_data)
    return [] unless daily_data

    dates = daily_data["time"]
    maxes = daily_data["temperature_2m_max"]
    mins = daily_data["temperature_2m_min"]

    dates.each_with_index.map do |date, i|
      {
        date: date,
        temp_max: maxes[i],
        temp_min: mins[i]
      }
    end
  end
end
