//
//  AppDelegate.swift
//  Ledure
//
//  Created by Apple on 15/12/24.
//

import UIKit
import UIKit
import GoogleMaps
import CoreLocation
import GooglePlaces
import AppTrackingTransparency
import AdSupport
import IQKeyboardManagerSwift
import FirebaseCore

//@main
var googleMapApiKey = "AIzaSyC79ZOGdbbAohWb_W-TdnFpdhje2xcn4YI"
@UIApplicationMain
class AppDelegate: UIResponder, UIApplicationDelegate,CLLocationManagerDelegate {


   // var googleMapApiKey = "AIzaSyC79ZOGdbbAohWb_W-TdnFpdhje2xcn4YI"
    var window: UIWindow?
    var appNav : UINavigationController?
    let locationManager = CLLocationManager()
    var isPINVerified : Bool = false
    var backgroundUpdateTask: UIBackgroundTaskIdentifier!
    var backgroundTaskTimer:Timer! = Timer()

    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
       
        FirebaseApp.configure()
        GMSServices.provideAPIKey("AIzaSyC79ZOGdbbAohWb_W-TdnFpdhje2xcn4YI")
        GMSPlacesClient.provideAPIKey("AIzaSyC79ZOGdbbAohWb_W-TdnFpdhje2xcn4YI")
        
        IQKeyboardManager.shared.enable = true
        IQKeyboardManager.shared.shouldResignOnTouchOutside = true
        
