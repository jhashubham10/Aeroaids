//
//  AttendanceLocationImageShowViewController.swift
//  ledure
//
//  Created by Abhay on 02/11/24.
//

import UIKit

class AttendanceLocationImageShowViewController: UIViewController {
    
    var nav: UINavigationController?
    var locationData: String?
    
    @IBOutlet weak var locationLbl: UILabel!
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        setLocation(location: locationData ?? "No location Found")
    }
    func setLocation(location: String) {
        locationLbl.text = location
    }

    @IBAction func crossBtnAction(_ sender: Any) {
        print("dismiss btn clicked")
        self.nav?.dismiss(animated: true)
    }
    @IBAction func crossActn(_ sender: UIButton) {
       
    }
}
