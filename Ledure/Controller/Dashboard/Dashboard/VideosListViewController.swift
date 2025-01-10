//
//  VideosListViewController.swift
//  ledure
//
//  Created by Abhay on 28/10/24.
//


import UIKit
import SafariServices
import AVFoundation
import SideMenu
import CoreLocation
class VideosListViewController: UIViewController , UIImagePickerControllerDelegate, UINavigationControllerDelegate,CLLocationManagerDelegate{
    
   
    var document_id = ""
    var HeaderTitle = ""
    var DocumentList = [TicketsListModel]()
    var HeaderLists = [TicketsListModel]()
    private var searchTimer: Timer?
    var searchTextData = ""
    var Selectedtags = "All"
    var CategorytitleArray = [String]()
    var DocTypetitleArray = [String]()
    var IdtitleArray = [String]()
    var SelectedIndex = 0
    
    
    var galaxyUserName = ""
    var latitute: Double = 0.0
    var longitude: Double = 0.0
    var CurrentAddress = ""
    let locationManager = CLLocationManager()
    var timer: Timer?
    var elapsedSeconds = 0
    
    
    
    
    @IBOutlet weak var galaxyUserNameLbl: UILabel!
    @IBOutlet weak var ProfileIcon: UIImageView!
    @IBOutlet weak var TableView: UITableView!
    @IBOutlet weak var DocumentCollectionView: UICollectionView!
    @IBOutlet weak var CategoryCollectionView: UICollectionView!
    @IBOutlet weak var checkoutInOutBtn: UIButton!
    @IBOutlet weak var searchVw: UIView!
    @IBOutlet weak var SearchTextField: UITextField!
    @IBOutlet weak var CartCountlbl: UILabel!
    @IBOutlet weak var durationLbl: UILabel!
   