        locationManager.delegate = self
        locationManager.startMonitoringSignificantLocationChanges()
        locationManager.requestWhenInUseAuthorization()
        locationManager.desiredAccuracy = kCLLocationAccuracyBest
        locationManager.requestAlwaysAuthorization()
        locationManager.allowsBackgroundLocationUpdates = true
        locationManager.startUpdatingLocation()
        setRootViewController()
        return true
    }
    func setRootViewController() {
        window = UIWindow(frame: UIScreen.main.bounds)
        appNav = UINavigationController.init(rootViewController:rootViewController())
        appNav?.setNavigationBarHidden(true, animated: true)
        window?.rootViewController = appNav //rootViewController()
        window?.makeKeyAndVisible()
 
    }
    func setTabBarDashboard(selectInd:Int)  {
        let tabbarVC = tabBarController.instantiate(fromAppStoryboard: .Main)
        let nav = UINavigationController(rootViewController: tabbarVC)
        nav.navigationBar.isHidden = false
        tabbarVC.selectedIndex = selectInd
        self.window = UIWindow(frame: UIScreen.main.bounds)
        window?.rootViewController = nav
        window?.makeKeyAndVisible()
    }
    
    fileprivate func rootViewController() -> UIViewController {
              
        let storyBoard : UIStoryboard = UIStoryboard(name: "Main", bundle:nil)
        return  (storyBoard.instantiateViewController(withIdentifier: "LaunchScreenViewController") as? LaunchScreenViewController)!
            
    }
    
    func applicationWillEnterForeground(_ application: UIApplication) {
            doBackgroundTask()
//        if self.backgroundTaskTimer != nil {
//                self.backgroundTaskTimer.invalidate()
//                self.backgroundTaskTimer = nil
//            }
    }
    func applicationDidBecomeActive(_ application: UIApplication) {
        print("App became active.")
        doBackgroundTask()
        // Code to handle the app being active, regardless of launch or foreground
    }
    // MARK: UISceneSession Lifecycle
    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        guard let currentLocation = locations.last else {
            return
        }
        print(currentLocation)
      //  let userLocation :CLLocation = locations[0] as CLLocation
       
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
    func doBackgroundTask() {
        self.updateLocationInBackground()
       // DispatchQueue.global(qos: .default).async {
           // self.beginBackgroundTask()
//
//            if self.backgroundTaskTimer != nil {
//                self.backgroundTaskTimer.invalidate()
//                self.backgroundTaskTimer = nil
//            }

            //Making the app to run in background forever by calling the API
          //  if singleton().isSharingLocationOnOF == "1"{
                self.backgroundTaskTimer = Timer.scheduledTimer(timeInterval: 300, target: self, selector: #selector(self.updateLocationInBackground), userInfo: nil, repeats: true)
                RunLoop.current.add(self.backgroundTaskTimer, forMode: RunLoop.Mode.default)
                RunLoop.current.run()
         //   }
            // End the background task.
          //  self.endBackgroundTask()

 //       }
    }
    func beginBackgroundTask() {
        self.backgroundUpdateTask = UIApplication.shared.beginBackgroundTask(withName: "Track trip", expirationHandler: {
            self.endBackgroundTask()
        })
    }
    func endBackgroundTask() {
        UIApplication.shared.endBackgroundTask(self.backgroundUpdateTask)
        self.backgroundUpdateTask = UIBackgroundTaskIdentifier.invalid
    }
    @objc func updateLocationInBackground(){
        
        
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        let currentDate = formatter.string(from: Date())
        let formatter1 = DateFormatter()
        formatter1.dateFormat = "h:mm a"
        let currentTime = formatter1.string(from: Date())
        let lat = UserDefaults.standard.string(forKey: "lat")
        let long = UserDefaults.standard.string(forKey: "lon")
        let fullAddress = UserDefaults.standard.string(forKey: "fullAddress")
      //  singleton().SalesEmployeeCode = UserDefaults.standard.value(forKey: "_SalesEmployeeCode_") as! String
        print("the sales employee code in background location is \(singleton().SalesEmployeeCode)")
        
        var uniqueIdentifier1 = ""
        // Usage
        if let uniqueIdentifier = getUniqueDeviceIdentifier() {
            print("Unique Device Identifier: \(uniqueIdentifier)")
             uniqueIdentifier1 = uniqueIdentifier
        } else {
            print("Failed to retrieve unique identifier")
        }
        
        let requestDic = [
            "SalesEmployeeCode": singleton().SalesEmployeeCode,
            "Latitude": lat ?? "",
            "Longitude": long ?? "",
            "Address": fullAddress ?? "",
            "Create_Date": currentDate,
            "Create_Time": currentTime,
            "device_id": uniqueIdentifier1
        ] as [String : Any]
        singleton().Session.getactivitymapsRequest(params: requestDic) {(success, responseDic, error) in
            if success{
                AlertController.alert(message: "Updated Sucessfully")
            }else{
                if error?.localizedDescription == AppMessage.ConnectionErrorMsg {
                }
                else if error?.localizedDescription == AppMessage.ServerErrorMsg {
                }
                
                else{
                }
            }
        }
    }
    func application(_ application: UIApplication, configurationForConnecting connectingSceneSession: UISceneSession, options: UIScene.ConnectionOptions) -> UISceneConfiguration {
        // Called when a new scene session is being created.
        // Use this method to select a configuration to create the new scene with.
        return UISceneConfiguration(name: "Default Configuration", sessionRole: connectingSceneSession.role)
    }

    func application(_ application: UIApplication, didDiscardSceneSessions sceneSessions: Set<UISceneSession>) {
        // Called when the user discards a scene session.
        // If any sessions were discarded while the application was not running, this will be called shortly after application:didFinishLaunchingWithOptions.
        // Use this method to release any resources that were specific to the discarded scenes, as they will not return.
    }


}

extension UIApplication {
    class func topViewController(controller: UIViewController? = UIApplication.shared.keyWindow?.rootViewController) -> UIViewController? {
        if let navigationController = controller as? UINavigationController {
            return topViewController(controller: navigationController.visibleViewController)
        }
        if let tabController = controller as? UITabBarController {
            if let selected = tabController.selectedViewController {
                return topViewController(controller: selected)
            }
        }
        if let presented = controller?.presentedViewController {
            return topViewController(controller: presented)
        }
        return controller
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
