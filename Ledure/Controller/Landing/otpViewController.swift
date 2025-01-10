//
//  otpViewController.swift
//  exobe
//
//  Created by Admin on 09/05/22.
//

import UIKit
 
class otpViewController: UIViewController, UITextFieldDelegate {
    
    @IBOutlet weak var textLabel: UILabel!
    @IBOutlet weak var otp1: UITextField!
    @IBOutlet weak var otp2: UITextField!
    @IBOutlet weak var otp3: UITextField!
    @IBOutlet weak var otp4: UITextField!
 
    @IBOutlet weak var SendOTPBttn: UIButton!
    @IBOutlet weak var LoginBoxView: UIView!
    var PhoneNumber = ""
    var OTP = ""
    override func viewDidLoad() {
        super.viewDidLoad()
      //  AlertController.alert(message: "OTP is : \(OTP)")
        DesignViewUpdate()
     }
    
    func DesignViewUpdate() {
        
        textLabel.text = "Enter OTP sent to your mobile number \(PhoneNumber)"
        SendOTPBttn.layer.cornerRadius = 20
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
    }

 
 
    @IBAction func back(_ sender: UIButton) {
        self.navigationController?.popViewController(animated: true)
    }
    
    @IBAction func submitButtonTapped(_ sender: UIButton) {
        
        apiCallToVerifyOTP()
 
    }
    
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        
        if (range.length == 0 )
        {
            if string == " "{
                return false
            }
            if textField == otp1 && string.isEmpty == false {
                
                otp2?.becomeFirstResponder()
            }
            if textField == otp2 && string != " " {
                otp3?.becomeFirstResponder()
            }
            if textField == otp3 && string != " "  {
                otp4?.becomeFirstResponder()
            }
            if textField == otp4 && string != " " {
                otp4?.resignFirstResponder()
            }
                        
            textField.text? = string
            return false
            
        }else if (range.length == 1 ) {
            
            if textField == otp4 {
                otp3?.becomeFirstResponder()
            }
            if textField == otp3 {
                otp2?.becomeFirstResponder()
            }
            if textField == otp2{
                otp1?.becomeFirstResponder()
            }
            if textField == otp1 {
                otp1?.resignFirstResponder()
            }
            
            textField.text? = ""
            return false
        }
        else if (string == " ") {
 
            if textField == otp4{
                otp3?.becomeFirstResponder()
            }
            if textField == otp3 {
                otp2?.becomeFirstResponder()
            }
            if textField == otp2 {
                otp1?.becomeFirstResponder()
            }
            if textField == otp1 {
                otp1?.resignFirstResponder()
            }
            
        }
        return true
    }
    
}
extension otpViewController {
    
    
    func apiCallToVerifyOTP() {
        
        var params = [String: Any]()
        
        let otp = "\(otp1.text!)" + "\(otp2.text!)" + "\(otp3.text!)" + "\(otp4.text!)"

        params["mobile"] = PhoneNumber
        params["OTP"] =  otp
  
        Debug.log("Request Parametres == \(params)")
        self.showLoader()

        ServiceHelper.request(params, method: .post, apiName: API_OTP_VERIFY, hudType: .simple) { [self] (result, error, code) in
            self.hideLoader()

            let responseDict = result as! [String:Any]
            
            let responseCode = responseDict.validatedValue("status", expected: 0 as AnyObject) as! Int
            let responseMessagefromServer = responseDict.validatedValue("message", expected: "" as AnyObject) as! String
            let resultsTempDict = responseDict.validatedValue("data", expected: [[:]] as AnyObject) as! [[String : Any]]
            
            Debug.log("Response BP One  ==\(responseDict)")

            if responseCode == 200 {
                
                let SalesEmployeeCode = resultsTempDict[0].validatedValue("SalesEmployeeCode", expected: "" as AnyObject) as! String

                singleton().SalesEmployeeCode = SalesEmployeeCode

                UserDefaults.standard.set(SalesEmployeeCode, forKey: "_SalesEmployeeCode_")
                       
                let SetMPin = self.storyboard?.instantiateViewController(withIdentifier: "SetMPinViewController") as! SetMPinViewController
                SetMPin.phoneNumber = PhoneNumber
                self.navigationController?.pushViewController(SetMPin, animated: true)
              
                
            } else
            {
                AlertController.alert(title: "", message: responseMessagefromServer)
            }
        }
        
    }
    
}

extension otpViewController{
      
    func maskPhoneNumber(_ phoneNumber: String) -> String {
        guard phoneNumber.count >= 5 else {
            // Handle cases where the phone number is too short
            return phoneNumber
        }

        let startIndex = phoneNumber.index(phoneNumber.startIndex, offsetBy: 2)
        let endIndex = phoneNumber.index(phoneNumber.endIndex, offsetBy: -3)
        
        let maskedPart = String(repeating: "*", count: phoneNumber.count - 5)

        let maskedNumber = phoneNumber.replacingCharacters(in: startIndex..<endIndex, with: maskedPart)
        return maskedNumber
    }
}
