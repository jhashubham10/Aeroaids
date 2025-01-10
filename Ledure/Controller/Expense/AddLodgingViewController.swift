//
//  AddLodgingViewController.swift
//  ledure
//
//  Created by Abhay on 04/11/24.
//

import UIKit
import DropDown
class AddLodgingViewController: UIViewController {
    
    
    
    
    var nav: UINavigationController?
    var titleName: String = ""
    var selectedDateFilter = ""
    var endDate = ""
    var expenseMode = ""
    
    var typeExpense = "Local"
    var expense_name = "Conveyance"
    var fromLoationtxt : Bool = false
    var toLocationTxt: Bool = false
    var amoutnTxt: Bool = false
    var unitBtnCondition: Bool = false
    
    
    var selectedImage: UIImage?
    var imageUrl : String = ""
    var amount : String = ""
    var location : String = ""
    var tolocation : String = ""
    var remark: String = ""
    var id : String = "0"
    var totalpeople : String = ""
    var salesEmployeeCode = ""
    var hotelNameVariable : String = ""
    private let dropDown = DropDown()
    
    
    
    
    @IBOutlet weak var mainTitle: UILabel!
    @IBOutlet weak var conventanceBtn: UIButton!
    @IBOutlet weak var toBtn: UIButton!
    @IBOutlet weak var hotelName: UITextField!
    @IBOutlet weak var saveBtn: UIButton!
    @IBOutlet weak var cancelBtn: UIButton!
    @IBOutlet weak var amountTextField: CustomTF!
    @IBOutlet weak var locationTextField: UITextField!
    @IBOutlet weak var remarkTextField: UITextField!
    @IBOutlet weak var numberOfPeopleTextField: UITextField!
    @IBOutlet weak var addImageBtn: UIButton!
    @IBOutlet weak var addimageView: UIImageView!
    
    //MARK: --view life cycle--
    override func viewDidLoad() {
        super.viewDidLoad()
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        setUI()
        mainTitle.text = titleName
        setEditUI()
    }
    
