import Foundation
import UIKit
import SwiftLocation
import CoreLocation

class NavigationController: UINavigationController {
    
    var appState: AppState? {
        didSet {
            guard let appState = self.appState else { return }
            
            switch appState {
                
            case .retrievingLocation :
                self.showProcessScreen(withMessage: "Определяем ваше местоположение...")
                
                DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
                    Task {
                        let userLocation = await self.retrieveLocation()
                        
                        DispatchQueue.main.async {
                            if let userLocation = userLocation {
                                self.appState = .retrievingWeather(location: userLocation)
                            } else {
                                self.appState = .failedToRetrieveLocation
                            }
                        }
                    }
                }
                
                
            case .failedToRetrieveLocation :
                self.showError(withMessage: "Не удалось определить ваше местоположение", actionButtonTitle: "Открыть настройки") {
                    UIApplication.shared.open(URL(string: UIApplication.openSettingsURLString)!)
                }
                
            case .retrievingWeather(let location):
                showProcessScreen(withMessage: "Уточняем погоду для вашей локации...")
                
                Task {
                    let weather = await APIClient().fetchWeather(for: location)
                    
                    if let weather = weather {
                        self.appState = .weather(city: weather.location.name, temperature: Int(weather.current.temp_c))
                    } else {
                        self.appState = .failedToRetrieveWeather
                    }
                }
                
            case .failedToRetrieveWeather:
                self.showError(withMessage: "Не удалось связаться с сервером", actionButtonTitle: "Попробовать еще раз") {
                    self.appState = .retrievingLocation
                }
                
            case .weather(let city, let temperature):
                self.showWeather(forLocation: city, withTemperature: temperature) {
                    self.appState = .retrievingLocation
                }
             }
        }
    }
    
    private let location = Location()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        self.appState = .retrievingLocation
    }
    
    func showWeather(forLocation location: String, withTemperature temperature: Int, onRequestRefresh: @escaping () -> Void) {
        guard let vc = self.storyboard?.instantiateViewController(withIdentifier: "WeatherViewController") as? WeatherViewController else {
            return
        }
        
        vc.location = location
        vc.temperature = temperature
        vc.didRequestRefresh = onRequestRefresh
        
        self.viewControllers = [vc]
    }
    
    func showProcessScreen(withMessage message: String) {
        guard let vc = self.storyboard?.instantiateViewController(withIdentifier: "ProcessViewController") as? ProcessViewController else {
            return
        }
        
        vc.message = message
        
        self.viewControllers = [vc]
    }
    
    func showError(withMessage message: String, actionButtonTitle: String, onTappedActionButton: @escaping () -> Void) {
        guard let vc = self.storyboard?.instantiateViewController(withIdentifier: "ErrorViewController") as? ErrorViewController else {
            return
        }
        
        vc.message = message
        vc.actionButtonTitle = actionButtonTitle
        vc.didRequestOpenSettings = onTappedActionButton
        self.viewControllers = [vc]
    }
    
    private func retrieveLocation() async -> CLLocationCoordinate2D? {
        do{
            try await self.location.requestPermission(.whenInUse)
            let result = try await self.location.requestLocation().location?.coordinate
            return result
        } catch {
            return nil
        }
    }
}
