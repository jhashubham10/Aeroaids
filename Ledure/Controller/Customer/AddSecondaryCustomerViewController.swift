//
//  AddSecondaryCustomerViewController.swift
//  ledure
//
//  Created by Abhay on 29/11/24.
//

import UIKit

class AddSecondaryCustomerViewController: UIViewController {

    
    var nav: UINavigationController?
    var cardCode = ""
    var CardName = ""
    
    var customerName : String = ""
    var address : String = ""
    var pincode : String = ""
    var mobile : String = ""
    var contactPersonName: String = ""
    var salesEmployeeCode = ""
    var id = "0"
    
    
    
    @IBOutlet weak var mainTitle: UILabel!
   
    @IBOutlet weak var saveBtn: UIButton!
    @IBOutlet weak var cancelBtn: UIButton!
    @IBOutlet weak var companyNameTextField: UITextField!
    @IBOutlet weak var addresssTextField: UITextField!
    @IBOutlet weak var pincodeTextField: UITextField!
    @IBOutlet weak var mobileTextField: UITextField!
    @IBOutlet weak var contatPersonTextField: UITextField!
   
    
    
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        setUI()
        setEditUI()
    }
    func setEditUI() {
        if id != "0" {
            mainTitle.text = "Update Customer"
            companyNameTextField.text = customerName
            addresssTextField.text = address
            pincodeTextField.text = pincode
            mobileTextField.text = mobile
            contatPersonTextField.text = contactPersonName
        } else {
            mainTitle.text = "Add Customer"
        }
    }
    func setUI() {
        
        
        self.cancelBtn.setCorner(borderWidth: 1, borderColor: UIColor.gray.cgColor, cornerRadius: cancelBtn.frame.height/4)
        self.companyNameTextField.setCorner(borderWidth: 1, borderColor: UIColor.gray.cgColor, cornerRadius: companyNameTextField.frame.height/4)
        self.addresssTextField.setCorner(borderWidth: 1, borderColor: UIColor.gray.cgColor, cornerRadius: addresssTextField.frame.height/4)
        self.pincodeTextField.setCorner(borderWidth: 1, borderColor: UIColor.gray.cgColor, cornerRadius: pincodeTextField.frame.height/4)
        self.mobileTextField.setCorner(borderWidth: 1, borderColor: UIColor.gray.cgColor, cornerRadius: mobileTextField.frame.height/4)
        self.contatPersonTextField.setCorner(borderWidth: 1, borderColor: UIColor.gray.cgColor, cornerRadius: contatPersonTextField.frame.height/4)
        self.saveBtn.setCorner(borderWidth: 0, borderColor: nil, cornerRadius: saveBtn.frame.height/4)
        
    }
    @IBAction func saveBtnActn(_ sender: UIButton) {
  
        guard let companyName = companyNameTextField.text?.trimAll() , !companyName.isEmpty else{
                AlertHelper.showAlert(message: "please enter person name")
                return
        }
        
        guard let address = addresssTextField.text?.trimAll() , !address.isEmpty else{
                AlertHelper.showAlert(message: "please enter address")
                return
        }
        guard let pincode = pincodeTextField.text?.trimAll() , !pincode.isEmpty else{
            AlertHelper.showAlert(message: "please enter pincode")
            return
        }

        guard let mobileNumber = mobileTextField.text?.trimAll() , !mobileNumber.isEmpty else{
                AlertHelper.showAlert(message: "please enter mobile Number")
                return
            }
            
        guard let contactPersonName = contatPersonTextField.text?.trimAll() , !contactPersonName.isEmpty else{
                AlertHelper.showAlert(message: "please enter contact person")
                return
            }

        if id == String(0) {
            self.addSecondaryApi(cardCode: cardCode, cardName: CardName, companyName: companyName, address: address, pincode: pincode, mobile: mobileNumber, contactpersonName: contactPersonName)
        } else {
            self.editSecondaryApi(id: id, cardCode: cardCode, cardName: CardName, companyName: companyName, address: address, pincode: pincode, mobile: mobileNumber, contactpersonName: contactPersonName)
        }
    }
    @IBAction func cancelActn(_ sender: UIButton) {
        self.nav?.dismiss(animated: false)
    }
    @IBAction func crossActn(_ sender: UIButton) {
        self.nav?.dismiss(animated: false)
    }

}
extension AddSecondaryCustomerViewController  {
    func addSecondaryApi(cardCode: String, cardName: String, companyName: String, address: String, pincode: String, mobile: String, contactpersonName: String) {
     
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        let currentDate = formatter.string(from: Date())
        let formatter1 = DateFormatter()
        formatter1.dateFormat = "HH:mm:ss a"
        let currentTime = formatter1.string(from: Date())
        self.view.endEditing(true)
        
            let requestDic = [
                "CardCode": cardCode,
                "CardName": cardName,
                "CompanyName": companyName,
                "Address": address,
                "Pincode": pincode,
                "Mobile":mobile,
                "ContactPersonName":contactpersonName,
                "SalesPersonCode":singleton().SalesEmployeeCode,
                "CreateDate": currentDate,
                "CreateTime": currentTime
                              ]  as [String : Any]
            

            print(requestDic)
            Debug.log("Req is  ==\(requestDic)")

        ServiceHelper.request(requestDic, method: .post, apiName: API_secondary_create, hudType: .simple) {(result, error, code) in

                if result == nil{  AlertController.alert(title: "", message: "Something went wrong.");return}
                
                let responseDict = result as! [String:Any]
                let responseCode = responseDict.validatedValue("status", expected: 0 as AnyObject) as! Int
                let responseMessagefromServer = responseDict.validatedValue("message", expected: "" as AnyObject) as! String
                if responseCode == 200
                {
                    
                    let resultsTempDict = responseDict.validatedValue("data", expected: [[:]] as AnyObject) as! [[String : Any]]
                    
                    self.nav?.dismiss(animated: true) {
                        NotificationCenter.default.post(name: .SecondaryCustomerListReload, object: nil)
                    }
                    
                    Debug.log("Response  ==\(responseDict)")
                }
                else
                {
                    AlertController.alert(message: responseMessagefromServer)
                }
            }
        }
func editSecondaryApi(id: String,cardCode: String, cardName: String, companyName: String, address: String, pincode: String, mobile: String, contactpersonName: String) {
 
    let formatter = DateFormatter()
    formatter.dateFormat = "yyyy-MM-dd"
    let currentDate = formatter.string(from: Date())
    let formatter1 = DateFormatter()
    formatter1.dateFormat = "HH:mm:ss a"
    let currentTime = formatter1.string(from: Date())
    self.view.endEditing(true)
    
        let requestDic = [
            "id": id,
            "CardCode": cardCode,
            "CardName": cardName,
            "CompanyName": companyName,
            "Address": address,
            "Pincode": pincode,
            "Mobile":mobile,
            "ContactPersonName":contactpersonName,
            "SalesPersonCode":singleton().SalesEmployeeCode,
            "UpdateDate": currentDate,
            "UpdateTime": currentTime
                          ]  as [String : Any]
        
        print(requestDic)
        Debug.log("Req is  ==\(requestDic)")

    ServiceHelper.request(requestDic, method: .post, apiName: API_secondary_edit, hudType: .simple) {(result, error, code) in

            if result == nil{  AlertController.alert(title: "", message: "Something went wrong.");return}
            
            let responseDict = result as! [String:Any]
            let responseCode = responseDict.validatedValue("status", expected: 0 as AnyObject) as! Int
            let responseMessagefromServer = responseDict.validatedValue("message", expected: "" as AnyObject) as! String
            if responseCode == 200
            {
                
                let resultsTempDict = responseDict.validatedValue("data", expected: [[:]] as AnyObject) as! [[String : Any]]
                
                self.nav?.dismiss(animated: true) {
                    NotificationCenter.default.post(name: .SecondaryCustomerListReload, object: nil)
                }
                
                Debug.log("Response  ==\(responseDict)")
            }
            else
            {
                AlertController.alert(message: responseMessagefromServer)
            }
        }
    }

}
