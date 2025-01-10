//
//  AddsPopUpViewController.swift
//  DMSApp
//
//  Created by mac on 06/02/24.
//

import UIKit

class AddsPopUpViewController: UIViewController {
    @IBOutlet weak var LoginBoxView: UIView!

    @IBOutlet weak var AddsImageView: UIImageView!
    var ImageURL = ""
    
    override func viewDidLoad() {
        super.viewDidLoad()
        LoginBoxView.layer.cornerRadius = 15
        let imageURLString = DEVELOPMENT_WEBSERVICES_BASEURL + ImageURL
        self.showLoader()

        if let imageURL = URL(string: imageURLString) {
            URLSession.shared.dataTask(with: imageURL) { [weak self] data, response, error in
                if let error = error {
                    print("Error loading image: \(error.localizedDescription)")
                } else if let data = data, let image = UIImage(data: data) {
                    // Update the UI on the main queue
                    DispatchQueue.main.async {
                        self?.AddsImageView.image = image
                        self?.AddsImageView.contentMode = .scaleAspectFit
                        self?.AddsImageView.clipsToBounds = true
                    }
                }
            }.resume()
        }
        self.hideLoader()

    }

    @IBAction func ClossBttnAction(_ sender: UIButton) {
        self.dismiss(animated: false)
    }
}