    @IBOutlet weak var UserNameLbl: UILabel!
    @IBOutlet weak var ProfileBttn: UIButton!
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        DocumentCollectionView.register(UINib(nibName: "VideosListTableViewCell", bundle: nil), forCellWithReuseIdentifier: "VideosListTableViewCell")
//        TableView.delegate = self
//        TableView.dataSource = self
//        TableView.separatorStyle = .none
   //     ProfileIcon.layer.cornerRadius = 17.5
        self.document_id = ""
        self.HeaderTitle = "Tech Specification"
        searchVw.setCorner(borderWidth: 1, borderColor: AppColor.greenThemeColor?.cgColor, cornerRadius: searchVw.frame.height/6)
        DocumentCollectionView.delegate = self
        DocumentCollectionView.dataSource = self
        CategoryCollectionView.delegate = self
        CategoryCollectionView.dataSource = self
//        self.UserNameLbl.text = singleton().CardName
        self.SearchTextField.delegate = self
        CartCountlbl.clipsToBounds = true
        CartCountlbl.layer.cornerRadius = 10
     //   APIToGetUserProfile()
        API_DOCUMENTS_LISTS()
       // API_All_tags_LISTS()
        API_DOCUMENTS_LISTSHeader()
        // Do any additional setup after loading the view.
        NotificationCenter.default.addObserver(self, selector: #selector(self.dismissSidemenu(notification:)), name: Notification.Name("DissmissSideMenu"), object: nil)
//        setupDocumentCollectionView()
    }
    override func viewWillAppear(_ animated: Bool) {
        ProfileIcon.setCorner(borderWidth: 1, borderColor: UIColor.white.cgColor, cornerRadius: ProfileIcon.frame.height / 2)
        getProfileApi()
        singleton().firstName = UserDefaults.standard.value(forKey: "_firstName_") as! String
        singleton().lastName = UserDefaults.standard.value(forKey: "_lastName_") as! String
        galaxyUserNameLbl.text = singleton().firstName + " " + singleton().lastName
        
        
        if let decodedData = UserDefaults.standard.data(forKey: "itemarr"),
            let savedItemArray = try? NSKeyedUnarchiver.unarchiveTopLevelObjectWithData(decodedData) as? [[String: Any]] {
            // Use the savedItemArray
            singleton().itemarr = savedItemArray
        }
//        if (singleton().itemarr.count) == 0{
//            self.CartCountlbl.isHidden = true
//        }else{
//            self.CartCountlbl.isHidden = false
//            self.CartCountlbl.text = "\(singleton().itemarr.count)"
//        }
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
    
//    func setupDocumentCollectionView() {
//            let layout = UICollectionViewFlowLayout()
//            layout.itemSize = CGSize(width: 100, height: 100) // Adjust size as needed
//            layout.minimumLineSpacing = 10
//            layout.minimumInteritemSpacing = 10
//
//        DocumentCollectionView = UICollectionView(frame: CGRect(x: 0, y: 60, width: self.view.bounds.width, height: self.view.bounds.height - 60), collectionViewLayout: layout)
//        DocumentCollectionView.backgroundColor = .white
//        DocumentCollectionView.delegate = self
//        DocumentCollectionView.dataSource = self
//        self.view.addSubview(DocumentCollectionView)
//        }
    
    @objc func dismissSidemenu(notification: Notification) {
        self.tabBarController?.selectedIndex = 0


    }
    
    
    @IBAction func backBttn(_ sender: UIButton) {
        self.navigationController?.popViewController(animated: true)
    }
    
    @IBAction func SideMenuBttnAction(_ sender: UIButton) {
        
        let sideMenu = self.storyboard!.instantiateViewController(withIdentifier: "SideMenuNavigationController") as! SideMenuNavigationController
        sideMenu.statusBarEndAlpha = 0
        present(sideMenu, animated: true, completion: nil)
        
    }

    @IBAction func NotificationdBttnAction(_ sender: UIButton) {
//        let notifications = self.storyboard?.instantiateViewController(withIdentifier: "NotificationsViewController") as! NotificationsViewController
//        notifications.hidesBottomBarWhenPushed = true
//        self.navigationController?.pushViewController(notifications, animated: true)
    }
    
    @IBAction func GoToCartAction(_ sender: UIButton) {
        
        if singleton().itemarr.count == 0{
            AlertController.alert(message: "Your Cart is Empty")
        }else{
//            let cart = self.storyboard?.instantiateViewController(withIdentifier: "CartViewController") as! CartViewController
//            cart.hidesBottomBarWhenPushed = true
//            self.navigationController?.pushViewController(cart, animated: true)
        }
    }
   
    @objc func ShareBttnActionVideo(sender:UIButton){
        
        var URlPdf = ""
        let indexTag = sender.tag
        if DocumentList[indexTag].file_type == "Video" || DocumentList[indexTag].file_type == "video"{
            URlPdf = DocumentList[indexTag].file
            
            guard let url = URL(string: URlPdf) else {
                       print("Invalid URL string.")
                       return
                   }
                   
                   // Create an activity view controller with the URL
                   let activityViewController = UIActivityViewController(activityItems: [url], applicationActivities: nil)
                   
                   // Present the activity view controller
                   self.present(activityViewController, animated: true, completion: nil)
            
        }else if DocumentList[indexTag].file_type == "Image" {
            URlPdf = "http://103.107.67.160:8002" + DocumentList[indexTag].file
            
            guard let url = URL(string: URlPdf) else {
                print("Invalid URL string.")
                return
            }
            
            // Fetch image data
            URLSession.shared.dataTask(with: url) { data, response, error in
                guard let data = data, error == nil else {
                    print("Failed to fetch image data: \(error?.localizedDescription ?? "No error description")")
                    return
                }
                
                // Convert data to UIImage
                if let image = UIImage(data: data) {
                    DispatchQueue.main.async {
                        // Create an activity view controller with the image
                        let activityViewController = UIActivityViewController(activityItems: [image], applicationActivities: nil)
                        
                        // Present the activity view controller
                        self.present(activityViewController, animated: true, completion: nil)
                    }
                } else {
                    print("Failed to create UIImage from data.")
                }
            }.resume()
            
        }else if DocumentList[indexTag].file_type == "Document" {
            
            URlPdf = "http://103.107.67.160:8002" + DocumentList[indexTag].file

            guard let url = URL(string: URlPdf) else {
                      print("Invalid URL string.")
                      return
                  }
                  
                  // Fetch PDF data
                  URLSession.shared.dataTask(with: url) { data, response, error in
                      guard let data = data, error == nil else {
                          print("Failed to fetch PDF data: \(error?.localizedDescription ?? "No error description")")
                          return
                      }
                      
                      // Create a temporary file URL for the PDF
                      let tempDirectory = FileManager.default.temporaryDirectory
                      let tempFileURL = tempDirectory.appendingPathComponent(url.lastPathComponent)
                      
                      do {
                          // Write the PDF data to the temporary file
                          try data.write(to: tempFileURL)
                          
                          DispatchQueue.main.async {
                              // Create an activity view controller with the PDF file URL
                              let activityViewController = UIActivityViewController(activityItems: [tempFileURL], applicationActivities: nil)
                              
                              // Present the activity view controller
                              self.present(activityViewController, animated: true, completion: nil)
                          }
                      } catch {
                          print("Failed to write PDF data to file: \(error.localizedDescription)")
                      }
                  }.resume()
            
        }

              
            }
    
}
extension VideosListViewController {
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
//extension VideosListViewController: UITableViewDelegate,UITableViewDataSource {
//
//    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int  {
//
//        return DocumentList.count
//
//     }
//
//    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
//
//        let cell = tableView.dequeueReusableCell(withIdentifier: "VideosListTableViewCell", for: indexPath) as! VideosListTableViewCell
//
//        cell.SubTitleLbl.text = DocumentList[indexPath.row].descriptions
//        cell.TitleLbl.text = DocumentList[indexPath.row].title
//        cell.TimeLbl.isHidden = true
//        cell.ShareBttn.tag = indexPath.row
//        cell.ShareBttn.addTarget(self, action: #selector(ShareBttnActionVideo), for: .touchUpInside)
//
//       // "Size: \(DocumentList[indexPath.row].size)"
//        cell.fileFormatLbl.text = ""//"Format: \(DocumentList[indexPath.row].format)"
//        if (DocumentList[indexPath.row].tags) != ""{
//
//            cell.sizeLbl.text = "#" + (DocumentList[indexPath.row].tags)
//        }else{
//            cell.sizeLbl.text = ""
//        }
//        cell.ThumnnailIcon.isHidden = true
//
//        if DocumentList[indexPath.row].file_type == "Video" || DocumentList[indexPath.row].file_type == "video" {
//            cell.PlayIcon.isHidden = false
//            cell.ThumnnailIcon.isHidden = false
//            cell.ThumnnailIcon.contentMode = .scaleAspectFill
//            cell.PlayIcon.image = UIImage(named: "playIcon")
//
////            let imageURLString = DEVELOPMENT_WEBSERVICES_BASEURL + DocumentList[indexPath.row].thumbnail
//            let imageURLString = DocumentList[indexPath.row].thumbnail
//
//            if DocumentList[indexPath.row].thumbnail.isEmpty {
//                        // Set the placeholder image if the image URL is empty
//                        cell.ThumnnailIcon.image = UIImage(named: "")
//                        cell.ThumnnailIcon.contentMode = .scaleAspectFit
//                    } else if let imageURL = URL(string: imageURLString) {
//                        cell.imageURL = imageURL
//                        URLSession.shared.dataTask(with: imageURL) { [weak self, weak cell] data, response, error in
//                            guard let self = self, let cell = cell else { return }
//                            if let error = error {
//                                print("Error loading image: \(error.localizedDescription)")
//                                DispatchQueue.main.async {
//                                    cell.ThumnnailIcon.image = UIImage(named: "")
//                                }
//                                return
//                            }
//                            if let data = data, let image = UIImage(data: data) {
//                                // Ensure this cell has not been reused for another item
//                                if cell.imageURL == imageURL {
//                                    DispatchQueue.main.async {
//                                        cell.ThumnnailIcon.image = image
//                                    }
//                                }
//                            } else {
//                                DispatchQueue.main.async {
//                                    cell.ThumnnailIcon.image = UIImage(named: "")
//                                }
//                            }
//                        }.resume()
//                    }
//        }else if DocumentList[indexPath.row].file_type == "Image"{
//            cell.PlayIcon.isHidden = true
//            cell.ThumnnailIcon.isHidden = false
//            cell.ThumnnailIcon.contentMode = .scaleToFill
//
//            let imageURLString = DEVELOPMENT_WEBSERVICES_BASEURL + DocumentList[indexPath.row].file
//
//
//            if DocumentList[indexPath.row].file.isEmpty {
//                        // Set the placeholder image if the image URL is empty
//                        cell.ThumnnailIcon.image = UIImage(named: "")
//                        cell.ThumnnailIcon.contentMode = .scaleAspectFit
//                    } else if let imageURL = URL(string: imageURLString) {
//                        cell.imageURL = imageURL
//                        URLSession.shared.dataTask(with: imageURL) { [weak self, weak cell] data, response, error in
//                            guard let self = self, let cell = cell else { return }
//                            if let error = error {
//                                print("Error loading image: \(error.localizedDescription)")
//                                DispatchQueue.main.async {
//                                    cell.ThumnnailIcon.image = UIImage(named: "")
//                                }
//                                return
//                            }
//                            if let data = data, let image = UIImage(data: data) {
//                                // Ensure this cell has not been reused for another item
//                                if cell.imageURL == imageURL {
//                                    DispatchQueue.main.async {
//                                        cell.ThumnnailIcon.image = image
//                                    }
//                                }
//                            } else {
//                                DispatchQueue.main.async {
//                                    cell.ThumnnailIcon.image = UIImage(named: "")
//                                }
//                            }
//                        }.resume()
//                    }
//        }
//
//
//
//        else{
//            cell.PlayIcon.image = UIImage(named: "PDFShare")
//            cell.ThumnnailIcon.isHidden = true
//            cell.PlayIcon.isHidden = false
//        }
//        return cell
//
//    }
//
//
//    func tableView(_ tableView: UITableView, willDisplay cell: UITableViewCell, forRowAt indexPath: IndexPath) {
//
//
//    }
//
//    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
//
//
//        if DocumentList[indexPath.row].file_type == "Video" || DocumentList[indexPath.row].file_type == "video"{
//            let videoURL = DocumentList[indexPath.row].file
//
//            if let youTubeAppURL = URL(string: "youtube://") {
//                if UIApplication.shared.canOpenURL(youTubeAppURL) {
//                    // YouTube app is installed, open the link in the app
//                    let youtubeURL = URL(string: videoURL)!
//                    UIApplication.shared.open(youtubeURL, options: [:], completionHandler: nil)
//                } else {
//                guard let url = URL(string: videoURL) else {
//                // Handle error if the URL is invalid
//                        return
//                }
//                let safariViewController = SFSafariViewController(url: url)
//                safariViewController.dismissButtonStyle = .close
//                present(safariViewController, animated: true, completion: nil)
//                }
//            }
//        }
//        else if DocumentList[indexPath.row].file_type == "Image"{
//
//            let fileURL = DEVELOPMENT_WEBSERVICES_BASEURL + DocumentList[indexPath.row].file
//
//            let notifications = self.storyboard?.instantiateViewController(withIdentifier: "SchemeDetailsNewViewController") as! SchemeDetailsNewViewController
//            notifications.hidesBottomBarWhenPushed = true
//            notifications.fileName = fileURL
//            notifications.SchemeDetails = DocumentList[indexPath.row]
//            self.navigationController?.pushViewController(notifications, animated: true)
//
//        }
//        else{
//
//            let fileURL = DEVELOPMENT_WEBSERVICES_BASEURL + DocumentList[indexPath.row].file
//
//            let notifications = self.storyboard?.instantiateViewController(withIdentifier: "DocumentsPreviewVC") as! DocumentsPreviewVC
//            notifications.hidesBottomBarWhenPushed = true
//            notifications.fileName = fileURL
//            notifications.SchemeDetails = DocumentList[indexPath.row]
//            self.navigationController?.pushViewController(notifications, animated: true)
//
////            let fileURL = DEVELOPMENT_WEBSERVICES_BASEURL + DocumentList[indexPath.row].file
////                         guard let url = URL(string: fileURL) else {
////                            // Handle error if the URL is invalid
////                            return
////                        }
////                        let safariViewController = SFSafariViewController(url: url)
////                        safariViewController.dismissButtonStyle = .close
////                        safariViewController.title = ""
////                        present(safariViewController, animated: true, completion: nil)
//                    }
//        }
//
//    func generateThumbnail(for videoURLString: String) -> UIImage? {
//        // Convert the string URL to a URL object
//        guard let videoURL = URL(string: videoURLString) else {
//            print("Invalid video URL")
//            return nil
//        }
//
//        let asset = AVAsset(url: videoURL)
//        let assetImgGenerate = AVAssetImageGenerator(asset: asset)
//        assetImgGenerate.appliesPreferredTrackTransform = true
//
//        let time = CMTime(seconds: 0.5, preferredTimescale: 600)
//
//        do {
//            let img = try assetImgGenerate.copyCGImage(at: time, actualTime: nil)
//            let thumbnail = UIImage(cgImage: img)
//            return thumbnail
//        } catch {
//            print(error.localizedDescription)
//            return nil
//        }
//    }
// }

extension VideosListViewController : UICollectionViewDelegate , UICollectionViewDataSource,UICollectionViewDelegateFlowLayout{
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        if collectionView == self.CategoryCollectionView {
            return CategorytitleArray.count
        } else {
            return DocumentList.count
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        if collectionView == self.CategoryCollectionView {
            let cell:CategoryCollectionViewCell =  collectionView.dequeueReusableCell(withReuseIdentifier: "CategoryCollectionViewCell", for: indexPath) as! CategoryCollectionViewCell
            
            cell.TitleLbl.text = CategorytitleArray[indexPath.item]
            if indexPath.item == SelectedIndex{
                cell.BottomViewColor.isHidden = false
                cell.TitleLbl.textColor = UIColor(named: "ThemeColor")
            }else{
                cell.BottomViewColor.isHidden = true
                cell.TitleLbl.textColor = UIColor.darkGray
            }
            return cell
        } else {
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "VideosListTableViewCell", for: indexPath) as! VideosListTableViewCell

            cell.SubTitleLbl.text = DocumentList[indexPath.row].descriptions
            cell.TitleLbl.text = DocumentList[indexPath.row].title
            cell.TimeLbl.isHidden = true
            cell.ShareBttn.tag = indexPath.row
            cell.ShareBttn.addTarget(self, action: #selector(ShareBttnActionVideo), for: .touchUpInside)
            cell.fileFormatLbl.text = "" // Empty string for file format

            if !DocumentList[indexPath.row].tags.isEmpty {
                cell.sizeLbl.text = "#" + DocumentList[indexPath.row].tags
            } else {
                cell.sizeLbl.text = ""
            }

            cell.ThumnnailIcon.isHidden = true // Initially hide the thumbnail

            if DocumentList[indexPath.row].file_type.lowercased() == "video" {
                // It's a video
                cell.PlayIcon.isHidden = false
                cell.ThumnnailIcon.isHidden = false
                cell.ThumnnailIcon.contentMode = .scaleAspectFill
                cell.PlayIcon.image = UIImage(named: "playIcon")
                
                let imageURLString = DocumentList[indexPath.row].thumbnail
                
                // Set a placeholder image before loading
                cell.ThumnnailIcon.image = UIImage(named: "placeholderImage")
                
                if imageURLString.isEmpty {
                    // Set the placeholder image if the thumbnail URL is empty
                    cell.ThumnnailIcon.image = UIImage(named: "placeholderImage")
                } else if let imageURL = URL(string: imageURLString) {
                    cell.imageURL = imageURL // Keep track of the image URL to avoid loading in the wrong cell
                    URLSession.shared.dataTask(with: imageURL) { [weak self, weak cell] data, response, error in
                        guard let self = self, let cell = cell else { return }
                        if let error = error {
                            print("Error loading image: \(error.localizedDescription)")
                            DispatchQueue.main.async {
                                cell.ThumnnailIcon.image = UIImage(named: "placeholderImage")
                            }
                            return
                        }
                        if let data = data, let image = UIImage(data: data) {
                            if cell.imageURL == imageURL { // Ensure the correct image loads
                                DispatchQueue.main.async {
                                    cell.ThumnnailIcon.image = image
                                }
                            }
                        } else {
                            DispatchQueue.main.async {
                                cell.ThumnnailIcon.image = UIImage(named: "placeholderImage")
                            }
                        }
                    }.resume()
                }
            } else if DocumentList[indexPath.row].file_type == "Image" {
                // It's an image file
                cell.PlayIcon.isHidden = true
                cell.ThumnnailIcon.isHidden = false
                cell.ThumnnailIcon.contentMode = .scaleAspectFill
                
                let imageURLString = "http://103.107.67.160:8002" + DocumentList[indexPath.row].file
                cell.ThumnnailIcon.image = UIImage(named: "placeholderImage") // Reset to placeholder image before loading
                
                if imageURLString.isEmpty {
                    cell.ThumnnailIcon.image = UIImage(named: "placeholderImage")
                } else if let imageURL = URL(string: imageURLString) {
                    cell.imageURL = imageURL // Track the image URL
                    URLSession.shared.dataTask(with: imageURL) { [weak self, weak cell] data, response, error in
                        guard let self = self, let cell = cell else { return }
                        if let error = error {
                            print("Error loading image: \(error.localizedDescription)")
                            DispatchQueue.main.async {
                                cell.ThumnnailIcon.image = UIImage(named: "placeholderImage")
                            }
                            return
                        }
                        if let data = data, let image = UIImage(data: data) {
                            if cell.imageURL == imageURL {
                                DispatchQueue.main.async {
                                    cell.ThumnnailIcon.image = image
                                }
                            }
                        } else {
                            DispatchQueue.main.async {
                                cell.ThumnnailIcon.image = UIImage(named: "placeholderImage")
                            }
                        }
                    }.resume()
                }
            } else {
                // Other file types (like PDF)
                cell.PlayIcon.image = UIImage(named: "PDFShare")
                cell.ThumnnailIcon.isHidden = true
                cell.PlayIcon.isHidden = false
            }

            return cell

        }
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        
        if collectionView == self.CategoryCollectionView {
            self.SearchTextField.text = ""
            self.searchTextData = ""
            self.Selectedtags = CategorytitleArray[indexPath.item]
            self.SelectedIndex = indexPath.item
            self.CategoryCollectionView.reloadData()
            self.document_id = IdtitleArray[indexPath.item]
            self.API_DOCUMENTS_LISTS()
        } else {
            if DocumentList[indexPath.row].file_type == "Video" || DocumentList[indexPath.row].file_type == "video"{
                let videoURL = DocumentList[indexPath.row].file

                if let youTubeAppURL = URL(string: "youtube://") {
                    if UIApplication.shared.canOpenURL(youTubeAppURL) {
                        // YouTube app is installed, open the link in the app
                        let youtubeURL = URL(string: videoURL)!
                        UIApplication.shared.open(youtubeURL, options: [:], completionHandler: nil)
                    } else {
                    guard let url = URL(string: videoURL) else {
                    // Handle error if the URL is invalid
                            return
                    }
                    let safariViewController = SFSafariViewController(url: url)
                    safariViewController.dismissButtonStyle = .close
                    present(safariViewController, animated: true, completion: nil)
                    }
                }
            }
            else if DocumentList[indexPath.row].file_type == "Image"{
                
                let fileURL = "http://103.107.67.160:8002" + DocumentList[indexPath.row].file

//                let notifications = self.storyboard?.instantiateViewController(withIdentifier: "SchemeDetailsNewViewController") as! SchemeDetailsNewViewController
//                notifications.hidesBottomBarWhenPushed = true
//                notifications.fileName = fileURL
//                notifications.SchemeDetails = DocumentList[indexPath.row]
//                self.navigationController?.pushViewController(notifications, animated: true)
               
            }
            else{
                
                let fileURL = "http://103.107.67.160:8002" + DocumentList[indexPath.row].file

//                let notifications = self.storyboard?.instantiateViewController(withIdentifier: "DocumentsPreviewVC") as! DocumentsPreviewVC
//                notifications.hidesBottomBarWhenPushed = true
//                notifications.fileName = fileURL
//                notifications.SchemeDetails = DocumentList[indexPath.row]
//                self.navigationController?.pushViewController(notifications, animated: true)
                
    //            let fileURL = DEVELOPMENT_WEBSERVICES_BASEURL + DocumentList[indexPath.row].file
    //                         guard let url = URL(string: fileURL) else {
    //                            // Handle error if the URL is invalid
    //                            return
    //                        }
    //                        let safariViewController = SFSafariViewController(url: url)
    //                        safariViewController.dismissButtonStyle = .close
    //                        safariViewController.title = ""
    //                        present(safariViewController, animated: true, completion: nil)
                        }
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize
    {
        if collectionView == self.CategoryCollectionView {
            let collectionHeight = collectionView.bounds.height
            let collectionWidth = collectionView.bounds.width

            return CGSize(width: collectionWidth/3, height: 45)
        } else {
            let collectionHeight = collectionView.bounds.height
            let collectionWidth = collectionView.bounds.width
            return CGSize(width: collectionWidth/2.15, height: collectionHeight/1.8) // Adjust as needed for document collection view
        }
        
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumLineSpacingForSectionAt section: Int) -> CGFloat
    {
        return collectionView == self.CategoryCollectionView ? 5 : 10
        
    }
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, insetForSectionAt section: Int) -> UIEdgeInsets
    {
        return UIEdgeInsets(top: 0, left: 5, bottom: 0, right: 5)
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumInteritemSpacingForSectionAt section: Int) -> CGFloat {
        
        return collectionView == self.CategoryCollectionView ? 5 : 10
    }
}
//MARK:- UITextFieldDelegate

extension VideosListViewController : UITextFieldDelegate {
    
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        // Update the search query
        if let text = textField.text as NSString? {
            searchTextData = text.replacingCharacters(in: range, with: string)
        }

