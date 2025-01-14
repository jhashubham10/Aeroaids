//
//  OrdersTabViewController.swift
//  ledure
//
//  Created by Abhay on 28/10/24.
//

import UIKit
import CircleProgressBar
import GoogleMaps
import CoreLocation
import SafariServices
import FirebaseCore
class OrdersTabViewController: UIViewController, UIImagePickerControllerDelegate, UINavigationControllerDelegate,CLLocationManagerDelegate {
    
    
    var latitute: Double = 0.0
    var longitude: Double = 0.0
    var CurrentAddress = ""
    let locationManager = CLLocationManager()
    var timer: Timer?
    var elapsedSeconds = 0
    var listDate = [BeatPlanModel]()
    var galaxyUserName = ""
    var dashboardData = [DashboardModel]()
    var ContractAttach = [AttachData]()
    var UserImageID = ""
    var completed_visit = 0
    var total_visit = 0
    
    
    var imageListData = [ImageUploadModel]()
    var circularViewDuration: TimeInterval = 2
    private var circularProgressBar: CircularProgressBar!
    private var circularProgressBarSeond: CircularProgressBarSecond!
    var mapView: GMSMapView!
    
    @IBOutlet weak var galaxyUserNameLbl: UILabel!
    @IBOutlet weak var view1: UIView!
    @IBOutlet weak var view2: UIView!
    @IBOutlet weak var view3: UIView!
    @IBOutlet weak var ProfileIcon: UIImageView!
    @IBOutlet weak var circularprogress1: UIView!
    @IBOutlet weak var circularprogress2: UIView!
    @IBOutlet weak var cartCountlbl: UILabel!
    @IBOutlet weak var checkoutInOutBtn: UIButton!
    @IBOutlet weak var addBtn: UIButton!
    @IBOutlet weak var durationLbl: UILabel!
    @IBOutlet weak var tableView: UITableView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        
        
        setUI()
        dashboardApi()
        setupcircular()
        setUpCircularProgressBarView()
        tableView.register(UINib(nibName: "MyBeatPlanTableViewCell", bundle: nil), forCellReuseIdentifier: "MyBeatPlanTableViewCell")
        cartCountlbl.setCorner(borderWidth: 0, borderColor: .none, cornerRadius: cartCountlbl.frame.width/2)
        addBtn.setCorner(borderWidth: 0, borderColor: nil, cornerRadius: addBtn.frame.height/4)
//            locationManager.delegate = self
//            locationManager.desiredAccuracy = kCLLocationAccuracyBest
//            locationManager.requestWhenInUseAuthorization()
//            locationManager.startUpdatingLocation()
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        getProfileApi()
        singleton().firstName = UserDefaults.standard.value(forKey: "_firstName_") as! String
        singleton().lastName = UserDefaults.standard.value(forKey: "_lastName_") as! String
        galaxyUserNameLbl.text = singleton().firstName + " " + singleton().lastName
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        var currentDate = formatter.string(from: Date())
        getListApi(status: "today", date: currentDate, priority: "")
        ProfileIcon.setCorner(borderWidth: 1, borderColor: UIColor.white.cgColor, cornerRadius: ProfileIcon.frame.height / 2)
        
    }
    func setUpCircularProgressBarView() {
        let width: CGFloat = 134
        let height: CGFloat = 150
        let xPosition = (circularprogress1.bounds.width - width) / 2
        let yPosition = (circularprogress1.bounds.height - height) / 2
        circularProgressBar = CircularProgressBar(frame: CGRect(x: 0, y: 10, width: 100, height: 100))
        circularProgressBar.center = circularprogress1.center
        circularprogress1.addSubview(circularProgressBar)
        circularProgressBar.translatesAutoresizingMaskIntoConstraints = true
        // Set progress after a delay (for demo)
        DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
//            self.circularProgressBar.setProgress(to: 0.75, withAnimation: true)
        }
        
        // Pass data to the circular progress bar
