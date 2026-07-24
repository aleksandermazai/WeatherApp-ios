import Foundation

struct LocationModel: Codable {
    var name: String
}

struct CurrentModel: Codable {
    var temp_c: Double
}

struct WeatherResponse: Codable {
    var location: LocationModel
    var current: CurrentModel
}
