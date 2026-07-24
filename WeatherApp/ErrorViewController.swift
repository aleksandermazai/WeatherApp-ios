import Foundation
import UIKit

class ErrorViewController: UIViewController {
    
    @IBOutlet private weak var messageLabel: UILabel!
    @IBOutlet private weak var actionButton: UIButton!
    
    var message: String? {
        didSet {
            if isViewLoaded {
                messageLabel?.text = message
            }
        }
    }
    
    var actionButtonTitle: String? {
        didSet {
            if isViewLoaded {
                actionButton?.setTitle(actionButtonTitle, for: .normal)
            }
        }
    }
    
    var didRequestOpenSettings: (() -> Void)?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        messageLabel?.text = message
        
        if let actionButtonTitle = actionButtonTitle {
            actionButton?.setTitle(actionButtonTitle, for: .normal)
        }
    }
    
    @IBAction func didTapOpenSettingsButton(_ sender: Any) {
        self.didRequestOpenSettings?()
    }
}
