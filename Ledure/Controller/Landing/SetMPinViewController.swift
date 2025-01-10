//
//  SetMPinViewController.swift
//  DMS
//
//  Created by mac on 06/02/24.
//

 

import UIKit
import AppTrackingTransparency
import AdSupport

class SetMPinViewController: UIViewController {

    @IBOutlet weak var MPinTextField: UITextField!
    @IBOutlet weak var ConfirmMPinTextField: UITextField!

    @IBOutlet weak var ContinueBttn: UIButton!
    @IBOutlet weak var LoginBoxView: UIView!
    @IBOutlet weak var MPINInputView: UIView!
    @IBOutlet weak var ConfirmMPINInputView: UIView!
    var modelObj = modelClass()
    var phoneNumber = ""
  //  var viewModel = LoginViewModel()

    override func viewDidLoad() {
        super.viewDidLoad()
        DesignViewUpdate()
        MPinTextField.delegate = self
        MPinTextField.keyboardType = .numberPad
        ConfirmMPinTextField.delegate = self
        ConfirmMPinTextField.keyboardType = .numberPad
        MPinTextField.text = modelObj.setpin
        ConfirmMPinTextField.text = modelObj.confirmSetPin
        MPinTextField.delegate = self
        ConfirmMPinTextField.delegate = self
        MPinTextField.tag = 100
        ConfirmMPinTextField.tag = 101
        StatusBar()
        getProfileApi()
        // Do any additional setup after loading the view.
    }
    
    func DesignViewUpdate() {
        
        ContinueBttn.layer.cornerRadius = 20
      
        MPINInputView.layer.cornerRadius = 5
        MPINInputView.layer.borderColor = UIColor.lightGray.cgColor
        MPINInputView.layer.borderWidth = 0.75

        ConfirmMPINInputView.layer.cornerRadius = 5
        ConfirmMPINInputView.layer.borderColor = UIColor.lightGray.cgColor
        ConfirmMPINInputView.layer.borderWidth = 0.75
       
        LoginBoxView.layer.cornerRadius = 15
        LoginBoxView.layer.borderColor = UIColor.lightGray.cgColor
        LoginBoxView.layer.borderWidth = 0.5
        
    }

    @IBAction func BackBttnAction(_ sender: UIButton) {
     //    self.dismiss(animated: true)
        self.navigationController?.popViewController(animated: true)
    }
    
    
    @IBAction func SendOTPBttnAction(_ sender: UIButton) {
 
        if MPinTextField.text == ""{
            AlertController.alert(message: "Enter Pin")
        }else if ConfirmMPinTextField.text == ""{
            AlertController.alert(message: "Enter Confirm Pin")
        }else if MPinTextField.text!.count < 4{
            AlertController.alert(message: "Enter 4 Digits Pin")
        }
        else if MPinTextField.text != ConfirmMPinTextField.text{
            AlertController.alert(message: "Please Enter Same Confirm Pin")
        }else{
            
            API_SETUSER_ACTIVE()
            
//            let imageDataDict:[String: Bool] = ["isForGotPIN": false]
//
//            UserDefaults.standard.set(ConfirmMPinTextField.text, forKey: "PINVALUE")
//            UserDefaults.standard.synchronize()
//            NotificationCenter.default.post(name: NSNotification.Name(rawValue: "UpdateHomeScreenAfterPINVerification") , object: nil, userInfo: imageDataDict)
//            self.dismiss(animated: true)
        }
    }
}
 
//MARK:- Should Change characters validations
extension SetMPinViewController: UITextFieldDelegate{
    
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool{
        
        if let text = textField.text as NSString? {
            
            let txtAfterUpdate = text.replacingCharacters(in: range, with: string)
            let numUpdate = txtAfterUpdate.count
            if numUpdate > 4 {
                return false
            }
            
            switch textField.tag - 100 {
                
            case 0:
                
                modelObj.setpin = txtAfterUpdate
                
                if numUpdate > 4
                {
                    return false
 
                }
                
               
                
            case 1:
                
                modelObj.confirmSetPin = txtAfterUpdate
                
                if numUpdate > 4
                {
                    return false
                }
                
                
            default:
                
                break
                
            }
        }
        
        return true
    }
    