//        let dateData = "\(self.completed_visit)/\(self.total_visit)" // Example dynamic date data
        let dateData = "0/6"
        let progressValue: CGFloat = 0.0 // Example progress value
                
        updateCircularProgress(date: dateData, progress: progressValue)
    }
    
    func updateCircularProgress(date: String, progress: CGFloat) {
            // Update CircularProgressBar with dynamic values
            circularProgressBar.updateProgressBar(data: date, progress: progress)
        }
    
    func setupcircular() {
        
        let width: CGFloat = 134
        let height: CGFloat = 150
        let xPosition = (circularprogress2.bounds.width - width) / 2
        let yPosition = (circularprogress2.bounds.height - height) / 2
        circularProgressBarSeond = CircularProgressBarSecond(frame: CGRect(x: xPosition - 210, y: yPosition-10 , width: 100, height: 100))
     //   circularProgressBarSeond = CircularProgressBarSecond()
     //   circularProgressBarSeond.center = circularprogress2.center
        circularprogress2.addSubview(circularProgressBarSeond)
        circularProgressBarSeond.translatesAutoresizingMaskIntoConstraints = false
        // Set progress after a delay (for demo)
        NSLayoutConstraint.activate([
            circularProgressBarSeond.centerXAnchor.constraint(equalTo: circularprogress2.centerXAnchor),
            circularProgressBarSeond.centerYAnchor.constraint(equalTo: circularprogress2.centerYAnchor),
            circularProgressBarSeond.widthAnchor.constraint(equalTo: circularprogress2.widthAnchor) ,
            circularProgressBarSeond.heightAnchor.constraint(equalTo: circularprogress2.widthAnchor)
                ])
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
            self.circularProgressBarSeond.setProgress(to: 0.5, withAnimation: true)
        }

        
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
           durationLbl.text = "Duration: \n" + "00:00:00"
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
            durationLbl.text = "Duration: \n" + timeString
        } else {
            print("no updation time")
        }
    }
    
    @objc func openSettings(sender:UIButton!)
    {
        print("image from cliked")
        
    }
   
    
    
    @IBAction func profileBtn(_ sender: Any) {
        let vc = profileViewController.instantiate(fromAppStoryboard: .Main)
        self.navigationController?.pushViewController(vc, animated: false)
    }
    @IBAction func addBtn(_ sender: Any) {
        let vc = AddBeatPlanViewController.instantiate(fromAppStoryboard: .Dashboard)
        self.navigationController?.pushViewController(vc, animated: false)
        
       // AlertController.alert(message: "work in progress")
        
    }
    @IBAction func myplans(_ sender: Any) {
        let vc = MyPlanViewController.instantiate(fromAppStoryboard: .Dashboard)
        self.navigationController?.pushViewController(vc, animated: false)
       // AlertController.alert(message: "work in progress")
    }
    @IBAction func secondaryPartner(_ sender: Any) {
        AlertController.alert(message: "work in progress")
    }
    @IBAction func leads(_ sender: Any) {
        AlertController.alert(message: "work in progress")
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
    
    func setUI() {
        view1.setCorner(borderWidth: 1, borderColor: UIColor.gray.cgColor, cornerRadius: 10)
        view2.setCorner(borderWidth: 1, borderColor: UIColor.gray.cgColor, cornerRadius: 10)
        view3.setCorner(borderWidth: 1, borderColor: UIColor.gray.cgColor, cornerRadius: 10)
        circularprogress1.setCorner(borderWidth: 1, borderColor: UIColor.gray.cgColor, cornerRadius: 10)
        circularprogress2.setCorner(borderWidth: 1, borderColor: UIColor.gray.cgColor, cornerRadius: 10)
    }
}
extension OrdersTabViewController: UITableViewDelegate, UITableViewDataSource {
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
        cell.rescheduelBtn.isHidden = true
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
        print("the first distance is \(listDate[indexPath.row].distance)")
        
        
//        DispatchQueue.main.asyncAfter(deadline: .now()) {
        
   //         cell.directionBtn.setTitle("\(listDate[indexPath.row].distance) Km", for: .normal)
//        }
       
