//
//  EnterMPinViewController.swift
//  DMS
//
//  Created by mac on 06/02/24.
//

import UIKit
import IQKeyboardManagerSwift
class EnterMPinViewController: UIViewController,UITextFieldDelegate {

    @IBOutlet weak var otp1: UITextField!
    @IBOutlet weak var otp2: UITextField!
    @IBOutlet weak var otp3: UITextField!
    @IBOutlet weak var otp4: UITextField!
    var modelObj = modelClass()

    @IBOutlet weak var AnimationImageView: UIImageView!
    @IBOutlet weak var ForgotPinBttn: UIButton!
    @IBOutlet weak var LoginBoxView: UIView!
    var MPinInputed = ""
    override func viewDidLoad() {
        super.viewDidLoad()
        IQKeyboardManager.shared.enable = true
        StatusBar()
        DesignViewUpdate()
        getProfileApi()
        // Do any additional setup after loading the view.
    }
    
    func DesignViewUpdate() {
        
        let imageData = try? Data(contentsOf: Bundle.main.url(forResource: "GIF_APP", withExtension: "gif")!)
           let advTimeGif = UIImage.gifImageWithData(imageData!)
           let imageView2 = UIImageView(image: advTimeGif)
        imageView2.frame = CGRect(x: 0.0, y: 0.0, width: (UIScreen.main.bounds.size.width), height: (UIScreen.main.bounds.size.height))
        AnimationImageView.addSubview(imageView2)
        
        LoginBoxView.layer.cornerRadius = 15
        LoginBoxView.layer.borderColor = UIColor.lightGray.cgColor
        LoginBoxView.layer.borderWidth = 0.5
        
        otp1.becomeFirstResponder()
        
        otp1.layer.shadowColor = UIColor(red: 0/255, green: 0/255, blue: 0/255, alpha: 1).cgColor
        otp1.layer.shadowRadius = 1
        otp1.layer.shadowOffset = CGSize(width: 0, height: 1.0)
        otp1.layer.shadowOpacity = 0.6
        otp1.layer.cornerRadius = 5
        
        otp2.layer.shadowColor = UIColor(red: 0/255, green: 0/255, blue: 0/255, alpha: 1).cgColor
        otp2.layer.shadowRadius = 1
        otp2.layer.shadowOffset = CGSize(width: 0, height: 1.0)
        otp2.layer.shadowOpacity = 0.6
        otp2.layer.cornerRadius = 5
        
        otp3.layer.shadowColor = UIColor(red: 0/255, green: 0/255, blue: 0/255, alpha: 1).cgColor
        otp3.layer.shadowRadius = 1
        otp3.layer.shadowOffset = CGSize(width: 0, height: 1.0)
        otp3.layer.shadowOpacity = 0.6
        otp3.layer.cornerRadius = 5
        
        otp4.layer.shadowColor = UIColor(red: 0/255, green: 0/255, blue: 0/255, alpha: 1).cgColor
        otp4.layer.shadowRadius = 1
        otp4.layer.shadowOffset = CGSize(width: 0, height: 1.0)
        otp4.layer.shadowOpacity = 0.6
        otp4.layer.cornerRadius = 5
        
        otp1.keyboardType = .phonePad
        otp1.textAlignment = .center
        otp1.delegate = self
        
        otp2.keyboardType = .phonePad
        otp2.textAlignment = .center
        otp2.delegate = self
        
        otp3.keyboardType = .phonePad
        otp3.textAlignment = .center
        otp3.delegate = self
        
        otp4.keyboardType = .phonePad
        otp4.textAlignment = .center
        otp4.delegate = self
        
        otp1.addTarget(self, action: #selector(textFieldDidChange(_:)), for: .editingChanged)
        otp2.addTarget(self, action: #selector(textFieldDidChange(_:)), for: .editingChanged)
        otp3.addTarget(self, action: #selector(textFieldDidChange(_:)), for: .editingChanged)
        otp4.addTarget(self, action: #selector(textFieldDidChange(_:)), for: .editingChanged)
          
    }
 
    // Handle text field editing changes
    @objc func textFieldDidChange(_ textField: UITextField) {
        if let text = textField.text {
            // If the text field has reached one character
            if text.count == 1 {
                switch textField {
                case otp1:
                    otp2.becomeFirstResponder()
                case otp2:
                    otp3.becomeFirstResponder()
                case otp3:
                    otp4.becomeFirstResponder()
                case otp4:
                    // Dismiss keyboard
                    textField.resignFirstResponder()
                    
                    // Check if all fields are filled
                    if !(otp1.text?.isEmpty ?? true) &&
                       !(otp2.text?.isEmpty ?? true) &&
                       !(otp3.text?.isEmpty ?? true) &&
                       !(otp4.text?.isEmpty ?? true) {
                        // All fields are filled, move to the next screen
  
                        let MpinValue = "\(self.otp1.text!)\(self.otp2.text!)\(self.otp3.text!)\(self.otp4.text!)"
                        self.MPinInputed = MpinValue
                            let appDell =  UIApplication.shared.delegate as! AppDelegate
                            if UserDefaults.standard.value(forKey: "PINVALUE") != nil {
                                let PINValue : String = UserDefaults.standard.value(forKey: "PINVALUE") as! String
                                if PINValue == self.MPinInputed {
                                    self.API_SETUSER_ACTIVE()
                                }else{
                                    AlertController.alert(message: "*Please enter correct pin.")
                                }
                            }
                    }
                default:
                    break
                }
            }
            
        }
    }
     
     
//    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
//        return textField.text?.count ?? 0 < 1
//    }

    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        // Check if the replacement string is empty (indicating text removal)
        if string.isEmpty {
            // Check if the current text field is already empty
            if textField.text?.isEmpty ?? true {
                // Move focus to the previous text field
                switch textField {
                case otp2:
                    otp1.becomeFirstResponder()
                case otp3:
                    otp2.becomeFirstResponder()
                case otp4:
                    otp3.becomeFirstResponder()
                default:
                    break
                }
            }
        }
        // Allow changes to be made
        return true
    }


    @IBAction func ForgotPinAction(_ sender: UIButton) {
        
            let appDell =  UIApplication.shared.delegate as! AppDelegate
            appDell.isPINVerified = false
            
            UserDefaults.standard.setValue(nil, forKey: "PINVALUE")
            UserDefaults.standard.synchronize()
            
            let imageDataDict:[String: Bool] = ["isForGotPIN": true]
            NotificationCenter.default.post(name: NSNotification.Name(rawValue: "UpdateHomeScreenAfterPINVerification") , object: nil, userInfo: imageDataDict)
        
            self.dismiss(animated: true)
        
    }
    
    func API_SETUSER_ACTIVE(){
        
      
        singleton().SalesEmployeeCode = UserDefaults.standard.value(forKey: "_SalesEmployeeCode_") as! String
        
        print("sales employee code = \(singleton().SalesEmployeeCode)")
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd HH:mm:ss"
        let currentDate = formatter.string(from: Date())

        var requestDic = [String:Any]()
        requestDic = [
            "SalesEmployeeCode": singleton().SalesEmployeeCode,
             "type": "other",
             "timestamp": currentDate
         ]  as [String : Any]
        
        print("Req is  ==\(requestDic)")
        Debug.log("Req is  ==\(requestDic)")
        ServiceHelper.request(requestDic, method: .post, apiName: API_USER_ACTIVE_STATUS, hudType: .simple) {(result, error, code) in
            
            if result == nil{  AlertController.alert(title: "", message: "Something went wrong.");return}
            
            let responseDict = result as! [String:Any]
            
            Debug.log("Response is  ==\(responseDict)")

            let responseCode = responseDict.validatedValue("status", expected: 0 as AnyObject) as! Int
            let responseMessagefromServer = responseDict.validatedValue("message", expected: "" as AnyObject) as! String
            if responseCode == 200
            {
                let imageDataDict:[String: Bool] = ["isForGotPIN": false]
                let appDell =  UIApplication.shared.delegate as! AppDelegate
                appDell.isPINVerified = true
                NotificationCenter.default.post(name: NSNotification.Name(rawValue: "UpdateHomeScreenAfterPINVerification") , object: nil, userInfo: imageDataDict)
                self.getProfileApi()
                self.dismiss(animated: false)
                    
            }else if responseCode == 401 {
                
                MessageView.showMessage(message: "Session Expired, Please Login Again", time: 4.0, verticalAlignment: .bottom)

                let imageDataDict:[String: Bool] = ["isForGotPIN": false]
                let appDell =  UIApplication.shared.delegate as! AppDelegate
                appDell.isPINVerified = false
                self.dismiss(animated: false)
                
            }else
            {
                AlertController.alert(message: responseMessagefromServer)
            }
        }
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
extension SetMPinViewController {
   
        func getProfileApi() {
            var requestDic = [String:Any]()
            singleton().SalesEmployeeCode = UserDefaults.standard.value(forKey: "_SalesEmployeeCode_") as! String

            requestDic = ["SalesEmployeeCode": singleton().SalesEmployeeCode,
              
            ]  as [String : Any]
            ServiceHelper.request(requestDic, method: .post, apiName: API_profile, hudType: .simple) {(result, error, code) in
                 
                 self.hideLoader()
                 
                 if result == nil{  AlertController.alert(title: "", message: "Something went wrong.");return}
                 
                 let responseDict = result as! [String:Any]
                 let responseCode = responseDict.validatedValue("status", expected: 0 as AnyObject) as! Int
                 let responseMessagefromServer = responseDict.validatedValue("message", expected: "" as AnyObject) as! String
                Debug.log("Response  ==\(responseDict)")
                 if responseCode == 200
                 {
                     let resultsTempDict = responseDict.validatedValue("data", expected: [[:]] as AnyObject) as! [[String : Any]]
                     let attendanceTimeStamp = resultsTempDict[0].validatedValue("attendance_timestamp", expected: "" as AnyObject) as! String
                     let employeedetail = resultsTempDict[0].validatedValue("employee_detail", expected: [:] as AnyObject)  as! [String : Any]
                     let firstName = employeedetail.validatedValue("firstName", expected: "" as AnyObject) as! String
                     let lastName = employeedetail.validatedValue("lastName", expected: "" as AnyObject) as! String
                     let phone = resultsTempDict[0].validatedValue("phone", expected: ""  as AnyObject) as! String
                     let emailAddress = resultsTempDict[0].validatedValue("email", expected: ""  as AnyObject) as! String
                     let employee = employeedetail.validatedValue("EmployeeID", expected: ""  as AnyObject) as! String
                     print(firstName, attendanceTimeStamp)
                     
                     singleton().firstName = firstName
                     singleton().lastName = lastName
                     singleton().attendanceTimeStamp = attendanceTimeStamp
                     singleton().phone = phone
                     singleton().EmailAddress = emailAddress
                     singleton().employeeID = employee
                     UserDefaults.standard.set(firstName, forKey: "_firstName_")
                     UserDefaults.standard.set(attendanceTimeStamp, forKey: "_attendanceTimeStamp_")
                     UserDefaults.standard.set(lastName, forKey: "_lastName_")
                     UserDefaults.standard.set(phone, forKey: "_phone_")
                     UserDefaults.standard.set(emailAddress, forKey: "_emailAddress_")
                     UserDefaults.standard.set(employee, forKey: "_employeeID_")
                 }
                 else
                 {
                     AlertController.alert(message: responseMessagefromServer)
                 }
             }
        }
}
extension EnterMPinViewController {
    func getProfileApi() {
        var requestDic = [String:Any]()
        singleton().SalesEmployeeCode = UserDefaults.standard.value(forKey: "_SalesEmployeeCode_") as! String
        requestDic = ["SalesEmployeeCode": singleton().SalesEmployeeCode,
          
        ]  as [String : Any]
        ServiceHelper.request(requestDic, method: .post, apiName: API_profile, hudType: .simple) {(result, error, code) in
             
             self.hideLoader()
             
             if result == nil{  AlertController.alert(title: "", message: "Something went wrong.");return}
             
             let responseDict = result as! [String:Any]
             let responseCode = responseDict.validatedValue("status", expected: 0 as AnyObject) as! Int
             let responseMessagefromServer = responseDict.validatedValue("message", expected: "" as AnyObject) as! String
            Debug.log("Response  ==\(responseDict)")
             if responseCode == 200
             {
                 let resultsTempDict = responseDict.validatedValue("data", expected: [[:]] as AnyObject) as! [[String : Any]]
                 let attendanceTimeStamp = resultsTempDict[0].validatedValue("attendance_timestamp", expected: "" as AnyObject) as! String
                 let employeedetail = resultsTempDict[0].validatedValue("employee_detail", expected: [:] as AnyObject)  as! [String : Any]
                 let firstName = employeedetail.validatedValue("firstName", expected: "" as AnyObject) as! String
                 let lastName = employeedetail.validatedValue("lastName", expected: "" as AnyObject) as! String
                 print(firstName, attendanceTimeStamp)
                 
                 singleton().firstName = firstName
                 singleton().lastName = lastName
                 singleton().attendanceTimeStamp = attendanceTimeStamp
                 UserDefaults.standard.set(firstName, forKey: "_firstName_")
                 UserDefaults.standard.set(lastName, forKey: "_lastName_")
                 UserDefaults.standard.set(attendanceTimeStamp, forKey: "_attendanceTimeStamp_")
                            
             }
             else
             {
                 AlertController.alert(message: responseMessagefromServer)
             }
         }
    }
}
