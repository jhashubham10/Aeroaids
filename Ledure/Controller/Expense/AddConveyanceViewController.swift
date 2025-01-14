//
//  PresentViewController.swift
//  ledure
//
//  Created by Abhay on 02/11/24.
//

import UIKit
import SafariServices
import DropDown
class AddConveyanceViewController: UIViewController ,UITextFieldDelegate{

   

    var nav: UINavigationController?
    var titleName: String = ""
    var selectedDateFilter = ""
    var endDate = ""
    var expenseMode = "KM"
    var typeExpense = "Local"
    var expense_name = "Conveyance"
    var mode : [String]  = []
    var fromLoationtxt : Bool = false
    var toLocationTxt: Bool = false
    var amoutnTxt: Bool = false
    var unitBtnCondition: Bool = false
    
    var selectedImage: UIImage?
    var imageUrl : String = ""
    var km : String = ""
    var amount : String = ""
    var location : String = ""
    var tolocation : String = ""
    var remark: String = ""
    var salesEmployeeCode = ""
    var id = "0"
    
    private let dropDown = DropDown()
    @IBOutlet weak var mainTitle: UILabel!
    @IBOutlet weak var conventanceBtn: UIButton!
    @IBOutlet weak var unitBtn: UIButton!
    @IBOutlet weak var saveBtn: UIButton!
    @IBOutlet weak var cancelBtn: UIButton!
    @IBOutlet weak var kmTextField: UITextField!
    @IBOutlet weak var amountTextField: CustomTF!
    @IBOutlet weak var locationTextField: UITextField!
    @IBOutlet weak var tolocationTextField: UITextField!
    @IBOutlet weak var remarkTextField: UITextField!
    @IBOutlet weak var addImageBtn: UIButton!
    @IBOutlet weak var addimageView: UIImageView!
    @IBOutlet weak var billCopyLbl: UILabel!
    //MARK: --view life cycle--
    override func viewDidLoad() {
        super.viewDidLoad()
        
        kmTextField.delegate = self
        kmTextField.addTarget(self, action: #selector(textFieldDidChange(_:)), for: .editingChanged)
        
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        self.kmTextField.isHidden = false
        setUI()
        moduleSetUI()
        setEditUI()
        mainTitle.text = titleName
        
    
    }
    
    @objc func textFieldDidChange(_ textField: UITextField) {
            // Perform calculation when input changes
        let expenseRateInt = UserDefaults.standard.integer(forKey: "_expenseRate_")
        if let inputText = textField.text, let inputValue = Int(inputText) {
                // Example calculation: multiply input by 2
                let result = inputValue * expenseRateInt
                amountTextField.text = String(result)
            } else {
                amountTextField.text = "0" // Default value for invalid input
            }
        }
    
    //MARK: --for edit expense
    func setEditUI() {
        if id == String(0) {
            let formatter = DateFormatter()
            formatter.dateFormat = "yyyy-MM-dd"
            selectedDateFilter = formatter.string(from: Date())
            conventanceBtn.setTitle(selectedDateFilter, for: .normal)
        } else {
            amountTextField.text = amount
            locationTextField.text =  location
            tolocationTextField.text = tolocation
            remarkTextField.text =  remark
            conventanceBtn.setTitle(selectedDateFilter, for: .normal)
            unitBtn.setTitle(expenseMode, for: .normal)
            let imageURLString = DEVELOPMENT_WEBSERVICES_BASEURL + imageUrl
                              if let imageURL = URL(string: imageURLString) {
                                   // Fetch the image data from the URL
                                  URLSession.shared.dataTask(with: imageURL) { [weak self] data, response, error in
                                      if let error = error {
                                          print("Error loading image: \(error.localizedDescription)")
                                      } else if let data = data, let image = UIImage(data: data) {
                                           // Update the UI on the main queue
                                          DispatchQueue.main.async {
                                              self?.selectedImage = image
                                              self?.addimageView.image = image
                                           }
                                       }
                                }.resume()
                        }
        }
       
        
    }
    @IBAction func checkInBtnAction(_ sender: UIButton) {
        print("button clicked")
            RPicker.selectDate(title: "Select Date", datePickerMode: .date, minDate: nil, maxDate: Date()) { [self] (selcteDate) in
                let formatter = DateFormatter()
                formatter.dateFormat = "yyyy-MM-dd"
                self.selectedDateFilter = formatter.string(from: selcteDate)
                conventanceBtn.setTitle(selectedDateFilter, for: .normal)
        }
    }
    
    func setUI() {
        self.conventanceBtn.setCorner(borderWidth: 1, borderColor: UIColor.gray.cgColor, cornerRadius: self.conventanceBtn.frame.height/4)
        self.unitBtn.setCorner(borderWidth: 1, borderColor: UIColor.gray.cgColor, cornerRadius: self.unitBtn.frame.height/4)
        self.cancelBtn.setCorner(borderWidth: 1, borderColor: UIColor.gray.cgColor, cornerRadius: cancelBtn.frame.height/4)
        self.kmTextField.setCorner(borderWidth: 1, borderColor: UIColor.gray.cgColor, cornerRadius: kmTextField.frame.height/4)
        self.amountTextField.setCorner(borderWidth: 1, borderColor: UIColor.gray.cgColor, cornerRadius: amountTextField.frame.height/4)
        self.locationTextField.setCorner(borderWidth: 1, borderColor: UIColor.gray.cgColor, cornerRadius: locationTextField.frame.height/4)
        self.remarkTextField.setCorner(borderWidth: 1, borderColor: UIColor.gray.cgColor, cornerRadius: remarkTextField.frame.height/4)
        self.tolocationTextField.setCorner(borderWidth: 1, borderColor: UIColor.gray.cgColor, cornerRadius: tolocationTextField.frame.height/4)
        self.saveBtn.setCorner(borderWidth: 0, borderColor: nil, cornerRadius: saveBtn.frame.height/4)
        
    }
    func moduleSetUI() {
        if fromLoationtxt == true {
            locationTextField.isHidden = true
        } else {
            locationTextField.isHidden = false
        }
        if toLocationTxt == true {
            tolocationTextField.isHidden = true
        } else {
            tolocationTextField.isHidden = false
        }
        
        if amoutnTxt == true {
            amountTextField.isHidden = true
        } else {
            amountTextField.isHidden = false
        }
        
        if unitBtnCondition == true {
            unitBtn.isHidden = true
        } else {
            unitBtn.isHidden = false
        }
        unitBtn.setTitle(expenseMode, for: .normal)
        if expense_name == "Food"  {
            mode = ["Yes", "No"]
            remarkTextField.text = "Breakfast"
            billCopyLbl.isHidden = false
        } else {
           mode = ["Km", "Petrol", "Train/cab/Bus", "Tolls"]
            billCopyLbl.isHidden = true
        }
       
    }
    @IBAction func unitBtnActn(_ sender: UIButton) {
        dropDown.anchorView = unitBtn
        dropDown.selectionAction = { [unowned self] (index: Int, item: String) in
            if item != "Km" {
                kmTextField.isHidden = true
            } else {
                kmTextField.isHidden = false
            }
            unitBtn.setTitle(item, for: .normal)
            expenseMode = item
        }
        dropDown.direction = .bottom
        dropDown.selectionBackgroundColor = AppColor.app_Green ?? .green
        dropDown.selectedTextColor = .white
        dropDown.bottomOffset = CGPoint(x: 0, y:unitBtn.frame.height)
        dropDown.dataSource = mode
        dropDown.show()
    }
    @IBAction func saveBtnActn(_ sender: UIButton) {
        guard let km = kmTextField.text?.trimAll(), !km.isEmpty else {
            AlertHelper.showAlert(message: "please enter km")
            return
        }
        self.km = km
        if amoutnTxt == false {
            guard let amount = amountTextField.text?.trimAll() , !amount.isEmpty else{
                AlertHelper.showAlert(message: "please enter proper Amount")
                return
            }
            self.amount = amount
        }
        if fromLoationtxt == false {
            guard let location = locationTextField.text?.trimAll() , !location.isEmpty else{
                AlertHelper.showAlert(message: "please enter location")
                return
            }
            self.location = location
        }
        guard let remark = remarkTextField.text?.trimAll() , !remark.isEmpty else{
            AlertHelper.showAlert(message: "please enter remark")
            return
        }
        if toLocationTxt == false {
            guard let tolocation = tolocationTextField.text?.trimAll() , !tolocation.isEmpty else{
                AlertHelper.showAlert(message: "please enter end location")
                return
            }
            self.tolocation = tolocation
        }
        
        guard let _ = addimageView.image, addimageView != nil else{
            AlertHelper.showAlert(message: "please click one selfie")
            return
        }
        if typeExpense == "Miscellaneous" {
            expenseMode = ""
        }
        if id == String(0) {
            self.convenyanceApi(ImageData: selectedImage!, km: km, expense_amount: amount, remark: remark, typeExpense: typeExpense, expense_name: expense_name, from_date: selectedDateFilter, to_date: endDate, num_person: "", meal_status: "", mode: expenseMode, hotel_name: "", fromAddress: location, endAddress: tolocation, personName: "")
        } else {
            self.expenseEditApi(ImageData:  selectedImage!, km: km, expense_amount: amount, remark: remark, typeExpense: typeExpense, expense_name: expense_name, from_date: selectedDateFilter, to_date: endDate, num_person: "", meal_status: "", mode: expenseMode, hotel_name: "", fromAddress: location, endAddress: tolocation, personName: "")
        }
    }
    @IBAction func cancelActn(_ sender: UIButton) {
        self.nav?.dismiss(animated: false)
    }
    @IBAction func crossActn(_ sender: UIButton) {
        self.nav?.dismiss(animated: false)
    }


}
extension AddConveyanceViewController: UIImagePickerControllerDelegate, UINavigationControllerDelegate {
    
