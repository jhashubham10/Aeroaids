//
//  ViewController.swift
//  DMS
//
//  Created by mac on 06/02/24.
//

import UIKit
import AdSupport
import AppTrackingTransparency
import AVFAudio

class LoginScreenViewController: UIViewController {

    @IBOutlet weak var PhoneTextField: UITextField!
    @IBOutlet weak var SendOTPBttn: UIButton!
    @IBOutlet weak var LoginBoxView: UIView!
    @IBOutlet weak var PhoneInputView: UIView!
    var modelObj = modelClass()
    var isLoginTCAccepted = false

    @IBOutlet weak var CheckBoxBttn: UIButton!
    //  var viewModel = LoginViewModel()

    override func viewDidLoad() {
        super.viewDidLoad()
        StatusBar()
        DesignViewUpdate()
        PhoneTextField.delegate = self
        PhoneTextField.keyboardType = .numberPad
        PhoneTextField.tag = 100
        PhoneTextField.text = modelObj.mobileNo
        CheckBoxBttn.setImage(UIImage(named: "loginUnSelect"), for: .normal)

        NotificationCenter.default.addObserver(self,selector: #selector(self.UpdateHomeScreenAfterPINVerification),name: NSNotification.Name(rawValue: "UpdateHomeScreenAfterPINVerification"),object: nil)

        
        // Do any additional setup after loading the view.
    }
    
    override func viewWillAppear(_ animated: Bool) {
        navigationController?.isNavigationBarHidden = true
        navigationController?.navigationBar.tintColor = AppColor.greenThemeColor
        let appDell =  UIApplication.shared.delegate as! AppDelegate

        if appDell.isPINVerified {

            let home = self.storyboard?.instantiateViewController(withIdentifier: "tabBarController") as! tabBarController
            self.navigationController?.pushViewController(home, animated: true)

        }else{


            if UserDefaults.standard.value(forKey: "PINVALUE") != nil {

                let PINValue : String = UserDefaults.standard.value(forKey: "PINVALUE") as! String

                if PINValue.count > 0 {

                    let home = self.storyboard?.instantiateViewController(withIdentifier: "EnterMPinViewController") as! EnterMPinViewController
                    home.modalPresentationStyle = .overFullScreen
                    self.present(home, animated: false, completion: nil)

                }
            }
         }
    }
    
@objc func UpdateHomeScreenAfterPINVerification(_ notification: NSNotification){
    
    if (notification.userInfo?["isForGotPIN"] as? Bool) != nil {
        
        if ((notification.userInfo?["isForGotPIN"] as? Bool)!) {
            
             self.dismiss(animated: true, completion: nil)
            
        }else{
 
//            singleton().EmpName =  UserDefaults.standard.value(forKey: "FULL_NAME") as! String
//            singleton().EmpEmail = UserDefaults.standard.value(forKey: "Emp_Email_") as! String
//            singleton().id = UserDefaults.standard.value(forKey: "_id_") as! String
//            singleton().salesEmployeCode = UserDefaults.standard.value(forKey: "sales_EmployeCode_") as! String
//            singleton().Email = UserDefaults.standard.value(forKey: "_email_") as! String
//            singleton().Mobile = UserDefaults.standard.value(forKey: "_Mobile_") as! String
//            singleton().EmpRole = UserDefaults.standard.value(forKey: "_EmpRole_") as! String
//            singleton().SalesEmployeeName = UserDefaults.standard.value(forKey: "_SalesEmployeeName_") as! String
//            singleton().Zones = UserDefaults.standard.value(forKey: "_Zones_") as! String
 
//            singleton().cardCode = UserDefaults.standard.value(forKey: "cardCode_") as! String
//            singleton().distributorId =  UserDefaults.standard.value(forKey: "_distributorID_") as! String
//            
//            singleton().UserphoneNumber = UserDefaults.standard.value(forKey: "mobileNummber_") as! String
//            singleton().CardName = UserDefaults.standard.value(forKey: "cardName_") as! String
 
            let dashBoardVC = self.storyboard?.instantiateViewController(withIdentifier: "tabBarController") as! tabBarController
            dashBoardVC.selectedIndex = 2
            self.navigationController?.pushViewController(dashBoardVC, animated: true)
         }
    }
}
    
    func DesignViewUpdate() {
        
        SendOTPBttn.layer.cornerRadius = 20
        PhoneInputView.layer.cornerRadius = 5
        PhoneInputView.layer.borderColor = UIColor.lightGray.cgColor
        PhoneInputView.layer.borderWidth = 0.75

        LoginBoxView.layer.cornerRadius = 15
        LoginBoxView.layer.borderColor = UIColor.lightGray.cgColor
        LoginBoxView.layer.borderWidth = 0.5
 
    }
  
    @IBAction func TermsadnCondtionsBttn(_ sender: UIButton) {
        
        let StaticData = self.storyboard?.instantiateViewController(withIdentifier: "StaticScreenViewController") as! StaticScreenViewController
        StaticData.isFromBeforeLogin = true
        self.navigationController?.pushViewController(StaticData, animated: true)
        
    }
    
    @IBAction func CheckBoxBttn(_ sender: UIButton) {
        
        if sender.isSelected{
            sender.isSelected = false
            isLoginTCAccepted = false
            CheckBoxBttn.setImage(UIImage(named: "loginUnSelect"), for: .normal)
            
        }else{
            
            sender.isSelected = true
            isLoginTCAccepted = true
            CheckBoxBttn.setImage(UIImage(named: "LoginSelected"), for: .normal)
        }
        
    }
    @IBAction func SendOTPBttnAction(_ sender: UIButton) {

        if PhoneTextField.text!.count > 9{
            if isLoginTCAccepted == true{
                LoginAPI()
            }else{
                AlertController.alert(message: "Please Agree to terms and Conditions")
            }
        }else{
            AlertController.alert(message: "Enter Valid Phone Number")
        }
    }
}

extension LoginScreenViewController {
    
    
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

//MARK:- Should Change characters validations
extension LoginScreenViewController: UITextFieldDelegate{
   
