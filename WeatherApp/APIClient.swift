import Foundation
import CoreLocation
import Alamofire

class APIClient {
    private static let API_KEY = "1d8a5233e8d54c28945151857262007"
    
    func fetchWeather(for location: CLLocationCoordinate2D) async -> WeatherResponse? {
        let urlString = "https://api.weatherapi.com/v1/current.json?key=\(Self.API_KEY)&q=\(location.latitude),\(location.longitude)"
        
        do {
            let data = try await AF.request(urlString).serializingData().value
            let decoder = JSONDecoder()
            return try decoder.decode(WeatherResponse.self, from: data)
        } catch {
            return nil
        }
    }
}
