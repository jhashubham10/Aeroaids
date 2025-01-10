//
//  profileViewController.swift
//  BridgeB2C
//
//  Created by Ashutosh on 13/10/22.
//

import UIKit
import Photos
import PhotosUI
class profileTableViewCell: UITableViewCell {
    
    @IBOutlet weak var valueTextLbl: UILabel!
    @IBOutlet weak var staticTextLbl: UILabel!
    @IBOutlet weak var headingTextLbl: UILabel!
}
protocol selectedOption{
    func selectedItemForPush(selectedItem:String)
}


class profileViewController: UIViewController, selectedOption, PHPickerViewControllerDelegate{
    
    
    
    @available(iOS 14.0, *)
    func picker(_ picker: PHPickerViewController, didFinishPicking results: [PHPickerResult]) {
            for result in results {
                    // Check if the selected item has an image representation
                    if result.itemProvider.canLoadObject(ofClass: UIImage.self) {
                        result.itemProvider.loadObject(ofClass: UIImage.self) { [weak self] image, error in
                            if let error = error {
                                print("Error loading image: \(error.localizedDescription)")
                                return
                            }
                            
                            // Ensure the loaded object is a UIImage
                            guard let image = image as? UIImage else {
                                print("Failed to load image as UIImage.")
                                return
                            }
                            
                            // Handle the selected image (e.g., display it or save it)
                            DispatchQueue.main.async {
                                // Example: Assign to an imageView
                                self?.ProfileIcon.image = image
                                self?.UpdateProfilePictureAPI(ImageData: image)
                            }
                        }
                    } else {
                        print("Selected item is not an image.")
                    }
                
        }
            picker.dismiss(animated: true)
        
    }
    @IBOutlet weak var EditPicBttn: UIButton!
    @IBOutlet weak var ProfileIcon: UIImageView!
    @IBOutlet weak var tableView: UITableView!
     @IBOutlet weak var userEmailLbl: UILabel!
    @IBOutlet weak var userNameLbl: UILabel!
    var staticTextlblArray = ["","Emp Id","Email","Phone","Version"]
    let imagePicker = UIImagePickerController()
   
 

    
    var ContractAttach = [AttachData]()
    var UserImageID = ""
    override func viewDidLoad() {
        super.viewDidLoad()
       
        
       
       
        // Do any additional setup after loading the view.
    }
    func setUI() {
        tableView.delegate = self
        tableView.dataSource = self
        imagePicker.delegate = self
        ProfileIcon.contentMode = .scaleAspectFill
        
        self.userNameLbl.text = singleton().firstName + " " + singleton().lastName
        self.userEmailLbl.text = singleton().position
        self.tableView.separatorStyle = .singleLine
        self.ProfileIcon.layer.cornerRadius = 50
        self.ProfileIcon.layer.borderWidth = 2
        self.ProfileIcon.layer.borderColor = UIColor.systemGreen.cgColor
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        GetImageProfile()
        setUI()
      //  profileUI()
    }
//    func openPhotoPicker() {
//            if let picker = photoPicker {
//                present(picker, animated: true, completion: nil)
//            }
//        }

//    @available(iOS 14.0, *)
//    func profileUI() {
//        var config = PHPickerConfiguration()
//               config.selectionLimit = 1
//               config.filter = .images
//               photoPicker = PHPickerViewController(configuration: config)
//               photoPicker?.delegate = self
//    }
    
