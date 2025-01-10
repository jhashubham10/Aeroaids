//
//  MyPlanViewController.swift
//  ledure
//
//  Created by Abhay on 13/11/24.
//

import UIKit
import DropDown
import GoogleMaps
import CoreLocation
import SafariServices
import FirebaseCore
class MyPlanViewController: UIViewController, UIImagePickerControllerDelegate, UINavigationControllerDelegate,CLLocationManagerDelegate {

    var salesEmployeeCode = singleton().SalesEmployeeCode
    var latitute: Double = 0.0
    var longitude: Double = 0.0
    var CurrentAddress = ""
    let locationManager = CLLocationManager()
    var timer: Timer?
    var elapsedSeconds = 0
    
    //#today, upcomming, missed
    var collectionList = ["Today's", "Upcoming", "Missed"]
    var apistatus = ["today","upcomming","missed"]
    var SelectedIndex = 0
    var dropDownValue = ""
    var listDate = [BeatPlanModel]()
    var filterDate = ""
    private let dropDown = DropDown()
    
    @IBOutlet weak var dateBtn: UIButton!
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var collectionView: UICollectionView!
    @IBOutlet weak var bottowdropdownBtn: UIButton!
    @IBOutlet weak var filterBtn: UIButton!
    @IBOutlet weak var locationBtn: UIButton!
    @IBOutlet weak var addBtn: UIButton!
    @IBOutlet weak var checkoutInOutBtn: UIButton!
    @IBOutlet weak var durationLbl: UILabel!
    override func viewDidLoad() {
        super.viewDidLoad()
        tableView.register(UINib(nibName: "MyBeatPlanTableViewCell", bundle: nil), forCellReuseIdentifier: "MyBeatPlanTableViewCell")
        collectionView.register(UINib(nibName: "LeaveListCollectionViewCell", bundle: nil), forCellWithReuseIdentifier: "LeaveListCollectionViewCell")
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        getProfileApi()
        setui()
        dateBtn.isHidden = SelectedIndex == 0 ? true : false
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        filterDate = formatter.string(from: Date())
        self.getListApi(status: apistatus[SelectedIndex], date: filterDate, priority: dropDownValue)
        let attendaceEndconvertString = convertDateFormat(from: filterDate)
        dateBtn.setTitle(attendaceEndconvertString, for: .normal)
        
        
        
    }
    func setui() {
        addBtn.setCorner(borderWidth: 0, borderColor: nil, cornerRadius: addBtn.frame.height/4)
        bottowdropdownBtn.setCorner(borderWidth: 1, borderColor: AppColor.greenThemeColor?.cgColor, cornerRadius: bottowdropdownBtn.frame.height/4)
        filterBtn.setCorner(borderWidth: 1, borderColor: AppColor.greenThemeColor?.cgColor, cornerRadius: filterBtn.frame.height/4)
        locationBtn.setCorner(borderWidth: 1, borderColor: AppColor.greenThemeColor?.cgColor, cornerRadius: locationBtn.frame.height/4)
       
    }
    func checkInOutStatus() {
        if singleton().attendanceTimeStamp == "" {
            checkoutInOutBtn.setTitle("Check In", for: .normal)
            elapsedSeconds = 0
            stopTimer()
            
        } else {
            checkoutInOutBtn.setTitle("Check Out", for: .normal)
            
            let totalHours = String(singleton().attendanceTimeStamp)
            print(totalHours)
            let dateFormatter = DateFormatter()
            dateFormatter.dateFormat = "yyyy-MM-dd hh:mm:ss a"
            
            if let date = dateFormatter.date(from: totalHours) {
                print("Converted Date: \(date)")
                let currentDate = Date()
                print("the current Date: \(currentDate)")
                let differenceInSeconds = currentDate.timeIntervalSince(date)
                print("the difference in second \(differenceInSeconds)")
                elapsedSeconds = Int(differenceInSeconds)
                startTimer()
               
            }
        }
    }
    // Function to start the timer
       func startTimer() {
           // Schedule a timer to fire every second
           timer = Timer.scheduledTimer(timeInterval: 1.0, target: self, selector: #selector(updateTimer), userInfo: nil, repeats: true)
       }
       
       // Function to stop the timer
       func stopTimer() {
           timer?.invalidate()
           timer = nil
           durationLbl.text = "Duration: " + "00:00:00"
       }
       
       // Function that is called each second
    @objc func updateTimer() {
       // print("the elapsed second is \(elapsedSeconds)")
        if elapsedSeconds > 0 {
            
            elapsedSeconds += 1
            
            let hours = elapsedSeconds / 3600
            let minutes = (elapsedSeconds % 3600) / 60
            let seconds = elapsedSeconds % 60
            
            let timeString = String(format: "%02d:%02d:%02d", hours, minutes, seconds)
            // print("Elapsed time: \(timeString)")
            
            // You could update a label here with the time string
            durationLbl.text = "Duration: " + timeString
        } else {
            print("no updation time")
        }
    }
    @IBAction func checkIn(_ sender: Any) {
        DispatchQueue.global().async {
            if CLLocationManager.locationServicesEnabled() {
                self.locationManager.requestLocation()
                self.locationManager.requestWhenInUseAuthorization()
            } else {
                self.locationManager.requestLocation()
                self.locationManager.requestWhenInUseAuthorization()
                
            }
        }
        locationManager.delegate = self
        locationManager.startMonitoringSignificantLocationChanges()
//        locationManager.requestWhenInUseAuthorization()
        locationManager.desiredAccuracy = kCLLocationAccuracyBest
        locationManager.requestAlwaysAuthorization()
        locationManager.allowsBackgroundLocationUpdates = true
        locationManager.startUpdatingLocation()
        checkoutInOutBtn.addTarget(self, action: #selector(showPopup), for: .touchUpInside)
    }
    
    @objc func showPopup() {
        let alertController = UIAlertController(title: "Choose an Option", message: nil, preferredStyle: .alert)
        
        // Add radio button actions
        alertController.addAction(UIAlertAction(title: "None", style: .default, handler: { _ in
            print("image clicked")
            print("image clicked")
            let imagePickerController = UIImagePickerController()
            imagePickerController.delegate = self
            imagePickerController.sourceType = .camera  // Choose .camera for taking a photo
            self.present(imagePickerController, animated: true, completion: nil)
        }))
        alertController.addAction(UIAlertAction(title: "Self", style: .default, handler: { _ in
            print("Option 2 selected")
        }))
        alertController.addAction(UIAlertAction(title: "Joint Work", style: .default, handler: { _ in
            print("Option 3 selected")
        }))
        
        // Add cancel action
        alertController.addAction(UIAlertAction(title: "Cancel", style: .cancel, handler: nil))
        
        present(alertController, animated: true)
    }
    
    @IBAction func backButtonTapped(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
    }
    @IBAction func mapBtnActn(_ sender: Any) {
        
    }
    @IBAction func addBtnActn(_ sender: Any) {
        let vc = AddBeatPlanViewController.instantiate(fromAppStoryboard: .Dashboard)
        self.navigationController?.pushViewController(vc, animated: false)
    }
    @IBAction func filterActn(_ sender: Any) {
        dropDown.anchorView = filterBtn
        dropDown.selectionAction = { [unowned self] (index: Int, item: String) in
            dropDownValue = item
        }
        dropDown.direction = .bottom
        dropDown.selectionBackgroundColor = AppColor.app_Green ?? .green
        dropDown.selectedTextColor = .white
        dropDown.bottomOffset = CGPoint(x: 0, y:filterBtn.frame.height)
        dropDown.dataSource = ["High", "Medium", "Low"]
        dropDown.show()
        dropDown.selectionAction = { [weak self] (index: Int, item: String) in
            guard let self = self else { return }
            self.getListApi(status: apistatus[SelectedIndex], date: self.filterDate, priority: item)
            //self?.getListApi(status: self?.apistatus[SelectedIndex]!, date: self?.filterDate ?? "", priority: self?.dropDownValue ?? "")
        }
       
    }
    @IBAction func dropDownActn(_ sender: Any) {
        
    }
    @IBAction func dateBtnActn(_ sender: Any) {
        RPicker.selectDate(title: "Select Date", datePickerMode: .date, minDate: nil, maxDate:  nil) { [self] (selcteDate) in
            let formatter = DateFormatter()
            formatter.dateFormat = "yyyy-MM-dd"
            
            self.filterDate = formatter.string(from: selcteDate)
            let convertString = convertDateFormat(from: filterDate)
            dateBtn.setTitle(convertString, for: .normal)
            self.getListApi(status: apistatus[SelectedIndex], date: filterDate, priority: dropDownValue)
        }
    }
}
extension MyPlanViewController {
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
        singleton().lat = UserDefaults.standard.value(forKey: "lat") as! String
        singleton().long = UserDefaults.standard.value(forKey: "lon") as! String
        singleton().Address = UserDefaults.standard.value(forKey: "fullAddress") as! String
        latitute = Double(singleton().lat) ?? 0.0
        longitude = Double(singleton().long) ?? 0.0
        CurrentAddress = singleton().Address
        if let selectedImage = info[.originalImage] as? UIImage {
            
            if singleton().attendanceTimeStamp == ""{
                //  checkoutInOutBtn.setTitle("Check Out", for: .normal)
                attendancePunchApi(image: selectedImage, latitude: String(latitute), longitude: String(longitude), checkInAddress: CurrentAddress, totalHour: String(), type: "start")
            } else {
                //  self.checkoutInOutBtn.setTitle("Check In", for: .normal)
                self.attendancePunchApi(image: selectedImage, latitude: String(latitute), longitude: String(longitude), checkInAddress: CurrentAddress, totalHour: String(elapsedSeconds), type: "stop")
                
                
            }
            
        }
        
        dismiss(animated: true)
    }
    func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
        dismiss(animated: false)
    }
}
extension MyPlanViewController {
    func attendancePunchApi(image: UIImage, latitude: String, longitude: String,checkInAddress: String,totalHour: String, type: String) {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        let currentDate = formatter.string(from: Date())
        let formatter1 = DateFormatter()
        formatter1.dateFormat = "HH:mm:ss a"
        let currentTime = formatter1.string(from: Date())

        let createDated = DateFormatter()
        createDated.dateFormat = "yyyy-MM-dd hh:mm:ss a"
        let cratedDated = createDated.string(from: Date())
        let requestDic = ["CheckIn_Lat": latitude,
                          "CheckIn_Long": longitude,
                          "CheckIn_Address": checkInAddress,
                          "SalesEmployeeCode": singleton().SalesEmployeeCode,
                          "Emp_Name": singleton().firstName,
                          "Type": type,
                          "Total_Hour": totalHour,
                          "Create_Date": currentDate,
                          "File": image,
                          "Create_Time": currentTime,
                          "Created_at": cratedDated,
                          "BeatPlan_Ids": "[]"
                          ]  as [String : Any]
        
      
            
        self.showLoader()
        print(requestDic)
        Debug.log("Req is  ==\(requestDic)")
        ServiceHelper.multipartApiCall(params: requestDic, method: .post, apiName: DEVELOPMENT_WEBSERVICES_BASEURL + API_puchIn, isLoader: true) { result, error, responseCode in
            self.hideLoader()

            if result == nil{  AlertController.alert(title: "", message: "Something went wrong.");return}

            let responseDict = result as! [String:Any]
            let responseCode = responseDict.validatedValue("status", expected: 0 as AnyObject) as! Int
            let responseMessagefromServer = responseDict.validatedValue("message", expected: "" as AnyObject) as! String
            if responseCode == 200
            {
                
                let resultsTempDict = responseDict.validatedValue("data", expected: [[:]] as AnyObject) as! [[String : Any]]
                Debug.log("Response  ==\(responseDict)")
                
                DispatchQueue.main.asyncAfter(deadline: .now()) {
                    self.getProfileApi()
                    
                }
              //  self.checkInOutStatus()
            }
            else
            {
                AlertController.alert(message: responseMessagefromServer)
            }

        }
       
      
    }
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
                 print(firstName, attendanceTimeStamp)
                 