        return cell
    }
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let vc = BusinessListDetailViewController.instantiate(fromAppStoryboard: .Customer)
        vc.cardCode = self.listDate[indexPath.item].cardCode
        vc.beatPlanId = Int(self.listDate[indexPath.item].id) ?? 0
        self.navigationController?.pushViewController(vc, animated: false)
    }
    
}
extension OrdersTabViewController {
    func getListApi(status: String, date: String, priority: String) {
        if let latitude = UserDefaults.standard.value(forKey: "lat") as? String,
           let longitude = UserDefaults.standard.value(forKey: "lon") as? String {
            singleton().lat = latitude
            singleton().long = longitude
        } else {
            print("Latitude or longitude not found in UserDefaults.")
            singleton().lat = "0.0" // Provide a default value
            singleton().long = "0.0" // Provide a default value
        }
        
//        singleton().Address = UserDefaults.standard.value(forKey: "fullAddress") as! String
       let latitute = Double(singleton().lat) ?? 0.0
       let longitude = Double(singleton().long) ?? 0.0
        let requestDic = ["SalesEmployeeCode": singleton().SalesEmployeeCode,
                          "Status": status,
                          "Latitude": latitute,
                          "Longitude": longitude,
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



extension OrdersTabViewController {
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


extension OrdersTabViewController {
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
                if !resultsTempDict.isEmpty {
                    let attendanceTimeStamp = resultsTempDict[0].validatedValue("attendance_timestamp", expected: "" as AnyObject) as! String
                    let employeedetail = resultsTempDict[0].validatedValue("employee_detail", expected: [:] as AnyObject)  as! [String : Any]
                    let firstName = employeedetail.validatedValue("firstName", expected: "" as AnyObject) as! String
                    print(firstName, attendanceTimeStamp)
                    let profileImage = resultsTempDict[0].validatedValue("profileImage", expected: "" as AnyObject) as! String
                    
                    self.UserImageID = profileImage
                    
                    let imageUrl = DEVELOPMENT_WEBSERVICES_BASEURL + self.UserImageID
                    self.ProfileIcon.loadImage(from: imageUrl, placeholder: UIImage(named: "placeholderIcon"))
                    
                    singleton().firstName = firstName
                    singleton().attendanceTimeStamp = attendanceTimeStamp
                    UserDefaults.standard.set(firstName, forKey: "_firstName_")
                    UserDefaults.standard.set(attendanceTimeStamp, forKey: "_attendanceTimeStamp_")
                    self.checkInOutStatus()
                }
            }
            
            else
            {
                AlertController.alert(message: responseMessagefromServer)
            }
        }
    }
    func dashboardApi() {
        var requestDic = [String:Any]()
        singleton().SalesEmployeeCode = UserDefaults.standard.value(forKey: "_SalesEmployeeCode_") as! String
        requestDic = ["SalesEmployeeCode": singleton().SalesEmployeeCode,
                      "FromDate":"2024-07-01",
                      "ToDate":"2024-07-31"
        
          
        ]  as [String : Any]
        ServiceHelper.request(requestDic, method: .post, apiName: API_Dashboard, hudType: .simple) {(result, error, code) in
             
             self.hideLoader()
             
             if result == nil{  AlertController.alert(title: "", message: "Something went wrong.");return}
             
             let responseDict = result as! [String:Any]
            let responseCode = responseDict.validatedValue("status", expected: "" as AnyObject) as! String
             let responseMessagefromServer = responseDict.validatedValue("message", expected: "" as AnyObject) as! String
            Debug.log("Response  ==\(responseDict)")
            if responseCode == String(200)
             {
                 let resultsTempDict = responseDict.validatedValue("data", expected: [[:]] as AnyObject) as! [[String : Any]]
                let data = DashboardModel.dashboardPlanData(responseArray: resultsTempDict)
                self.dashboardData = data
                print("dashboard Data = \(self.dashboardData[0].attendance_count), \(self.dashboardData[0].completed_visit), \(self.dashboardData[0].total_visit)")
                self.completed_visit = self.dashboardData[0].completed_visit
                self.total_visit = self.dashboardData[0].total_visit
             }
             else
             {
                 AlertController.alert(message: responseMessagefromServer)
             }
         }
    }
}

extension OrdersTabViewController {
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

class CircularProgressBar: UIView {
    
    private var progressLayer = CAShapeLayer()
    private var trackLayer = CAShapeLayer()
    private var percentageLabel = UILabel()
    private let dateLabel = UILabel()
    
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        createCircularPath()
        setupLabels()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        createCircularPath()
        setupLabels()
    }