        // Cancel the previous timer
        searchTimer?.invalidate()
         // Set a new timer to make the API call after a brief delay (e.g., 0.5 seconds)
        searchTimer = Timer.scheduledTimer(withTimeInterval: 1, repeats: false) { [weak self] _ in
 
         self?.API_DOCUMENTS_LISTS()
          
      }
        return true
    }
    
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        textField.resignFirstResponder()
        return true
    }
    
}
extension VideosListViewController{
    
    func API_DOCUMENTS_LISTS(){
        
        var requestDic = [String:Any]()
        
        requestDic = [
            "document_id": document_id,
            "search":searchTextData
        ]  as [String : Any]
        
        self.showLoader()
        Debug.log("Req is  ==\(requestDic)")
        
        ServiceHelper.request(requestDic, method: .post, apiName: API_DOCUMENT_ALL_DOCS, hudType: .simple) {(result, error, code) in
            
            self.hideLoader()
            
            if result == nil{  AlertController.alert(title: "", message: "Something went wrong.");return}
            
            let responseDict = result as! [String:Any]
            let responseCode = responseDict.validatedValue("status", expected: 0 as AnyObject) as! Int
            let responseMessagefromServer = responseDict.validatedValue("message", expected: "" as AnyObject) as! String
            if responseCode == 200
            {
                
                Debug.log("Response  ==\(responseDict)")
                
                let resultsTempDict = responseDict.validatedValue("data", expected: [[:]] as AnyObject) as! [[String : Any]]
  
                self.DocumentList.removeAll()
                self.DocumentList = TicketsListModel.getTicketsList(responseArray: resultsTempDict)

//                self.TableView.reloadData()
                self.DocumentCollectionView.reloadData()
                
            }
            else
            {
                AlertController.alert(message: responseMessagefromServer)
            }
        }
    }
     
    
    