                 singleton().firstName = firstName
                 singleton().attendanceTimeStamp = attendanceTimeStamp
                 UserDefaults.standard.set(firstName, forKey: "_firstName_")
                 UserDefaults.standard.set(attendanceTimeStamp, forKey: "_attendanceTimeStamp_")
                 self.checkInOutStatus()
             }
             else
             {
                 AlertController.alert(message: responseMessagefromServer)
             }
         }
    }
}

extension MyPlanViewController {
    //MARK: - location delegate methods
    func locationManager(_ manager: CLLocationManager, didChangeAuthorization status: CLAuthorizationStatus) {
        if #available(iOS 14.0, *) {
            switch manager.authorizationStatus {
            case .authorizedAlways:
                locationManager.startUpdatingLocation()
            case .notDetermined:
                locationManager.requestWhenInUseAuthorization()
            case .restricted:
                locationManager.requestWhenInUseAuthorization()
            case .denied:
                AlertHelper.showOkCancel(message: "please allow location") {
                    print("ok")
  
                }
                return
            case .authorizedWhenInUse:
                locationManager.startUpdatingLocation()
            @unknown default:
               // addressData.isHidden = false
                break
            }
        } else {
            switch status {
                    case .authorizedWhenInUse:
                        print("Authorized when in use")
                locationManager.startUpdatingLocation()
                    case .authorizedAlways:
                        print("Authorized always")
                locationManager.startUpdatingLocation()
                    case .denied:
                AlertHelper.showOkCancel(message: "please allow location") {
                    print("ok")
                   // self.addressData.isHidden = false
//                    self.gmsmapview.camera = GMSCameraPosition(target: CLLocationCoordinate2D(latitude:  20.5937, longitude:  78.9629), zoom: 4, bearing: 0, viewingAngle: 0)
                    
                }
                    case .restricted:
                        print("Restricted")
                locationManager.requestWhenInUseAuthorization()
                    default:
              //  addressData.isHidden = false
                        print("Unknown error")
                
                    }
        }
    }
    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
       
        guard let currentLocation = locations.last else {
            return
        }
        print(currentLocation)