    @IBAction func EditBttnAction(_ sender: UIButton) {
        
        let imagePickerController = UIAlertController(title: "Select Image", message: nil, preferredStyle: .actionSheet)

        let cameraAction = UIAlertAction(title: "Take Photo", style: .default) { _ in
            self.openCamera()
        }

        let galleryAction = UIAlertAction(title: "Choose from Library", style: .default) { _ in
            self.checkPhotoLibraryPermission()
          //  self.openGallery()
        }

        let cancelAction = UIAlertAction(title: "Cancel", style: .cancel, handler: nil)

        imagePickerController.addAction(cameraAction)
        imagePickerController.addAction(galleryAction)
        imagePickerController.addAction(cancelAction)

        // Present action sheet for image selection
        present(imagePickerController, animated: true, completion: nil)
        
    }
    @IBAction func BackBttnAction(_ sender: Any) {
        
        self.navigationController?.popViewController(animated: true)
        
    }
    @IBAction func LogoutBttnAction(_ sender: UIButton) {
        
        let alertController = UIAlertController(title: "", message: "Are you sure you want to logout?", preferredStyle: .alert)
    
        let okAction = UIAlertAction(title: "No", style: UIAlertAction.Style.default) {
            UIAlertAction in
            
        }
        
        let Cancel = UIAlertAction(title: "Yes", style: UIAlertAction.Style.destructive) {
            UIAlertAction in
            
//            let mainStoryBoard = UIStoryboard(name: "Main", bundle: nil)
//            let redViewController = mainStoryBoard.instantiateViewController(withIdentifier: "navigationLogin") as! UINavigationController
//            let appDelegate = UIApplication.shared.delegate as! AppDelegate
//            UserDefaults.standard.set(false, forKey: "REMEMBER_USER")
//            appDelegate.window?.rootViewController = redViewController
 
                
            self.API_LOGOUT_USER()
          
            
        }
        alertController.addAction(okAction)
        alertController.addAction(Cancel)
        self.present(alertController, animated: true, completion: nil)
}
    
    
  
    @IBAction func DropDownBttnAction(_ sender: UIButton) {
        
//        let options = self.storyboard?.instantiateViewController(withIdentifier: "optionsTabViewController") as! optionsTabViewController
//        options.modalPresentationStyle = .overFullScreen
//        options.delegate = self
//        self.present(options, animated: false)
    }
    
    func selectedItemForPush(selectedItem: String) {
     //   ["Leads","Customer","Opportunity","Quotation","Order","Invoice","Compaign","Inventory","Reports","Delivery","Ledger"]
        if selectedItem == "Leads"{
            let storyBoard : UIStoryboard = UIStoryboard(name: "Opportunity", bundle:nil)
          /*  let nextViewController = storyBoard.instantiateViewController(withIdentifier: "LeadsVC") as! LeadsVC
            nextViewController.iscomingfromhome = true
            nextViewController.hidesBottomBarWhenPushed = true
            self.navigationController?.pushViewController(nextViewController, animated: true)*/
        }
       else if selectedItem == "Customer"{
           let storyBoard : UIStoryboard = UIStoryboard(name: "Opportunity", bundle:nil)
         /*  let nextViewController = storyBoard.instantiateViewController(withIdentifier: "CustomerVC") as! CustomerVC
           nextViewController.iscomingfromHome = true
           nextViewController.hidesBottomBarWhenPushed = true

           self.navigationController?.pushViewController(nextViewController, animated: true)*/
        }
       else if selectedItem == "Opportunity"{
        /*   let nextVc =  UIStoryboard.loadOpportunityVC()
           nextVc.hidesBottomBarWhenPushed = true

           self.navigationController?.pushViewController(nextVc, animated: true)*/
       }
       else if selectedItem == "Quotation"{
      /*    let nextVc =  UIStoryboard.loadQuotationsVC()
           nextVc.hidesBottomBarWhenPushed = true

          self.navigationController?.pushViewController(nextVc, animated: true)*/
       }
        else if selectedItem == "Order"{
      /*      let nextVc =  UIStoryboard.loadOrdersVC()
            nextVc.hidesBottomBarWhenPushed = true

            self.navigationController?.pushViewController(nextVc, animated: true)*/
        }
        else if selectedItem == "Contact"{
         //  let nextVc =  UIStoryboard.loadQuotationsVC()
         //  self.navigationController?.pushViewController(nextVc, animated: true)
        }
        else if selectedItem == "Invoice"{
        /*    let nextVc =  UIStoryboard.loadInvoiceVC()
            nextVc.hidesBottomBarWhenPushed = true

            self.navigationController?.pushViewController(nextVc, animated: true)*/
        }
        else if selectedItem == "Delivery"{
         /*   let storyBoard : UIStoryboard = UIStoryboard(name: "Opportunity", bundle:nil)
            let nextViewController = storyBoard.instantiateViewController(withIdentifier: "DeliveryVC") as! DeliveryVC
            nextViewController.hidesBottomBarWhenPushed = true

            nextViewController.SelectedType = "OverDue"
            self.navigationController?.pushViewController(nextViewController, animated: true)*/
        }
        else if selectedItem == "Inventory"{
       /*     let nextVc =  UIStoryboard.loadInventoryVC()
            nextVc.hidesBottomBarWhenPushed = true

            self.navigationController?.pushViewController(nextVc, animated: true)*/
        }
        else if selectedItem == "Compaign"{
        /*    let storyBoard : UIStoryboard = UIStoryboard(name: "Opportunity", bundle:nil)
            let nextViewController = storyBoard.instantiateViewController(withIdentifier: "campaignListVC") as! campaignListVC
            nextViewController.hidesBottomBarWhenPushed = true

            self.navigationController?.pushViewController(nextViewController, animated: true)*/
        }
        else if selectedItem == "Ledger"{
            
         /*   let CreditNoteViewController = self.storyboard?.instantiateViewController(withIdentifier: "CreditNoteViewController") as! CreditNoteViewController
            CreditNoteViewController.hidesBottomBarWhenPushed = true
            self.navigationController?.pushViewController(CreditNoteViewController, animated: true)*/
            
        }else if selectedItem == "Cash Discount"{
            
       /*     let CashDiscountViewController = self.storyboard?.instantiateViewController(withIdentifier: "CashDiscountViewController") as! CashDiscountViewController
            CashDiscountViewController.hidesBottomBarWhenPushed = true
            self.navigationController?.pushViewController(CashDiscountViewController, animated: true)*/
        }
        else if selectedItem == "Location"{
            
     /*       let AlllocationList = self.storyboard?.instantiateViewController(withIdentifier: "AllLocationListViewController") as! AllLocationListViewController
            AlllocationList.hidesBottomBarWhenPushed = true
            self.navigationController?.pushViewController(AlllocationList, animated: true)*/
        }
      
        else{
            
        }
    }
    
}
extension profileViewController : UITableViewDelegate , UITableViewDataSource {
    
