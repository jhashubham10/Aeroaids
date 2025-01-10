//
//  AttendanceImageListViewController.swift
//  ledure
//
//  Created by Abhay on 03/11/24.
//

import UIKit

class AttendanceImageListViewController: UIViewController {

    var nav: UINavigationController?
    var imageData: String?
    
    @IBOutlet weak var mainVw: UIView!
    @IBOutlet weak var imageView: UIImageView!
    
    override func viewDidLoad() {
        super.viewDidLoad()

       
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        setimage(url: imageData ?? "No image Found")
    }
    func setimage(url: String) {
        showLoader()
        if let imageURL = URL(string: DEVELOPMENT_WEBSERVICES_BASEURL + url) {
           
            URLSession.shared.dataTask(with: imageURL) { [weak self] data, response, error in
                if let error = error {
                    print("Error loading image: \(error.localizedDescription)")
                } else if let data = data, let image = UIImage(data: data) {
                    self?.hideLoader()
                    DispatchQueue.main.async {
                        self?.imageView.image = image
//                        self?.ItemImageView.contentMode = .scaleAspectFill
                        self?.imageView.clipsToBounds = true
                    }
                }
            }.resume()
        }
        
    }

    @IBAction func crossBtnAction(_ sender: Any) {
        print("dismiss btn clicked")
        self.nav?.dismiss(animated: true)
    }
}
