//
//  DashboardViewController.swift
//  ledure
//
//  Created by Abhay on 28/10/24.
//

import UIKit
import CoreLocation
class DashboardViewController: UIViewController, UITableViewDelegate, UITableViewDataSource , UIImagePickerControllerDelegate, UINavigationControllerDelegate,CLLocationManagerDelegate {

    var tableData: [[String: Any]] = [["name": "Team Status","Imgaes": "ic_teamSelectedGray"],["name": "Leave Request","Imgaes": "ic_leaveRequest"],["name": "Expenses Request","Imgaes": "ic_walletGray"],["name": "Attendance","Imgaes": "ic_calenderGray"],["name": "Beat Plan","Imgaes": "ic_beatIcon"]]
    
    var galaxyUserName = ""
    var latitute: Double = 0.0
    var longitude: Double = 0.0
    var CurrentAddress = ""
    let locationManager = CLLocationManager()
    var timer: Timer?
    var elapsedSeconds = 0
    @IBOutlet weak var galaxyUserNameLbl: UILabel!
    @IBOutlet weak var ProfileIcon: UIImageView!
    @IBOutlet weak var tablevw: UITableView!
    @IBOutlet weak var checkoutInOutBtn: UIButton!
    @IBOutlet weak var cartCountlbl: UILabel!
    @IBOutlet weak var durationLbl: UILabel!
    override func viewDidLoad() {
        super.viewDidLoad()
        getProfileApi()
        cartCountlbl.setCorner(borderWidth: 0, borderColor: .none, cornerRadius: cartCountlbl.frame.width/2)
        tablevw.register(UINib(nibName: "TeamListTableViewCell", bundle: nil), forCellReuseIdentifier: "TeamListTableViewCell")
        
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        ProfileIcon.setCorner(borderWidth: 1, borderColor: UIColor.white.cgColor, cornerRadius: ProfileIcon.frame.height / 2)
        singleton().firstName = UserDefaults.standard.value(forKey: "_firstName_") as! String
        singleton().lastName = UserDefaults.standard.value(forKey: "_lastName_") as! String
        galaxyUserNameLbl.text = singleton().firstName + " " + singleton().lastName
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
    
    
    @IBAction func profileBtn(_ sender: Any) {
        let vc = profileViewController.instantiate(fromAppStoryboard: .Main)
        self.navigationController?.pushViewController(vc, animated: false)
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
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return tableData.count
    }
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "TeamListTableViewCell", for: indexPath) as! TeamListTableViewCell
        cell.profileIconImg.image = UIImage(named: tableData[indexPath.row]["Imgaes"] as! String)
        cell.teamNameLbl.text = tableData[indexPath.row]["name"] as? String
        return cell
    }
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        
            let vc =  TeamListHirarchyViewController.instantiate(fromAppStoryboard: .ExpenseModule)
            vc.tableDataIndex = indexPath.row
            self.navigationController?.pushViewController(vc, animated: false)
        
    }
   
}
extension DashboardViewController {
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
extension DashboardViewController {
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
                
            }
            else
            {
                AlertController.alert(message: responseMessagefromServer)
            }

        }
       
      
    }
}
extension DashboardViewController {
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
extension DashboardViewController {
    func getProfileApi() {
        var requestDic = [String:Any]()
        singleton().SalesEmployeeCode = UserDefaults.standard.value(forKey: "_SalesEmployeeCode_") as! String
        requestDic = ["SalesEmployeeCode": singleton().SalesEmployeeCode,
          
        ]  as [String : Any]
        
        Debug.log("SalesEmployeeCode: \(requestDic)")
        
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
                 let expenseRate = employeedetail.validatedValue("ExpenseRate", expected: 0 as AnyObject) as! Int
                 let profileImage = resultsTempDict[0].validatedValue("profileImage", expected: "" as AnyObject) as! String
                 
               
                 let imageUrl = DEVELOPMENT_WEBSERVICES_BASEURL + profileImage
                 self.ProfileIcon.loadImage(from: imageUrl, placeholder: UIImage(named: "placeholderIcon"))
                 singleton().firstName = firstName
                 singleton().attendanceTimeStamp = attendanceTimeStamp
                 UserDefaults.standard.set(firstName, forKey: "_firstName_")
                 UserDefaults.standard.set(attendanceTimeStamp, forKey: "_attendanceTimeStamp_")
                 UserDefaults.standard.set(expenseRate, forKey: "_expenseRate_")
                 self.checkInOutStatus()
             }
             else
             {
                 AlertController.alert(message: responseMessagefromServer)
             }
         }
    }
}
