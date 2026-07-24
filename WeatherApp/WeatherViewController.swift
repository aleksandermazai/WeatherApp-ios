import Foundation
import UIKit

class WeatherViewController: UIViewController {
    
    var location: String? {
        didSet {
            guard isViewLoaded, let location = self.location else { return }
            self.locationLabel?.text = location
        }
    }
    
    @IBOutlet private weak var locationLabel: UILabel!
    
    var temperature: Int? {
        didSet {
            guard isViewLoaded, let temperature = self.temperature else { return }
            self.temperatureLabel?.text = "\(temperature)°"
        }
    }
    
    @IBOutlet private weak var temperatureLabel: UILabel!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        if let location = location {
            locationLabel.text = location
        }
        if let temperature = temperature {
            temperatureLabel.text = "\(temperature)°"
        }
    }
    
    @IBAction func didTapRefreshButton(_ sender: Any) {
        self.didRequestRefresh?()

    }
    var didRequestRefresh: (() -> Void)?
}
