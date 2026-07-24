import Foundation
import UIKit

class ProcessViewController: UIViewController {
    
    @IBOutlet private weak var messageLabel: UILabel!
    
    var message: String? {
        didSet {
            if isViewLoaded {
                messageLabel?.text = message
            }
        }
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        messageLabel?.text = message
    }
}
