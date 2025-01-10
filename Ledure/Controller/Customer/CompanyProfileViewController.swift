//
//  CompanyProfileViewController.swift
//  ledure
//
//  Created by Abhay on 26/11/24.
//

import UIKit
import Photos
import Alamofire
class CompanyProfileViewController: UIViewController {

    var data = ["Company Profile","Outlet Pics"]
    var SelectedIndex = 0
    var cardCode = ""
    var companyProfileList = [CompanyProfileModel]()
    var cardname = ""
    var outletsPics = [OutletsModel]()
    var selectImage: UIImage?
    let imagePicker = UIImagePickerController()
    var collectionList: [UIImage] = []
    
    @IBOutlet weak var titleNav: UILabel!
    @IBOutlet weak var subtitleLbl: UILabel!
    @IBOutlet weak var collectionVw: UICollectionView!
    @IBOutlet weak var profileImg: UIImageView!
    @IBOutlet weak var nameLbl: UILabel!
    @IBOutlet weak var contactNumberBtn: UIButton!
    @IBOutlet weak var mailBtn: UIButton!
    @IBOutlet weak var addressBtn: UIButton!
    @IBOutlet weak var addressTimeBtn: UIButton!
    @IBOutlet weak var companyTypeLbl: UILabel!
    @IBOutlet weak var companyNumberLbl: UILabel!
    @IBOutlet weak var idDocumentVw: UIView!
    @IBOutlet weak var pancardBtn: UIButton!
    @IBOutlet weak var aadharCardBtn: UIButton!
    @IBOutlet weak var gstTinBtn: UIButton!
    @IBOutlet weak var pancardImg: UIImageView!
    @IBOutlet weak var aadharCardImg: UIImageView!
    @IBOutlet weak var gstTinImg: UIImageView!
    @IBOutlet weak var outletsView: UIView!
    @IBOutlet weak var companProfileView: UIView!
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var createOutletsView: UIView!
    @IBOutlet weak var remarkTextField: UITextField!
    @IBOutlet weak var addImageBtn: UIButton!
    @IBOutlet weak var outletsCollectionview: UICollectionView!
    @IBOutlet weak var saveBtn: UIButton!
    @IBOutlet weak var cancelBtn: UIButton!
    @IBOutlet weak var notesHeight: NSLayoutConstraint!
    @IBOutlet weak var notesCollectionviewHeight: NSLayoutConstraint!
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        collectionVw.register(UINib(nibName: "LeaveListCollectionViewCell", bundle: nil), forCellWithReuseIdentifier: "LeaveListCollectionViewCell")
        outletsCollectionview.register(UINib(nibName: "NotesImagesCollectionViewCell", bundle: nil), forCellWithReuseIdentifier: "NotesImagesCollectionViewCell")
        idDocumentVw.setCorner(borderWidth: 1, borderColor: AppColor.app_FontLightGray?.cgColor, cornerRadius: idDocumentVw.frame.height/20)
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
            self.notesHeight.constant = 0
            self.notesCollectionviewHeight.constant = 0
            self.outletsView.layoutIfNeeded()
        }
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        imagePicker.delegate = self
        
        setData()
        setUI()
        outletsList()
        addOutlets()
        DispatchQueue.main.async {
            self.updateViewConstraints()
        }
        
    }
    
    override func updateViewConstraints() {
        super.updateViewConstraints()
        
        if self.collectionList.count != 0 {
            self.notesCollectionviewHeight.constant = 47
            }else{
                self.notesCollectionviewHeight.constant = 0
            }
            self.view.layoutIfNeeded()
        }
    
    
    func addOutlets() {
        
        remarkTextField.setCorner(borderWidth: 1, borderColor: UIColor.gray.cgColor, cornerRadius: remarkTextField.frame.height/10)
        addImageBtn.setCorner(borderWidth: 1, borderColor: UIColor.gray.cgColor, cornerRadius: addImageBtn.frame.height/10)
        createOutletsView.setCorner(borderWidth: 1, borderColor: UIColor.gray.cgColor, cornerRadius: createOutletsView.frame.height/10)
        saveBtn.setCorner(borderWidth: 0, borderColor: nil, cornerRadius: saveBtn.frame.height/4)
        cancelBtn.setCorner(borderWidth: 1, borderColor: UIColor.gray.cgColor, cornerRadius: cancelBtn.frame.height/10)
    }
    func setUI() {
        if SelectedIndex == 0 {
            companProfileView.isHidden = false
            outletsView.isHidden = true
            apicall()
        } else if SelectedIndex == 1 {
            companProfileView.isHidden = true
            outletsView.isHidden = false
            
        }
    }
    func setData() {
        titleNav.text = cardCode
        if !companyProfileList.isEmpty {
             let cardName = companyProfileList[0].cardName
            cardname = cardName
            let contactNumber = companyProfileList[0].phone1
            let mail = companyProfileList[0].emailAddress
            let compnayNumber = companyProfileList[0].groupCode
            if  !companyProfileList[0].bpAddresses.isEmpty {
                let address = companyProfileList[0].bpAddresses[0].addressName
                let addresstime =  companyProfileList[0].bpAddresses[0].block
                let city = companyProfileList[0].bpAddresses[0].city
                let state = companyProfileList[0].bpAddresses[0].state
                let gstIn = companyProfileList[0].bpAddresses[0].gstin
                print(cardName , contactNumber, mail, address, addresstime,city, state)
                addressBtn.setTitle(address, for: .normal)
                addressTimeBtn.setTitle(addresstime + " " + city + " " + state, for: .normal)
                gstTinBtn.setTitle(gstIn ?? "N/A", for: .normal)
                subtitleLbl.text = addresstime + " " + city + " " + state
            }
            nameLbl.text = cardName
            contactNumberBtn.setTitle(contactNumber ?? "N/A", for: .normal)
            mailBtn.setTitle(mail ?? "N/A", for: .normal)
            companyNumberLbl.text = compnayNumber
        } else {
            print("company profile list is empty")
        }
    }
    @IBAction func leavecancelBtnActn(_ sender: UIButton) {
        DispatchQueue.main.asyncAfter(deadline: .now()) {
            self.notesHeight.constant = 0
            self.notesCollectionviewHeight.constant = 0
            self.outletsView.layoutIfNeeded()
        }

    }
    @IBAction func leaveSaveBtnActn(_ sender: UIButton) {
        
        guard let leaveReasonText = remarkTextField.text,!leaveReasonText.isEmpty else {
            AlertController.alert(title: "please enter some remak")
            return}
        guard  collectionList.count > 0 else {
            AlertController.alert(title: "please add some image")
            return}
        
        createOutletsApi(remark: leaveReasonText, title: "", file: (selectImage ?? UIImage(named: ""))!)
        
    }
    @IBAction func backActn(_ sender: UIButton) {
        self.navigationController?.popViewController(animated: false)
    }
    @IBAction func plusActn(_ sender: UIButton) {
        
        DispatchQueue.main.asyncAfter(deadline: .now()) {
            self.notesHeight.constant = 254
            self.notesCollectionviewHeight.constant = 0
            self.outletsView.layoutIfNeeded()
        }
    }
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
    @objc func deleteItem(_ sender: UIButton) {
        let index = sender.tag
            if index >= 0 && index < collectionList.count {
                collectionList.remove(at: index)
                outletsCollectionview.reloadData()
                DispatchQueue.main.async {
                    self.updateViewConstraints()
                }// Reload the collection view to reflect changes
            } else {
                print("Invalid index: \(index)")
            }
    }
}
extension CompanyProfileViewController: UICollectionViewDelegate, UICollectionViewDataSource,UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        if collectionView == collectionVw {
            return data.count
        } else if collectionView == outletsCollectionview {
            return collectionList.count
        }
        return 0
    }
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        if collectionView == collectionVw {
            let cell = collectionVw.dequeueReusableCell(withReuseIdentifier: "LeaveListCollectionViewCell", for: indexPath) as! LeaveListCollectionViewCell
            cell.leaveLbl.text = data[indexPath.row]
            if indexPath.row == SelectedIndex {
                cell.leaveView.backgroundColor = AppColor.app_Green
                cell.leaveLbl.textColor = AppColor.app_Green
            } else {
                cell.leaveView.backgroundColor = AppColor.app_GrayText
                cell.leaveLbl.textColor = .black
            }
            return cell
        } else if collectionView == outletsCollectionview {
            let cell = outletsCollectionview.dequeueReusableCell(withReuseIdentifier: "NotesImagesCollectionViewCell", for: indexPath) as! NotesImagesCollectionViewCell
            cell.deleteButton.tag = indexPath.item
            cell.deleteButton.addTarget(self, action: #selector(deleteItem), for: .touchUpInside)
            cell.prepareForReuse()
            cell.configure(with: collectionList[indexPath.item])
            print(collectionList)
            
            return cell
        }
        return UICollectionViewCell()
    }
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        SelectedIndex = indexPath.row
        setUI()
        self.tableView.reloadData()
        collectionVw.reloadData()
    }
    func collectionView(_ collectionView: UICollectionView, willDisplay cell: UICollectionViewCell, forItemAt indexPath: IndexPath) {
        if collectionView == outletsCollectionview {
            if collectionList.count > 0 {
                DispatchQueue.main.async {
                    self.updateViewConstraints()
                }
                
            }
        }
    }
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        if collectionView == outletsCollectionview {
            return CGSize(width: outletsCollectionview.frame.width/3, height: outletsCollectionview.frame.height)
        } else if collectionView == collectionVw {
            return CGSize(width: collectionVw.frame.width/2, height: collectionVw.frame.height)
        }
        return .zero
    }
}
extension CompanyProfileViewController {
    func outletsList() {
        let requestDic = [
            "CardCode": cardCode
                          ]  as [String : Any]
        

        print(requestDic)
        Debug.log("Req is  ==\(requestDic)")

        ServiceHelper.request(requestDic, method: .post, apiName: API_all_outlets, hudType: .simple) {(result, error, code) in

            if result == nil{  AlertController.alert(title: "", message: "Something went wrong.");return}
            
            let responseDict = result as! [String:Any]
            let responseCode = responseDict.validatedValue("status", expected: "" as AnyObject) as! String
            let responseMessagefromServer = responseDict.validatedValue("message", expected: "" as AnyObject) as! String
            if responseCode == String(200)
            {
                
                let resultsTempDict = responseDict.validatedValue("data", expected: [[:]] as AnyObject) as! [[String : Any]]
                self.outletsPics.removeAll()
                self.outletsPics = OutletsModel.bpPlanMarkStatus(responseArray: resultsTempDict)
//                self.tableView.reloadData()
//                self.outletsCollectionview.reloadData()
               
                Debug.log("Response  ==\(responseDict)")
            }
            else
            {
                AlertController.alert(message: responseMessagefromServer)
            }
        }
    }
    func apicall() {
        let requestDic = [
            "CardCode": cardCode,
                          ]  as [String : Any]
        

        print(requestDic)
        Debug.log("Req is  ==\(requestDic)")

        ServiceHelper.request(requestDic, method: .post, apiName: API_galaxy_one, hudType: .simple) {(result, error, code) in

            if result == nil{  AlertController.alert(title: "", message: "Something went wrong.");return}
            
            let responseDict = result as! [String:Any]
            let responseCode = responseDict.validatedValue("status", expected: 0 as AnyObject) as! Int
            let responseMessagefromServer = responseDict.validatedValue("message", expected: "" as AnyObject) as! String
            if responseCode == 200
            {
                
                let resultsTempDict = responseDict.validatedValue("data", expected: [[:]] as AnyObject) as! [[String : Any]]
                self.companyProfileList.removeAll()
                self.companyProfileList = CompanyProfileModel.companyProfile(responseArray: resultsTempDict)
                //self.tableview.reloadData()
                self.setData()
                Debug.log("Response  ==\(responseDict)")
            }
            else
            {
                AlertController.alert(message: responseMessagefromServer)
            }
        }
    }
    func createOutletsApi(remark: String, title: String,file: UIImage) {
        
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        let currentDate = formatter.string(from: Date())
        let formatter1 = DateFormatter()
        formatter1.dateFormat = "HH:mm:ss a"
        let currentTime = formatter1.string(from: Date())
        
        let createDated = DateFormatter()
        createDated.dateFormat = "yyyy-MM-dd hh:mm:ss a"
        let cratedDated = createDated.string(from: Date())
        let requestDic = [
            "SalesEmployeeCode": singleton().SalesEmployeeCode,
            "CardCode": cardCode,
            "CardName": cardname,
            "Title": title,
            "Remark": remark,
            "File": file,
            "Create_Date": currentDate,
            "Create_Time": currentTime
        ]  as [String : Any]
        
        
        
        self.showLoader()
        print(requestDic)
        Debug.log("Req is  ==\(requestDic)")
//        ServiceHelper.multipartApiMultiImageCall(params: requestDic, method: .post, images: file, apiName: DEVELOPMENT_WEBSERVICES_BASEURL + API_galaxy_outlets, isLoader: true) { result, error, responseCode in
            
        
        ServiceHelper.multipartApiCall(params: requestDic, method: .post, apiName: DEVELOPMENT_WEBSERVICES_BASEURL + API_galaxy_outlets, isLoader: true) { result, error, responseCode in
            self.hideLoader()
            
            if result == nil{  AlertController.alert(title: "", message: "Something went wrong.");return}
            
            let responseDict = result as! [String:Any]
            let responseCode = responseDict.validatedValue("status", expected: "" as AnyObject) as! String
            let responseMessagefromServer = responseDict.validatedValue("message", expected: "" as AnyObject) as! String
            if responseCode == String(200)
            {
                
                let resultsTempDict = responseDict.validatedValue("data", expected: [[:]] as AnyObject) as! [[String : Any]]
                Debug.log("Response  ==\(responseDict)")
                self.remarkTextField.text = ""
                self.collectionList.removeAll()
                self.selectImage = nil
                DispatchQueue.main.asyncAfter(deadline: .now()) {
                    self.notesHeight.constant = 0
                    self.notesCollectionviewHeight.constant = 0
                    self.outletsView.layoutIfNeeded()
                }
                DispatchQueue.main.asyncAfter(deadline: .now()) {
                    AlertController.alert(title: "Ledure galaxy", message: "create outlets succesfully", acceptMessage: "Ok") {
                        
                        self.outletsList()
                    }
                    
                    
                }
                //  self.checkInOutStatus()
            }
            else
            {
                AlertController.alert(message: responseMessagefromServer)
            }
            
        }
    }
}
extension CompanyProfileViewController: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if outletsPics.count == 0 {
            tableView.setEmptyView(image: "No_Data")
        }else{
            tableView.restore()
            return outletsPics.count
        }
        return 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "ImagesTableViewCell", for: indexPath) as! ImagesTableViewCell
        cell.collectionviewData = outletsPics[indexPath.row].Attach
        cell.titleLbl.text = outletsPics[indexPath.row].Remark
        return cell
    }
    
    
}
extension CompanyProfileViewController:  UIImagePickerControllerDelegate, UINavigationControllerDelegate {
    