    @IBAction func gallaybtnActn(_ sender: UIButton) {
//        let imagePickerController = UIImagePickerController()
//        imagePickerController.delegate = self
//        imagePickerController.sourceType = .photoLibrary  // Choose .camera for taking a photo
//        present(imagePickerController, animated: true, completion: nil)
    }
    @IBAction func imagebtnActn(_ sender: UIButton) {
        let imagePickerController = UIImagePickerController()
        imagePickerController.delegate = self
        imagePickerController.sourceType = .camera  // Choose .camera for taking a photo
        present(imagePickerController, animated: true, completion: nil)
    }
}
extension AddConveyanceViewController {
    func textFieldDidBeginEditing(_ textField: UITextField) {
        if textField == remarkTextField {
            if expense_name == "Food"  {
                dropDown.anchorView = remarkTextField
                view.endEditing(true)
                dropDown.selectionAction = { [unowned self] (index: Int, item: String) in
                    remarkTextField.text = item
                   
                }
                dropDown.direction = .bottom
                dropDown.selectionBackgroundColor = AppColor.app_Green ?? .green
                dropDown.selectedTextColor = .white
                dropDown.bottomOffset = CGPoint(x: 0, y:unitBtn.frame.height)
                dropDown.dataSource = ["BreakFast", "Lunch", "Dinner"]
                dropDown.show()
            }
        }
    }
//    func textFieldShouldBeginEditing(_ textField: UITextField) -> Bool {
////        if textField == amountTextField {
////            print("enter title")
////            locationTextField.becomeFirstResponder()
////        } else if textField == locationTextField {
////            print("print company")
////            remarkTextField.becomeFirstResponder()
////        }else if textField == remarkTextField {
////            remarkTextField.resignFirstResponder()
////        }
//        return true
//    }
}
extension AddConveyanceViewController {
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
        if let selectedImage = info[.originalImage] as? UIImage {
            addimageView.image = selectedImage
            self.selectedImage = selectedImage
        }
        dismiss(animated: false)
    }
    func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
        dismiss(animated: false)
    }
    func convenyanceApi(ImageData: UIImage, km: String, expense_amount: String, remark: String, typeExpense: String, expense_name: String, from_date: String, to_date: String, num_person: String, meal_status: String, mode: String,  hotel_name: String, fromAddress: String, endAddress: String, personName: String) {
        singleton().lat = UserDefaults.standard.value(forKey: "lat") as! String
        singleton().long = UserDefaults.standard.value(forKey: "lon") as! String
        singleton().Address = UserDefaults.standard.value(forKey: "fullAddress") as! String
        let latitute = Double(singleton().lat) ?? 0.0
        let longitude = Double(singleton().long) ?? 0.0
//        let CurrentAddress = singleton().Address
            
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        let currentDate = formatter.string(from: Date())
        let formatter1 = DateFormatter()
        formatter1.dateFormat = "HH:mm a"
        let currentTime = formatter1.string(from: Date())
        
        
        
        var params = Dictionary<String, Any>()
        params["longitude"] = String(longitude)
        params["longitude2"] = String(longitude)
        params["address"] = fromAddress
        params["address2"] = endAddress
        params["KM"] = km
        params["expense_amount"] = expense_amount
        params["remarks"] = remark
        params["type_of_expense"] = typeExpense
        params["expense_name"] = expense_name
        params["from_date"] = from_date
        params["to_date"] = to_date
        params["num_person"] = num_person
        params["meal_status"] = meal_status
        params["mode"] = mode
        params["latitude"] = String(latitute)
        params["latitude2"] = String(latitute)
        params["hotel_name"] = hotel_name
        params["createDate"] = currentDate
        params["createTime"] = currentTime
        params["createdBy"] = singleton().SalesEmployeeCode
        params["salesemployeecode"] = singleton().SalesEmployeeCode
        params["persons_name"] = personName
        params["attach"] = ImageData
                
        print(params)
        Debug.log("Req is  ==\(params)")
        self.showLoader()
        ServiceHelper.multipartApiCall(params: params, method: .post, apiName: DEVELOPMENT_WEBSERVICES_BASEURL + API_createExpense, isLoader: true) { (result, error, requestCode) in
                    self.hideLoader()
                    if result != nil {
                        let responseDict = result as! [String:Any]
                        let responseCode = responseDict.validatedValue("status", expected: "" as AnyObject) as! String
                        let responseMessagefromServer = responseDict.validatedValue("message", expected: "" as AnyObject) as! String
                        if responseCode == String(200)
                        {
                            
                          //  AlertController.alert(message: "Profile Image Updated")
                            Debug.log("Response  ==\(responseDict)")
                            AlertController.alert(title: "Ledure galaxy", message: "Expense save succssfully", acceptMessage: "Ok") {
                                self.nav?.dismiss(animated: false) {
                                    let typeExpense:[String: String] = ["typeExpense": typeExpense]
                                    NotificationCenter.default.post(name: .expenseApiReload, object: nil, userInfo: typeExpense)//update expense
                                }
                            }
                        }
                        else
                        {
                            MessageView.showMessage(message: responseMessagefromServer, time: 4.0, verticalAlignment: .bottom)
                        }
                    }else{
                        MessageView.showMessage(message: "Something Went Wrong!", time: 4.0, verticalAlignment: .bottom)
                    }
       //     }
        }
    }
    
    
    func expenseEditApi(ImageData: UIImage, km: String, expense_amount: String, remark: String, typeExpense: String, expense_name: String, from_date: String, to_date: String, num_person: String, meal_status: String, mode: String,  hotel_name: String, fromAddress: String, endAddress: String, personName: String) {
        singleton().lat = UserDefaults.standard.value(forKey: "lat") as! String
        singleton().long = UserDefaults.standard.value(forKey: "lon") as! String
        singleton().Address = UserDefaults.standard.value(forKey: "fullAddress") as! String
        let latitute = Double(singleton().lat) ?? 0.0
        let longitude = Double(singleton().long) ?? 0.0
//        let CurrentAddress = singleton().Address
            
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        let currentDate = formatter.string(from: Date())
        let formatter1 = DateFormatter()
        formatter1.dateFormat = "HH:mm a"
        let currentTime = formatter1.string(from: Date())
        
        
        
        var params = Dictionary<String, Any>()
        params["id"] = String(id)
        params["longitude"] = String(longitude)
        params["longitude2"] = String(longitude)
        params["address"] = fromAddress
        params["address2"] = endAddress
        params["KM"] = km
        params["expense_amount"] = expense_amount
        params["remarks"] = remark
        params["type_of_expense"] = typeExpense
        params["expense_name"] = expense_name
        params["from_date"] = from_date
        params["to_date"] = to_date
        params["num_person"] = num_person
        params["meal_status"] = meal_status
        params["mode"] = mode
        params["latitude"] = String(latitute)
        params["latitude2"] = String(latitute)
        params["hotel_name"] = hotel_name
        params["updateDate"] = currentDate
        params["updateTime"] = currentTime
        params["updatedBy"] = singleton().SalesEmployeeCode
        params["salesemployeecode"] = singleton().SalesEmployeeCode
        params["persons_name"] = personName
        params["attach"] = ImageData
                
        print(params)
        Debug.log("Req is  ==\(params)")
        self.showLoader()
        ServiceHelper.multipartApiCall(params: params, method: .post, apiName: DEVELOPMENT_WEBSERVICES_BASEURL + API_updateExpense, isLoader: true) { (result, error, requestCode) in
                    self.hideLoader()
                    if result != nil {
                        let responseDict = result as! [String:Any]
                        let responseCode = responseDict.validatedValue("status", expected: "" as AnyObject) as! String
                        let responseMessagefromServer = responseDict.validatedValue("message", expected: "" as AnyObject) as! String
                        if responseCode == String(200)
                        {
                            
                          //  AlertController.alert(message: "Profile Image Updated")
                            Debug.log("Response  ==\(responseDict)")
                            AlertController.alert(title: "Ledure galaxy", message: "Expense edit succssfully", acceptMessage: "Ok") {
                                self.nav?.dismiss(animated: false) {
                                    let typeExpense:[String: String] = ["typeExpense": typeExpense]
                                    NotificationCenter.default.post(name: .expenseApiReload, object: nil, userInfo: typeExpense)
                                }
                            }
                        }
                        else
                        {
                            MessageView.showMessage(message: responseMessagefromServer, time: 4.0, verticalAlignment: .bottom)
                        }
                    }else{
                        MessageView.showMessage(message: "Something Went Wrong!", time: 4.0, verticalAlignment: .bottom)
                    }
       //     }
        }
    }
    
}