//        let userLocation :CLLocation = locations[0] as CLLocation
       
        let geocoder = CLGeocoder()
        geocoder.reverseGeocodeLocation(currentLocation) { (placemarks, error) in
            if (error != nil){
              //  print("error in reverseGeocode")
            }else{
                let placemark = placemarks! as [CLPlacemark]
                if placemark.count>0{
                    let placemark = placemarks![0]
                    var addressString : String = ""
                    if placemark.subLocality != nil {
                        addressString = addressString + placemark.subLocality! + ", "
                    }
                    if placemark.thoroughfare != nil {
                        addressString = addressString + placemark.thoroughfare! + ", "
                    }
                    if placemark.locality != nil {
                        addressString = addressString + placemark.locality! + ", "
                    }
                    if placemark.country != nil {
                        addressString = addressString + placemark.country! + ", "
                    }
                    if placemark.postalCode != nil {
                        addressString = addressString + placemark.postalCode! + " "
                    }
                
                    print(addressString)
                    UserDefaults.standard.set("\(currentLocation.coordinate.latitude)", forKey: "lat")
                    UserDefaults.standard.set("\(currentLocation.coordinate.longitude)", forKey: "lon")
                    UserDefaults.standard.set("\(addressString)", forKey: "fullAddress")

                }
            }
        }
    }
    func locationManager(_ manager: CLLocationManager, didFailWithError error: any Error) {
        print(error.localizedDescription)
        print(error)
    }
    
}
    
