import UIKit

extension UIViewController {
    
    /// Adds a custom back button to the navigation bar with the given image.
    func addCustomBackButton(imageName: String = "ArrowBackwhiteButton") {
        // Load the image and ensure it renders in its original form
        let image = UIImage(named: imageName)?.withRenderingMode(.alwaysOriginal)
        
        // Create the custom back button item
        let backButton = UIBarButtonItem(image: image, style: .plain, target: self, action: #selector(customBackButtonTapped))
        
        // Set it as the left bar button item
        self.navigationItem.leftBarButtonItem = backButton
    }
    
    /// Action for the custom back button, mimicking the default back button behavior.
    @objc private func customBackButtonTapped() {
        self.navigationController?.popViewController(animated: true)
    }
}