        func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
            return staticTextlblArray.count
        }
        
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let cell = tableView.dequeueReusableCell(withIdentifier: "profileTableViewCell", for: indexPath) as! profileTableViewCell
        
        switch indexPath.row{
            
        case 0:
            
            cell.staticTextLbl.text = staticTextlblArray[indexPath.row]
            cell.headingTextLbl.isHidden = false
            cell.staticTextLbl.isHidden = true
            cell.valueTextLbl.isHidden = true
            cell.valueTextLbl.text = ""
            cell.valueTextLbl.textColor = .black

            
        case 1:
            
            cell.headingTextLbl.isHidden = true
            cell.staticTextLbl.isHidden = false
            cell.valueTextLbl.isHidden = false
            cell.staticTextLbl.text = staticTextlblArray[indexPath.row]
            cell.valueTextLbl.text = singleton().employeeID
            cell.valueTextLbl.textColor = .black

        case 2:
            
            cell.headingTextLbl.isHidden = true
            cell.staticTextLbl.isHidden = false
            cell.valueTextLbl.isHidden = false
            cell.staticTextLbl.text = staticTextlblArray[indexPath.row]
            cell.valueTextLbl.text = singleton().EmailAddress
            cell.valueTextLbl.textColor = .black

        case 3:
            
            cell.headingTextLbl.isHidden = true
            cell.staticTextLbl.isHidden = false
            cell.valueTextLbl.isHidden = false
            cell.staticTextLbl.text = staticTextlblArray[indexPath.row]
            cell.valueTextLbl.text = singleton().phone
            cell.valueTextLbl.textColor = .black

      
      

        case 4:
            
            cell.headingTextLbl.isHidden = true
            cell.staticTextLbl.isHidden = false
            cell.valueTextLbl.isHidden = false
            cell.staticTextLbl.text = staticTextlblArray[indexPath.row]
            cell.valueTextLbl.textColor = .black

            if let appVersion = Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String {
                cell.valueTextLbl.text = "\(appVersion).0"
            }
            
        default:
            
            break
        }
        
        
        return cell
        
    }
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 45
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
     
        if indexPath.row == 5{
       
        }
    }
    
}
extension profileViewController {
    
//    func changeLocationSharingOptions(){
//        
//        var params = [String:Any]()
//        
//        params["Emp_Id"] = singleton().id
//        params["LocationSharing"] = singleton().isSharingLocationOnOF
//        
//        self.showLoader()
//        
//        Debug.log("Request  of map is == \(params)")
//
//        ServiceHelper.request(params, method: .post, apiName: ChangeLoationSharingOnOf, hudType: .simple) {(result, error, code) in
//            
//            self.hideLoader()
//            
//            if result == nil{  AlertController.alert(title: "", message: "Something went wrong.");return}
//            
//            let responseDict = result as! [String:Any]
//            let responseCode = responseDict.validatedValue("status", expected: 0 as AnyObject) as! Int
//            let responseMessagefromServer = responseDict.validatedValue("message", expected: "" as AnyObject) as! String
//            if responseCode == 200
//            {
//                
//              //let resultsTempDict = responseDict.validatedValue("data", expected: [[:]] as AnyObject) as! [[String : Any]]
//               AlertController.alert(message: "Status Updated")
//              
//           
//            }
//            else
//            {
//                
//            AlertController.alert(message: responseMessagefromServer)
//                
//            }
//        }
//    }
    
   
}