   func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool{
       
       if let text = textField.text as NSString? {
           
           let txtAfterUpdate = text.replacingCharacters(in: range, with: string)
           let numUpdate = txtAfterUpdate.count
           if numUpdate > 15 {
               return false
           }
           
           switch textField.tag - 100 {
               
           case 0:
               
               modelObj.mobileNo = txtAfterUpdate
               
               if numUpdate > 15
               {
                   return false

               }
               
           default:
               
               break
               
           }
       }
       
       return true
   }
   
}

extension LoginScreenViewController{
    
    func LoginAPI(){
 
        var requestDic = [String:Any]()
 
        requestDic = ["mobile" : PhoneTextField.text!]  as [String : Any]
    
        self.showLoader()
        Debug.log("Req is  ==\(requestDic)")

        ServiceHelper.request(requestDic, method: .post, apiName: API_LOGIN, hudType: .simple) {(result, error, code) in
            
            self.hideLoader()
            
            if result == nil{  AlertController.alert(title: "", message: "Something went wrong.");return}
            
            let responseDict = result as! [String:Any]
            let responseCode = responseDict.validatedValue("status", expected: 0 as AnyObject) as! Int
            let responseMessagefromServer = responseDict.validatedValue("message", expected: "" as AnyObject) as! String
            if responseCode == 200
            {
                
                let resultsTempDict = responseDict.validatedValue("data", expected: [[:]] as AnyObject) as! [[String : Any]]
                Debug.log("Response  ==\(responseDict)")
                 
           //  {"message":"Successful","status":200,"data":[{"otp":"8986"}],"errors":""}
           //  {"message":"Unsuccess","status":400,"data":[],"errors":"Already login with another device."}
                
                let OTP = resultsTempDict[0].validatedValue("otp", expected: "" as AnyObject) as! String
                
                let OTPViewController = self.storyboard?.instantiateViewController(withIdentifier: "otpViewController") as! otpViewController
                OTPViewController.OTP = OTP
                OTPViewController.PhoneNumber = self.PhoneTextField.text!
                self.navigationController?.pushViewController(OTPViewController, animated: true)
                
            }else if responseCode == 400{
                
                     let alertController = UIAlertController(title: "", message: "Already logged in with another device. Logout From all other Devices?", preferredStyle: .alert)
                    
                    let okAction = UIAlertAction(title: "NO", style: UIAlertAction.Style.default) {
                        UIAlertAction in
                        
                    }
                    
                    let Cancel = UIAlertAction(title: "YES", style: UIAlertAction.Style.destructive) {
                        UIAlertAction in
                      //  self.API_SETUSER_ACTIVE()
                        self.API_LOGOUT_USER()
                    }
                    alertController.addAction(okAction)
                    alertController.addAction(Cancel)
                    
                    self.present(alertController, animated: true, completion: nil)
                
            }
            else
            {
                AlertController.alert(message: responseMessagefromServer)
            }
        }
    }
    
    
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
        requestDic = [
             "mobile":PhoneTextField.text!,
             "type": "login",
             "device_id": uniqueIdentifier1,
             "device_name": "dms",
             "timestamp": currentDate
         ]  as [String : Any]
        