    //MARK: --for edit expense
    func setEditUI() {
        if id == String(0) {
            let formatter = DateFormatter()
            formatter.dateFormat = "yyyy-MM-dd"
            selectedDateFilter = formatter.string(from: Date())
            conventanceBtn.setTitle(selectedDateFilter, for: .normal)
            toBtn.setTitle(selectedDateFilter, for: .normal)
            endDate = selectedDateFilter
        } else {
            amountTextField.text = amount
            locationTextField.text =  location
            remarkTextField.text =  remark
            conventanceBtn.setTitle(selectedDateFilter, for: .normal)
            hotelName.text = hotelNameVariable
            numberOfPeopleTextField.text = totalpeople
            toBtn.setTitle(endDate, for: .normal)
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
    func setUI() {
            self.conventanceBtn.setCorner(borderWidth: 1, borderColor: UIColor.gray.cgColor, cornerRadius: self.conventanceBtn.frame.height/4)
            self.toBtn.setCorner(borderWidth: 1, borderColor: UIColor.gray.cgColor, cornerRadius: self.toBtn.frame.height/4)
            self.cancelBtn.setCorner(borderWidth: 1, borderColor: UIColor.gray.cgColor, cornerRadius: cancelBtn.frame.height/4)
            self.amountTextField.setCorner(borderWidth: 1, borderColor: UIColor.gray.cgColor, cornerRadius: amountTextField.frame.height/4)
            self.locationTextField.setCorner(borderWidth: 1, borderColor: UIColor.gray.cgColor, cornerRadius: locationTextField.frame.height/4)
            self.remarkTextField.setCorner(borderWidth: 1, borderColor: UIColor.gray.cgColor, cornerRadius: remarkTextField.frame.height/4)
            self.numberOfPeopleTextField.setCorner(borderWidth: 1, borderColor: UIColor.gray.cgColor, cornerRadius: numberOfPeopleTextField.frame.height/4)
            self.hotelName.setCorner(borderWidth: 1, borderColor: UIColor.gray.cgColor, cornerRadius: hotelName.frame.height/4)
            self.saveBtn.setCorner(borderWidth: 0, borderColor: nil, cornerRadius: saveBtn.frame.height/4)
            
        }
    @IBAction func checkInBtnAction(_ sender: Any) {
        RPicker.selectDate(title: "Select Date", datePickerMode: .date, minDate: nil, maxDate: Date()) { [self] (selcteDate) in
            let formatter = DateFormatter()
            formatter.dateFormat = "yyyy-MM-dd"
            self.selectedDateFilter = formatter.string(from: selcteDate)
            conventanceBtn.setTitle(selectedDateFilter, for: .normal)
        }
    }
    @IBAction func todateBtn(_ sender: Any) {
        RPicker.selectDate(title: "Select Date", datePickerMode: .date, minDate: nil, maxDate: Date()) { [self] (selcteDate) in
            let formatter = DateFormatter()
            formatter.dateFormat = "yyyy-MM-dd"
            self.endDate = formatter.string(from: selcteDate)
            toBtn.setTitle(endDate, for: .normal)
        }
    }
    
        
        @IBAction func saveBtnActn(_ sender: UIButton) {
            guard let amount = amountTextField.text?.trimAll() , !amount.isEmpty else{
                AlertHelper.showAlert(message: "please enter amount")
                return
            }
            
            guard let location = locationTextField.text?.trimAll() , !location.isEmpty else{
                AlertHelper.showAlert(message: "please enter location")
                return
            }
            guard let hotelName = hotelName.text?.trimAll() , !hotelName.isEmpty else{
                AlertHelper.showAlert(message: "please enter hotel Name")
                return
            }
            guard let numberOfPeople = numberOfPeopleTextField.text?.trimAll() , !numberOfPeople.isEmpty else{
                AlertHelper.showAlert(message: "please enter number of people")
                return
            }
            guard let remark = remarkTextField.text?.trimAll() , !remark.isEmpty else{
                AlertHelper.showAlert(message: "please enter number of people")
                return
            }
            
            guard let _ = addimageView.image, addimageView != nil else{
                AlertHelper.showAlert(message: "please click one selfie")
                return
            }
            if id == String(0) {
                lodgingApi(ImageData: selectedImage!, expense_amount: amount, remark: "", typeExpense: typeExpense, expense_name: expense_name, from_date: selectedDateFilter, to_date: endDate, num_person: numberOfPeople, meal_status: "", mode: "", hotel_name: hotelName, fromAddress: location, endAddress: "", personName: remark)
            }
            else {
                self.expenseEditApi(ImageData:  selectedImage!, expense_amount: amount, remark: "", typeExpense: typeExpense, expense_name: expense_name, from_date: selectedDateFilter, to_date: endDate, num_person: numberOfPeople, meal_status: "", mode: expenseMode, hotel_name: hotelName, fromAddress: location, endAddress: "", personName: remark)
           }
            
        }
        @IBAction func cancelActn(_ sender: UIButton) {
            self.nav?.dismiss(animated: false)
        }
        @IBAction func crossActn(_ sender: UIButton) {
            self.nav?.dismiss(animated: false)
        }
        
        

}
    extension AddLodgingViewController: UIImagePickerControllerDelegate, UINavigationControllerDelegate {
        
        @IBAction func gallaybtnActn(_ sender: UIButton) {
            
        }
        @IBAction func imagebtnActn(_ sender: UIButton) {
            let imagePickerController = UIImagePickerController()
            imagePickerController.delegate = self
            imagePickerController.sourceType = .camera  // Choose .camera for taking a photo
            present(imagePickerController, animated: true, completion: nil)
        }
    }
    
    
    extension AddLodgingViewController {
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
        
    }
extension AddLodgingViewController {
    func lodgingApi(ImageData: UIImage, expense_amount: String, remark: String, typeExpense: String, expense_name: String, from_date: String, to_date: String, num_person: String, meal_status: String, mode: String,  hotel_name: String, fromAddress: String, endAddress: String, personName: String) {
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
        
//        
        
        var params = Dictionary<String, Any>()
        params["longitude"] = String(longitude)
        params["longitude2"] = String(longitude)
        params["address"] = fromAddress
        params["address2"] = endAddress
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
    
    
    func expenseEditApi(ImageData: UIImage, expense_amount: String, remark: String, typeExpense: String, expense_name: String, from_date: String, to_date: String, num_person: String, meal_status: String, mode: String,  hotel_name: String, fromAddress: String, endAddress: String, personName: String) {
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