extension profileViewController:  UIImagePickerControllerDelegate, UINavigationControllerDelegate {

     func openCamera() {
        if UIImagePickerController.isSourceTypeAvailable(.camera) {
            imagePicker.sourceType = .camera
            imagePicker.allowsEditing = true // Enable image editing (including cropping)
            
            present(imagePicker, animated: true, completion: nil)
        } else {
            print("Camera not available")
        }
    }
    func phOpenGallary() {
        
        if #available(iOS 14.0, *) {
            var configuration = PHPickerConfiguration()
            configuration.filter = .images // Or use `.any` for both images and videos
            configuration.selectionLimit = 1 // Adjust as needed

            let picker = PHPickerViewController(configuration: configuration)
            picker.delegate = self
            present(picker, animated: true, completion: nil)
        } else {
            // Fallback on earlier versions
        }
       
       
    }
    func openGallery() {
        if UIImagePickerController.isSourceTypeAvailable(.photoLibrary) {
            imagePicker.sourceType = .photoLibrary
            imagePicker.allowsEditing = true // Enable image editing (including cropping)
            present(imagePicker, animated: true, completion: nil)
        }
        
    }
    func checkPhotoLibraryPermission() {
        let status = PHPhotoLibrary.authorizationStatus()
        switch status {
        case .authorized:
            DispatchQueue.main.async {
                if #available(iOS 14.0, *) {
                    self.phOpenGallary()
                } else {
                    self.openGallery()
                }
            }
        case .denied, .restricted:
            print("Photo library access is denied or restricted.")
        case .notDetermined:
            PHPhotoLibrary.requestAuthorization { newStatus in
                if newStatus == .authorized {
                    DispatchQueue.main.async {
                        if #available(iOS 14.0, *) {
                            self.phOpenGallary()
                        } else {
                            self.openGallery()
                        }
                    }
                } else {
                    print("Permission not granted.")
                }
            }
        default:
            break
        }
    }
    // Delegate method to handle image selection
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey: Any]) {
        if let selectedImage = info[.editedImage] as? UIImage ?? info[.originalImage] as? UIImage {
                    print("Selected image: \(selectedImage)")
            ProfileIcon.image = selectedImage
            UpdateProfilePictureAPI(ImageData: selectedImage)
                }
       
        picker.dismiss(animated: true, completion: nil)
    }

    func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
        picker.dismiss(animated: true, completion: nil)
    }
     
    
    func UpdateProfilePictureAPI(ImageData : UIImage){
        
        let formatter = DateFormatter()
        formatter.dateFormat = "dd-MM-yyyy HH:mm:ss a"
        let currentDate = formatter.string(from: Date())

        var params = Dictionary<String, Any>()
        
//        params["id"] = UserImageID
//        params["File"] = ImageData
//        params["LinkType"] = "ProfilePic"
//        params["LinkID"] = singleton().id
//        params["Caption"] = ""
//        params["CreateDate"] = currentDate
//        params["CreateTime"] = currentDate
//        params["UpdateDate"] =  ""
//        params["UpdateTime"] = ""
        
        
        params["SalesEmployeeCode"] = singleton().SalesEmployeeCode
        params["Image"] = ImageData
       
        
     //   employee/bizz_image_upload
     //   "attachment/create"
        Debug.log("request isss here ==== \(params)")
        self.showLoader()
        ServiceHelper.multipartApiCall(params: params, method: .post, apiName: DEVELOPMENT_WEBSERVICES_BASEURL + API_image_upload, isLoader: true) { (result, error, requestCode) in
            self.hideLoader()
            if result != nil {
                let results = result as! Dictionary<String, AnyObject>
                
            //    print("resiutls is ===== \(results)")
                var responseCode = 0
                if let numberString = results["status"] as? String,
                   let number = Int(numberString) {
                     responseCode = number
                 } else {
                 }
                
                 if responseCode == 200 {
                    AlertController.alert(message: "Profile Updated Sucesfully")
                     self.GetImageProfile()
                 }else {
                    MessageView.showMessage(message: results["message"] as! String, time: 4.0, verticalAlignment: .bottom)
                 }
            }else {
                MessageView.showMessage(message: (error?.localizedDescription)!, time: 4.0, verticalAlignment: .bottom)
            }
        }
    }
     
    
    func GetImageProfile1(){
        
        var params = [String:Any]()

        params["LinkID"] = singleton().id
        params["LinkType"] = "ProfilePic"
        
        self.showLoader()
        Debug.log("request   ==\(params)")
        
        ServiceHelper.request(params, method: .post, apiName: APIAllAttachments, hudType: .simple) {(result, error, code) in
            
            self.hideLoader()
            if result == nil{  AlertController.alert(title: "", message: "Something went wrong.");return}
            
            let responseDict = result as! [String:Any]
            let responseCode = responseDict.validatedValue("status", expected: 0 as AnyObject) as! Int
            let responseMessagefromServer = responseDict.validatedValue("message", expected: "" as AnyObject) as! String
            
            Debug.log("Response of imags   ==\(responseDict)")

            if responseCode == 200
            {
                let resultsTempDict = responseDict.validatedValue("data", expected: [[:]] as AnyObject) as! [[String : Any]]
                self.ContractAttach.removeAll()
                self.ContractAttach = AttachData.AttachmentData(responseArray: resultsTempDict)
                if self.ContractAttach.count > 0{
 
                    self.UserImageID = self.ContractAttach[0].id
                    
                    let imageURLString = DEVELOPMENT_WEBSERVICES_BASEURL + self.ContractAttach[0].File
                                      if let imageURL = URL(string: imageURLString) {
                                           // Fetch the image data from the URL
                                          URLSession.shared.dataTask(with: imageURL) { [weak self] data, response, error in
                                              if let error = error {
                                                  print("Error loading image: \(error.localizedDescription)")
                                              } else if let data = data, let image = UIImage(data: data) {
                                                   // Update the UI on the main queue
                                                  DispatchQueue.main.async {
                                                      self?.ProfileIcon.image = image
                                                   }
                                               }
                                        }.resume()
                                }
                        
                }else{
                   // AlertController.alert(message: "No Files Attached")
                }

              }
            else
            {
                AlertController.alert(message: responseMessagefromServer)
            }
        }
    }
    
    func GetImageProfile() {
        
        var params = [String: Any]()
        
        params["SalesEmployeeCode"] = singleton().SalesEmployeeCode
         
        ServiceHelper.request(params, method: .post, apiName: API_profile, hudType: .simple) { [self] (result, error, code) in
 
            let responseDict = result as! [String:Any]
            
            let responseCode = responseDict.validatedValue("status", expected: 0 as AnyObject) as! Int
            let responseMessagefromServer = responseDict.validatedValue("message", expected: "" as AnyObject) as! String
            let resultsTempDict = responseDict.validatedValue("data", expected: [[:]] as AnyObject) as! [[String : Any]]
            
            Debug.log("Response BP One  ==\(responseDict)")
            
            if responseCode == 200 {
                let resultsTempDict = responseDict.validatedValue("data", expected: [[:]] as AnyObject) as! [[String : Any]]
                let attendanceTimeStamp = resultsTempDict[0].validatedValue("attendance_timestamp", expected: "" as AnyObject) as! String
                let employeedetail = resultsTempDict[0].validatedValue("employee_detail", expected: [:] as AnyObject)  as! [String : Any]
                let firstName = employeedetail.validatedValue("firstName", expected: "" as AnyObject) as! String
                let lastName = employeedetail.validatedValue("lastName", expected: "" as AnyObject) as! String
                let phone = resultsTempDict[0].validatedValue("phone", expected: ""  as AnyObject) as! String
                let emailAddress = resultsTempDict[0].validatedValue("email", expected: ""  as AnyObject) as! String
                let employee = employeedetail.validatedValue("EmployeeID", expected: ""  as AnyObject) as! String
                let position = employeedetail.validatedValue("position", expected: ""  as AnyObject) as! String
                print(firstName, attendanceTimeStamp)
                
                singleton().firstName = firstName
                singleton().lastName = lastName
                singleton().attendanceTimeStamp = attendanceTimeStamp
                singleton().phone = phone
                singleton().EmailAddress = emailAddress
                singleton().employeeID = employee
                singleton().position = position
                UserDefaults.standard.set(firstName, forKey: "_firstName_")
                UserDefaults.standard.set(attendanceTimeStamp, forKey: "_attendanceTimeStamp_")
                UserDefaults.standard.set(lastName, forKey: "_lastName_")
                UserDefaults.standard.set(phone, forKey: "_phone_")
                UserDefaults.standard.set(emailAddress, forKey: "_emailAddress_")
                UserDefaults.standard.set(employee, forKey: "_employeeID_")
                UserDefaults.standard.set(position, forKey: "_position_")
                self.setUI()
                let profileImage = resultsTempDict[0].validatedValue("profileImage", expected: "" as AnyObject) as! String
 
                let imageUrl = DEVELOPMENT_WEBSERVICES_BASEURL + profileImage
                self.ProfileIcon.loadImage(from: imageUrl, placeholder: UIImage(named: "placeholderIcon"))
                self.tableView.reloadData()

              }else if responseCode == 401 {
                
                MessageView.showMessage(message: "Session Expired, Please Login Again", time: 4.0, verticalAlignment: .bottom)
                let mainStoryBoard = UIStoryboard(name: "Main", bundle: nil)
                let redViewController = mainStoryBoard.instantiateViewController(withIdentifier: "navigationLoginNew") as! UINavigationController
                let appDelegate = UIApplication.shared.delegate as! AppDelegate
                appDelegate.isPINVerified = false
                appDelegate.window?.rootViewController = redViewController
                
            }
            else
            {
                AlertController.alert(title: "", message: responseMessagefromServer)
            }
        }
    }
    
    func API_LOGOUT_USER() {
        
        
        singleton().phone = UserDefaults.standard.value(forKey: "_phone_") as! String
        var params = [String: Any]()
        
        
        params["mobile"] = singleton().phone
//        params["SalesEmployeeCode"] = singleton().SalesEmployeeCode
        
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
                
                    let appDelegate =  UIApplication.shared.delegate as! AppDelegate
                appDelegate.isPINVerified = false
                 
                    UserDefaults.standard.setValue(nil, forKey: "PINVALUE")
                let domain = Bundle.main.bundleIdentifier!
                UserDefaults.standard.removePersistentDomain(forName: domain)
                    UserDefaults.standard.synchronize()
                    
                     UserData.setIsLogin(false)
                     let imageDataDict:[String: Bool] = ["isForGotPIN": true]
                     NotificationCenter.default.post(name: NSNotification.Name(rawValue: "UpdateHomeScreenAfterPINVerification") , object: nil, userInfo: imageDataDict)
                    
                    let mainStoryBoard = UIStoryboard(name: "Main", bundle: nil)
                let redViewController = mainStoryBoard.instantiateViewController(withIdentifier: "navigationLogin") as! UINavigationController
                    UserDefaults.standard.set(false, forKey: "REMEMBER_USER")

                    appDelegate.window?.rootViewController = redViewController
//                appDelegate.window?.makeKeyAndVisible()
                    
                   
                
            } else
            {
                AlertController.alert(title: "", message: responseMessagefromServer)
            }
        }
        
    }
}