    //MARK:- STATUS BAR
    func StatusBar(){
        if #available(iOS 13, *) {
 
            let window = UIApplication.shared.windows.first
            let topPadding = window?.safeAreaInsets.top
            let statusBar = UIView(frame: CGRect(x: 0, y: 0, width: UIScreen.main.bounds.size.width, height: topPadding ?? 0.0))
              statusBar.backgroundColor = UIColor(named: "ThemeColor")
             UIApplication.shared.windows.filter {$0.isKeyWindow}.first?.addSubview(statusBar)
            
        } else {
            // ADD THE STATUS BAR AND SET A CUSTOM COLOR
            let statusBar: UIView = UIApplication.shared.value(forKey: "statusBar") as! UIView
            if statusBar.responds(to:#selector(setter: UIView.backgroundColor)) {
                statusBar.backgroundColor = UIColor(named: "ThemeColor")
            }
        }
    }
}

extension SetMPinViewController{
    
    func API_SETUSER_ACTIVE(){
        
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd HH:mm:ss"
        let currentDate = formatter.string(from: Date())

        var uniqueIdentifier1 = ""
        // Usage
        if let uniqueIdentifier = getUniqueDeviceIdentifier() {
            print("Unique Device Identifier: \(uniqueIdentifier)")
             uniqueIdentifier1 = uniqueIdentifier
        } else {
            print("Failed to retrieve unique identifier")
        }
        
        var requestDic = [String:Any]()
        requestDic = ["SalesEmployeeCode": singleton().SalesEmployeeCode,
           "type": "login",
           "device_id": uniqueIdentifier1,
           "device_name": "galaxy",
           "timestamp": currentDate
        ]  as [String : Any]
           
        print("Req is  ==\(requestDic)")
        Debug.log("Req is  ==\(requestDic)")
        ServiceHelper.request(requestDic, method: .post, apiName: API_USER_ACTIVE_STATUS, hudType: .simple) {(result, error, code) in
            
            if result == nil{  AlertController.alert(title: "", message: "Something went wrong.");return}
            
            let responseDict = result as! [String:Any]
            let responseCode = responseDict.validatedValue("status", expected: 0 as AnyObject) as! Int
            let responseMessagefromServer = responseDict.validatedValue("message", expected: "" as AnyObject) as! String
            if responseCode == 200
            {
                
                Debug.log("Response  is  ==\(responseDict)")

                let imageDataDict:[String: Bool] = ["isForGotPIN": false]
                
                let resultsTempDict = responseDict.validatedValue("data", expected: [[:]] as AnyObject) as! [[String : Any]]

                let tokenData = resultsTempDict[0].validatedValue("token", expected: "" as AnyObject) as! String
                            
                UserDefaults.standard.set(tokenData, forKey: "tokenData")
                print("Token data is == \(tokenData)")
                
                UserDefaults.standard.set(self.ConfirmMPinTextField.text, forKey: "PINVALUE")
                UserDefaults.standard.synchronize()
                NotificationCenter.default.post(name: NSNotification.Name(rawValue: "UpdateHomeScreenAfterPINVerification") , object: nil, userInfo: imageDataDict)
                let appDell =  UIApplication.shared.delegate as! AppDelegate
                self.dismiss(animated: false)
               // appDell.setTabBarDashboard(selectInd: 2)
            }
            else
            {
                AlertController.alert(message: responseMessagefromServer)
            }
        }
    }
    
    
    
    func getUniqueDeviceIdentifier() -> String? {
        guard let vendorIdentifier = UIDevice.current.identifierForVendor?.uuidString else {
            return nil
        }

        if #available(iOS 14, *) {
            // Use AppTrackingTransparency to check tracking authorization status
            let trackingAuthorizationStatus = ATTrackingManager.trackingAuthorizationStatus
            if trackingAuthorizationStatus == .authorized || trackingAuthorizationStatus == .notDetermined {
                // If tracking is authorized or not determined, use the advertising identifier
                let advertisingIdentifier = ASIdentifierManager.shared().advertisingIdentifier.uuidString
                return vendorIdentifier + advertisingIdentifier
            }
        } else {
            // For iOS versions prior to iOS 14, just use the vendor identifier
            return vendorIdentifier
        }
        
        return vendorIdentifier
    }
    
}