    func openCamera() {
        if UIImagePickerController.isSourceTypeAvailable(.camera) {
            imagePicker.sourceType = .camera
            imagePicker.allowsEditing = true // Enable image editing (including cropping)
            
            present(imagePicker, animated: true, completion: nil)
        } else {
            print("Camera not available")
        }
    }
    
    func openGallery() {
        if UIImagePickerController.isSourceTypeAvailable(.photoLibrary) {
            imagePicker.sourceType = UIImagePickerController.SourceType.photoLibrary
            imagePicker.allowsEditing = true // Enable image editing (including cropping)
            present(imagePicker, animated: true, completion: nil)
        }
        
    }
    func checkPhotoLibraryPermission() {
        let status = PHPhotoLibrary.authorizationStatus()
        switch status {
        case .authorized:
            DispatchQueue.main.async {
                self.openGallery()
            }
        case .denied, .restricted:
            print("Photo library access is denied or restricted.")
            showSettingsAlert(for: "plese give me permission")
        case .notDetermined:
            PHPhotoLibrary.requestAuthorization { newStatus in
                if newStatus == .authorized {
                    DispatchQueue.main.async {
                        self.openGallery()
                    }
                } else {
                    print("Permission not granted.")
                }
            }
        default:
            break
        }
    }
    func showSettingsAlert(for feature: String) {
        let alert = UIAlertController(
            title: "\(feature) Access Required",
            message: "Please enable \(feature) access in Settings to use this feature.",
            preferredStyle: .alert
        )
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel, handler: nil))
        alert.addAction(UIAlertAction(title: "Settings", style: .default) { _ in
            if let settingsURL = URL(string: UIApplication.openSettingsURLString) {
                UIApplication.shared.open(settingsURL, options: [:], completionHandler: nil)
            }
        })
        present(alert, animated: true, completion: nil)
    }

    // Delegate method to handle image selection
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey: Any]) {
        if let selectedImage = info[.editedImage] as? UIImage {
            print("Selected image: \(selectedImage)")
            selectImage = selectedImage
            collectionList.append(selectedImage)
            DispatchQueue.main.async {
                self.updateViewConstraints()
            }
        } else if let originalImage = info[.originalImage] as? UIImage {
            selectImage = originalImage
            collectionList.append(originalImage)
            DispatchQueue.main.async {
                self.updateViewConstraints()
            }
        }
        self.outletsCollectionview.reloadData()
        picker.dismiss(animated: true, completion: nil)
    }
    
    func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
        picker.dismiss(animated: true, completion: nil)
    }
    
}