    private func setupLabels() {
            
            // Date Label
            dateLabel.translatesAutoresizingMaskIntoConstraints = false
            dateLabel.textAlignment = .center
            dateLabel.font = UIFont.systemFont(ofSize: 14)
            dateLabel.textColor = .gray
        dateLabel.text = "28/31"
            addSubview(dateLabel)
            
            // Layout
            NSLayoutConstraint.activate([
                
                dateLabel.centerXAnchor.constraint(equalTo: centerXAnchor),
                dateLabel.centerYAnchor.constraint(equalTo: centerYAnchor)
//                dateLabel.topAnchor.constraint(equalTo: percentageLabel.bottomAnchor, constant: 5)
            ])
        }
    
    private func createCircularPath() {
        // Define the circular path
        let circularPath = UIBezierPath(
            arcCenter: center,
            radius: frame.size.width / 2,
            startAngle: -.pi / 2,
            endAngle: 1.5 * .pi,
            clockwise: true
        )
        
        // Track layer (background circle)
        trackLayer.path = circularPath.cgPath
        trackLayer.fillColor = UIColor.clear.cgColor
        trackLayer.strokeColor = UIColor.lightGray.cgColor
        trackLayer.lineWidth = 10
        trackLayer.strokeEnd = 1
        layer.addSublayer(trackLayer)
        
        // Progress layer (animated circle)
        progressLayer.path = circularPath.cgPath
        progressLayer.fillColor = UIColor.clear.cgColor
        progressLayer.strokeColor = AppColor.greenThemeColor?.cgColor
        progressLayer.lineWidth = 10
        progressLayer.strokeEnd = 0
        
        layer.addSublayer(progressLayer)
    }
    
    // Method to update the date and progress from external view controllers
        func updateProgressBar(data: String, progress: CGFloat) {
            dateLabel.text = data
            let clampedValue = max(0, min(progress, 1))
            
            let animation = CABasicAnimation(keyPath: "strokeEnd")
            animation.toValue = clampedValue
            animation.duration = 1
            animation.fillMode = .forwards
            animation.isRemovedOnCompletion = false
            progressLayer.add(animation, forKey: "progressAnim")
        }
    
    func setProgress(to value: CGFloat, withAnimation: Bool = true) {
        let clampedValue = max(0, min(value, 1))
        let percentage = Int(clampedValue * 100)
        percentageLabel.text = "\(percentage)%"// Ensure value is between 0 and 1
        if withAnimation {
            let animation = CABasicAnimation(keyPath: "strokeEnd")
            animation.toValue = clampedValue
            animation.duration = 1
            animation.fillMode = .forwards
            animation.isRemovedOnCompletion = false
            
            progressLayer.add(animation, forKey: "progressAnim")
        } else {
            progressLayer.strokeEnd = clampedValue
        }
    }
}
class CircularProgressBarSecond: UIView {
    
    private var progressLayer = CAShapeLayer()
    private var trackLayer = CAShapeLayer()
    private var percentageSecondLabel = UILabel()
    private let dateSecondLabel = UILabel()
    
    private var monthLabel = UILabel()
    private let dateLabel = UILabel()
    
    
    override init(frame: CGRect) {
        super.init(frame: frame)
       
        createCircularPath()
        setupLabels()
        updateDateProgress()
  //      CircularProgressBarSecond.translatesAutoresizingMaskIntoConstraints = false
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        createCircularPath()
        setupLabels()
        updateDateProgress()
     //   CircularProgressBarSecond.translatesAutoresizingMaskIntoConstraints = false
    }
    