    func API_DOCUMENTS_LISTSHeader(){
        
        let requestDic = [String:Any]()
 
        self.showLoader()
        Debug.log("Req is  ==\(requestDic)")
        
        ServiceHelper.request(requestDic, method: .get, apiName: API_DOCUMENTS_LIST, hudType: .simple) {(result, error, code) in
            
            self.hideLoader()
            
            if result == nil{  AlertController.alert(title: "", message: "Something went wrong.");return}
            
            let responseDict = result as! [String:Any]
            let responseCode = responseDict.validatedValue("status", expected: 0 as AnyObject) as! Int
            let responseMessagefromServer = responseDict.validatedValue("message", expected: "" as AnyObject) as! String
            if responseCode == 200
            {
                self.CategorytitleArray.removeAll()
                Debug.log("All tags   ==\(responseDict)")
 
 
                
                let resultsTempDict = responseDict.validatedValue("data", expected: [[:]] as AnyObject) as! [[String : Any]]
  
                self.HeaderLists.removeAll()
                self.HeaderLists = TicketsListModel.getTicketsList(responseArray: resultsTempDict)
               
                
                for i in self.HeaderLists{
                    
                    self.CategorytitleArray.append(i.name)
                    self.IdtitleArray.append(i.id)
 
                }
 
                self.CategorytitleArray.insert("Latest", at: 0)
                self.DocTypetitleArray.insert("", at: 0)
                self.IdtitleArray.insert("", at: 0)

                self.CategoryCollectionView.reloadData()
 
            }
            else
            {
                AlertController.alert(message: responseMessagefromServer)
            }
        }
    }
    
    
    func APIToGetUserProfile() {
        
        var params = [String: Any]()
        
        params["id"] = singleton().distributorId
        params["card_code"] =  singleton().cardCode
        
        Debug.log("Request Parametres == \(params)")
 
        ServiceHelper.request(params, method: .post, apiName: API_USER_PROFILE, hudType: .simple) { [self] (result, error, code) in
 
            let responseDict = result as! [String:Any]
            
            let responseCode = responseDict.validatedValue("status", expected: 0 as AnyObject) as! Int
            let responseMessagefromServer = responseDict.validatedValue("message", expected: "" as AnyObject) as! String
            let resultsTempDict = responseDict.validatedValue("data", expected: [[:]] as AnyObject) as! [[String : Any]]
            
            Debug.log("Response BP One  ==\(responseDict)")
            
            if responseCode == 200 {
                
                let ProfilePic = resultsTempDict[0].validatedValue("profileImage", expected: "" as AnyObject) as? String
                let imageURLString = DEVELOPMENT_WEBSERVICES_BASEURL + ProfilePic!
                

                if let imageURL = URL(string: imageURLString) {
                    // Fetch the image data from the URL
                    URLSession.shared.dataTask(with: imageURL) { [weak self] data, response, error in
                        if let error = error {
                            print("Error loading image: \(error.localizedDescription)")
                        } else if let data = data, let image = UIImage(data: data) {
                            // Update the UI on the main queue
                            DispatchQueue.main.async {
//                                self?.ProfileIcon.image = image
//                                
//                                self?.ProfileIcon.contentMode = .scaleAspectFill
//                                self?.ProfileIcon.clipsToBounds = true
                            }
                        }
                    }.resume()
                }
            }else if responseCode == 401 {
                
                
                MessageView.showMessage(message: "Session Expired, Please Login Again", time: 4.0, verticalAlignment: .bottom)

                let mainStoryBoard = UIStoryboard(name: "Main", bundle: nil)
                let redViewController = mainStoryBoard.instantiateViewController(withIdentifier: "navigationLogin") as! UINavigationController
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
}

 
extension VideosListViewController {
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
extension VideosListViewController {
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
extension VideosListViewController {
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
                 let profileImage = resultsTempDict[0].validatedValue("profileImage", expected: "" as AnyObject) as! String
                 
               
                 let imageUrl = DEVELOPMENT_WEBSERVICES_BASEURL + profileImage
                 self.ProfileIcon.loadImage(from: imageUrl, placeholder: UIImage(named: "placeholderIcon"))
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
