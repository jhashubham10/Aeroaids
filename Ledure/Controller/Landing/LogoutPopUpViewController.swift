//
//  LogoutPopUpViewController.swift
//  DMSApp
//
//  Created by mac on 06/02/24.
//

import UIKit

protocol dismiisViewLogout{
    
    func dissmisView()
    
}
class LogoutPopUpViewController: UIViewController {

 
    @IBOutlet weak var LoginBoxView: UIView!
    var delegate : dismiisViewLogout?
    override func viewDidLoad() {
        super.viewDidLoad()

        LoginBoxView.layer.cornerRadius = 10
        LoginBoxView.layer.borderColor = UIColor.lightGray.cgColor
        LoginBoxView.layer.borderWidth = 0.5

        // Do any additional setup after loading the view.
    }
    
    
    
    @IBAction func LogOutBttnActions(_ sender: UIButton) {
        
        self.delegate?.dissmisView()
        self.dismiss(animated: true)
        
    }
    
    @IBAction func CancelBttnActions(_ sender: UIButton) {
        self.dismiss(animated: true)
    }
    
    

}