    private func createCircularPath() {
        // Define the circular path
        let circularPath = UIBezierPath(
            arcCenter: CGPoint(x: bounds.midX + 45, y: bounds.midY + 55),
            radius: frame.size.width / 2,
            startAngle: -.pi / 2,
            endAngle: 1.5 * .pi,
            clockwise: true
        )
        
        // Track layer (background circle)
        trackLayer.path = circularPath.cgPath
        trackLayer.fillColor = UIColor.clear.cgColor
        trackLayer.strokeColor = UIColor.lightGray.cgColor
        trackLayer.lineWidth = 10
        trackLayer.strokeEnd = 1
        layer.addSublayer(trackLayer)
        
        // Progress layer (animated circle)
     //   progressLayer.translatesAutoresizingMaskIntoConstraints = false
        progressLayer.path = circularPath.cgPath
        progressLayer.fillColor = UIColor.clear.cgColor
        progressLayer.strokeColor = AppColor.greenThemeColor?.cgColor
        progressLayer.lineWidth = 10
        progressLayer.strokeEnd = 0
        layer.addSublayer(progressLayer)
        
        
    }
//    private func setupLabels() {
//        
//            // Percentage Label
//        percentageSecondLabel.translatesAutoresizingMaskIntoConstraints = false
//        percentageSecondLabel.textAlignment = .center
//        percentageSecondLabel.font = UIFont.boldSystemFont(ofSize: 24)
//        percentageSecondLabel.textColor = .black
//        percentageSecondLabel.text = "0%"
//            addSubview(percentageSecondLabel)
//        
//            // Date Label
//        dateSecondLabel.translatesAutoresizingMaskIntoConstraints = false
//        dateSecondLabel.textAlignment = .center
//        dateSecondLabel.font = UIFont.systemFont(ofSize: 14)
//        dateSecondLabel.textColor = .gray
//        dateSecondLabel.text = "28/31"
//            addSubview(dateSecondLabel)
//            
//            // Layout
//            NSLayoutConstraint.activate([
//                percentageSecondLabel.centerXAnchor.constraint(equalTo: centerXAnchor),
//                percentageSecondLabel.centerYAnchor.constraint(equalTo: centerYAnchor, constant: -5),
//                
//                dateSecondLabel.centerXAnchor.constraint(equalTo: centerXAnchor),
//                dateSecondLabel.topAnchor.constraint(equalTo: percentageSecondLabel.bottomAnchor, constant: 5)
//            ])
//        }
    
    private func setupLabels() {
            monthLabel.translatesAutoresizingMaskIntoConstraints = false
            monthLabel.textAlignment = .center
            monthLabel.font = UIFont.boldSystemFont(ofSize: 18)
            monthLabel.textColor = .black
            addSubview(monthLabel)
            
            dateLabel.translatesAutoresizingMaskIntoConstraints = false
            dateLabel.textAlignment = .center
            dateLabel.font = UIFont.systemFont(ofSize: 14)
            dateLabel.textColor = .gray
            addSubview(dateLabel)
            
            NSLayoutConstraint.activate([
                monthLabel.centerXAnchor.constraint(equalTo: centerXAnchor),
                monthLabel.centerYAnchor.constraint(equalTo: centerYAnchor, constant: -5),
                
                dateLabel.centerXAnchor.constraint(equalTo: centerXAnchor),
                dateLabel.topAnchor.constraint(equalTo: monthLabel.bottomAnchor, constant: 5)
            ])
        }
    
    private func updateDateProgress() {
            let currentDate = Date()
            let calendar = Calendar.current
            
            let day = calendar.component(.day, from: currentDate)
            let monthName = DateFormatter().monthSymbols[calendar.component(.month, from: currentDate) - 1]
            
            let range = calendar.range(of: .day, in: .month, for: currentDate)
            let totalDays = range?.count ?? 30
            
            let progress = CGFloat(day) / CGFloat(totalDays)
            
            // Update labels
            monthLabel.text = monthName
            dateLabel.text = "\(day)/\(totalDays)"
            
            // Update progress bar
            setProgress(to: progress, withAnimation: true)
        }
    
    func setProgress(to value: CGFloat, withAnimation: Bool = true) {
            let clampedValue = max(0, min(value, 1))
            
            if withAnimation {
                let animation = CABasicAnimation(keyPath: "strokeEnd")
                animation.toValue = clampedValue
                animation.duration = 1
                animation.fillMode = .forwards
                animation.isRemovedOnCompletion = false
                progressLayer.add(animation, forKey: "progressAnim")
            } else {
                progressLayer.strokeEnd = clampedValue
            }
        }
    
//    func setProgress(to value: CGFloat, withAnimation: Bool = true) {
//        let clampedValue = max(0, min(value, 1))
//        let percentage = Int(clampedValue * 100)
//        percentageSecondLabel.text = "\(percentage)%"// Ensure value is between 0 and 1
//        
//        if withAnimation {
//            let animation = CABasicAnimation(keyPath: "strokeEnd")
//            animation.toValue = clampedValue
//            animation.duration = 1
//            animation.fillMode = .forwards
//            animation.isRemovedOnCompletion = false
//            
//            progressLayer.add(animation, forKey: "progressAnim")
//        } else {
//            progressLayer.strokeEnd = clampedValue
//        }
//    }
}
