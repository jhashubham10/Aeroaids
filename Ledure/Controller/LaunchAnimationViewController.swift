import UIKit

class LaunchAnimationViewController: UIViewController {
    private let gifImageView = UIImageView()

    override func viewDidLoad() {
        super.viewDidLoad()
        setupGifImageView()
        playGifAnimation()
    }

    private func setupGifImageView() {
        gifImageView.frame = view.bounds
        gifImageView.contentMode = .scaleAspectFill
        gifImageView.clipsToBounds = true
        view.addSubview(gifImageView)
    }

    private func playGifAnimation() {
        gifImageView.loadGif(named: "launchAnimation")

        // Adjust the time for the GIF duration (change to desired duration)
        DispatchQueue.main.asyncAfter(deadline: .now() + 3.0) {
            self.transitionToMainScreen()
        }
    }

    private func transitionToMainScreen() {
        // Create the PhoneNumberViewController
       // let phoneNumberVC = PhoneNumberViewController()

        // Initialize the navigation controller with the PhoneNumberViewController
      //  let navController = UINavigationController(rootViewController: phoneNumberVC)

        // Present the navigation controller
      //  navController.modalPresentationStyle = .fullScreen
      //  navController.pushViewController(phoneNumberVC, animated:true)
    //  present(navController, animated: true, completion: nil)
    }
}
class CustomTextfield:UITextField{
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)!
//        self.increasePointSize()
        guard let kNavTitleColor = AppColor.app_BlackPrimary else { return }
        self.setPlaceholderColor(color: kNavTitleColor)
        self.autocorrectionType = .no
        if self.tag == 11{
            self.increasePointSize()
        }
    }
    
    func increasePointSize(){
        if (UIScreen.main.bounds.height != 568) // Only need code if not on original design size.
        {
            let scaleFactor: CGFloat = CGFloat(UIScreen.main.bounds.width) / 320
            let fontSize = CGFloat(self.font!.pointSize * scaleFactor)
            self.font = self.font?.withSize(fontSize)
        }
  
    }
    func setPlaceholderColor(color:UIColor){
        self.attributedPlaceholder = NSAttributedString(string: self.placeholder ?? "",
        attributes: [NSAttributedString.Key.foregroundColor: color])
    }
    
}