        Debug.log("Req is  ==\(requestDic)")
        ServiceHelper.request(requestDic, method: .post, apiName: API_USER_ACTIVE_STATUS, hudType: .simple) {(result, error, code) in
            
            if result == nil{  AlertController.alert(title: "", message: "Something went wrong.");return}
            
            let responseDict = result as! [String:Any]
            let responseCode = responseDict.validatedValue("status", expected: 0 as AnyObject) as! Int
            let responseMessagefromServer = responseDict.validatedValue("message", expected: "" as AnyObject) as! String
            if responseCode == 200
            {
                self.LoginAPI()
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
    
    
    func API_LOGOUT_USER() {
        
        var params = [String: Any]()
        
        
         params["mobile"] = PhoneTextField.text!
        
        Debug.log("Request Parametres == \(params)")
        self.showLoader()
        
        ServiceHelper.request(params, method: .post, apiName: API_LOG_OUT, hudType: .simple) { [self] (result, error, code) in
            self.hideLoader()
            
            let responseDict = result as! [String:Any]
            
            let responseCode = responseDict.validatedValue("status", expected: 0 as AnyObject) as! Int
            let responseMessagefromServer = responseDict.validatedValue("message", expected: "" as AnyObject) as! String
            let resultsTempDict = responseDict.validatedValue("data", expected: [[:]] as AnyObject) as! [[String : Any]]
            
            Debug.log("Response BP One  ==\(responseDict)")
            
            if responseCode == 200 {
                
                
                self.LoginAPI()
                
                
            } else
            {
                AlertController.alert(title: "", message: responseMessagefromServer)
            }
        }
        
    }
}
//class LaunchScreenViewController: UIViewController {
//    @IBOutlet weak var animationImageView: UIImageView!
//
//    var audioPlayer: AVAudioPlayer?
//
//    override func viewDidLoad() {
//        super.viewDidLoad()
//        
//        if let soundURL = Bundle.main.url(forResource: "Sound-Logo Intro_App", withExtension: "mp3") {
//             do {
//                 audioPlayer = try AVAudioPlayer(contentsOf: soundURL)
//                 audioPlayer?.prepareToPlay()
//             } catch {
//                 print("Error loading sound file: \(error.localizedDescription)")
//             }
//         } else {
//             print("Could not find sound file")
//         }
//        
// 
//            let imageData = try? Data(contentsOf: Bundle.main.url(forResource: "GIF_APP", withExtension: "gif")!)
//               let advTimeGif = UIImage.gifImageWithData(imageData!)
//               let imageView2 = UIImageView(image: advTimeGif)
//            imageView2.frame = CGRect(x: 0.0, y: 0.0, width: (UIScreen.main.bounds.size.width), height: (UIScreen.main.bounds.size.height))
//               animationImageView.addSubview(imageView2)
// 
//        DispatchQueue.main.asyncAfter(deadline: .now() + 4.75) {
//            let newView = self.storyboard?.instantiateViewController(withIdentifier: "LoginScreenViewController") as! LoginScreenViewController
//            self.navigationController?.pushViewController(newView, animated: false)
//        }
//
//     }
//    
//    override func viewDidAppear(_ animated: Bool) {
//        super.viewDidAppear(animated)
//        
//        // Delay playback by 1 second
//        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
//            // Start playing the music
//            self.audioPlayer?.play()
//            
//            // Stop the music after 3 seconds
//            Timer.scheduledTimer(withTimeInterval: 4.0, repeats: false) { _ in
//                self.audioPlayer?.stop()
//            }
//        }
//    }
// }