extension MyPlanViewController: UICollectionViewDelegate, UICollectionViewDataSource,UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return collectionList.count
    }
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "LeaveListCollectionViewCell", for: indexPath) as! LeaveListCollectionViewCell
        cell.leaveLbl.text = collectionList[indexPath.row]
        if indexPath.row == SelectedIndex {
            cell.leaveView.backgroundColor = AppColor.app_Green
            cell.leaveLbl.textColor = AppColor.app_Green
        } else {
            cell.leaveView.backgroundColor = AppColor.app_GrayText
            cell.leaveLbl.textColor = .black
        }
        return cell
    }
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        SelectedIndex = indexPath.row
        self.getListApi(status: apistatus[SelectedIndex], date: filterDate, priority: dropDownValue)
        dateBtn.isHidden = SelectedIndex == 0 ? true : false
        collectionView.reloadData()
        tableView.reloadData()
    }
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(width: collectionView.frame.width/3, height: collectionView.frame.height)
    }
}
extension MyPlanViewController: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if listDate.count == 0 {
            tableView.setEmptyView(image: "No_Data")
        }else{
            tableView.restore()
            return listDate.count
        }
        return 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "MyBeatPlanTableViewCell", for: indexPath) as! MyBeatPlanTableViewCell
        cell.titleLbl.text = listDate[indexPath.row].cardName
        let bpAddressDetails = listDate[indexPath.row].bpAddressDetail

        if indexPath.row < bpAddressDetails.count {
            cell.cityLbl.text = bpAddressDetails[indexPath.row].City
        } else {
            cell.cityLbl.text = "N/A" // or handle gracefully
        }
       // cell.cityLbl.text = listDate[indexPath.row].bpAddressDetail[indexPath.row].City
        cell.rescheduelBtn.isHidden = false
        //MARK: --show attributed timing type--
        let firstPartStr =  "Timing : "
        let secPartStr = listDate[indexPath.row].purpose
        
        let firstPartAttrString = NSMutableAttributedString(attributedString: firstPartStr.strikeThrough(lineColor: AppColor.app_BlackPrimary!, lineThick: 0, textColor: AppColor.app_BlackPrimary!.withAlphaComponent(1), font: UIFont.boldSystemFont(ofSize: 14)))
        let ratioStrAttrString = NSMutableAttributedString(string:secPartStr, attributes:
                                                            [NSAttributedString.Key.foregroundColor: AppColor.app_BlackPrimary!,
                                                             NSAttributedString.Key.font: UIFont.systemFont(ofSize: 14)])
        firstPartAttrString.append(ratioStrAttrString)
        cell.timingLbl.attributedText = firstPartAttrString
        //MARK: --show attributed arrove type--
        let approvefirstPartStr =  "Approve Status : "
        let approvesecPartStr = listDate[indexPath.row].approvalStatus
        
        let approvefirstPartAttrString = NSMutableAttributedString(attributedString: approvefirstPartStr.strikeThrough(lineColor: AppColor.app_BlackPrimary!, lineThick: 0, textColor: AppColor.app_BlackPrimary!.withAlphaComponent(1), font: UIFont.boldSystemFont(ofSize: 14)))
        let approveratioStrAttrString = NSMutableAttributedString(string:approvesecPartStr, attributes:
                                                            [NSAttributedString.Key.foregroundColor: AppColor.app_BlackPrimary!,
                                                             NSAttributedString.Key.font: UIFont.systemFont(ofSize: 14)])
        approvefirstPartAttrString.append(approveratioStrAttrString)
        cell.approveStatusLbl.attributedText = approvefirstPartAttrString
        //MARK: --show attributed priority type--
        let priorityfirstPartStr =  "Priority : "
        let prioritysecPartStr = listDate[indexPath.row].priority
        
        let priorityfirstPartAttrString = NSMutableAttributedString(attributedString: priorityfirstPartStr.strikeThrough(lineColor: AppColor.app_BlackPrimary!, lineThick: 0, textColor: AppColor.app_BlackPrimary!.withAlphaComponent(1), font: UIFont.boldSystemFont(ofSize: 14)))
        let priorityratioStrAttrString = NSMutableAttributedString(string:prioritysecPartStr, attributes:
                                                            [NSAttributedString.Key.foregroundColor: AppColor.app_BlackPrimary!,
                                                             NSAttributedString.Key.font: UIFont.systemFont(ofSize: 14)])
        priorityfirstPartAttrString.append(priorityratioStrAttrString)
        cell.priorityLbl.attributedText = priorityfirstPartAttrString
        //MARK: --show attributed remark type--
        let remarkfirstPartStr =  "Remark : "
        let remarksecPartStr = listDate[indexPath.row].remark
        
        let remarkfirstPartAttrString = NSMutableAttributedString(attributedString: remarkfirstPartStr.strikeThrough(lineColor: AppColor.app_BlackPrimary!, lineThick: 0, textColor: AppColor.app_BlackPrimary!.withAlphaComponent(1), font: UIFont.boldSystemFont(ofSize: 14)))
        let remarkratioStrAttrString = NSMutableAttributedString(string:remarksecPartStr, attributes:
                                                            [NSAttributedString.Key.foregroundColor: AppColor.app_BlackPrimary!,
                                                             NSAttributedString.Key.font: UIFont.systemFont(ofSize: 14)])
        remarkfirstPartAttrString.append(remarkratioStrAttrString)
        cell.remarkLbl.attributedText = remarkfirstPartAttrString
        
        //MARK: --for distance button data --
        if let formatdate = formatDoubleToTwoDecimalPlaces(Double(listDate[indexPath.row].distance) ?? 0.0) {
            cell.directionBtn.setTitle(formatdate + " Km", for: .normal)
        }
        //cell.directionBtn.setTitle("\(listDate[indexPath.row].distance) Km", for: .normal)
        return cell

    }
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let vc = BusinessListDetailViewController.instantiate(fromAppStoryboard: .Customer)
        vc.cardCode = self.listDate[indexPath.item].cardCode
        vc.beatPlanId = Int(self.listDate[indexPath.item].id) ?? 0
        self.navigationController?.pushViewController(vc, animated: false)
    }
    
}
extension MyPlanViewController {
    func getListApi(status: String, date: String, priority: String) {
        singleton().lat = UserDefaults.standard.value(forKey: "lat") as! String
        singleton().long = UserDefaults.standard.value(forKey: "lon") as! String
//        singleton().Address = UserDefaults.standard.value(forKey: "fullAddress") as! String
       let latitute = Double(singleton().lat) ?? 0.0
       let longitude = Double(singleton().long) ?? 0.0
        let requestDic = ["SalesEmployeeCode": salesEmployeeCode,
                          "Status": status,
                          "Latitude": String(latitute),
                          "Longitude": String(longitude),
                          "Date": date,
                          "Priority": priority
        ]  as [String : Any]
        self.showLoader()
        print(requestDic)
        Debug.log("Req is  ==\(requestDic)")
        ServiceHelper.request(requestDic, method: .post, apiName: API_beatPlanList, hudType: .simple) {(result, error, code) in
            
            self.hideLoader()
            
            if result == nil{  AlertController.alert(title: "", message: "Something went wrong.");return}
            
            let responseDict = result as! [String:Any]
            let responseCode = responseDict.validatedValue("status", expected: "" as AnyObject) as! String
            let responseMessagefromServer = responseDict.validatedValue("message", expected: "" as AnyObject) as! String
            if responseCode == String(200)
            {
                
                let resultsTempDict = responseDict.validatedValue("data", expected: [[:]] as AnyObject) as! [[String : Any]]
                self.listDate.removeAll()
                
                self.listDate = BeatPlanModel.beatPlanList(responseArray: resultsTempDict)
                self.tableView.reloadData()
                Debug.log("Response  ==\(responseDict)")
            }
            else
            {
                AlertController.alert(message: responseMessagefromServer)
            }
        }
    }
}
