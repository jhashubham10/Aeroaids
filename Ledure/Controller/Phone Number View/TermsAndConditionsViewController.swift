
import UIKit

class TermsAndConditionsViewController: UIViewController {
    @IBOutlet weak var termsTextView: UITextView!  // Connect this from the storyboard

    var termsDescription: String?  // This will hold the fetched data
    
    override func viewDidLoad() {
        super.viewDidLoad()
        navigationController?.title = "Terms & Conditions"
        
        termsTextView.text = termsDescription ?? "No data available"
    }

}
