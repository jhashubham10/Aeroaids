//
//  TeamStatusLocationViewController.swift
//  ledure
//
//  Created by Abhay on 07/11/24.
//

import UIKit

class TeamStatusLocationViewController: UIViewController {

    var titleName: String = ""
    var salesEmployeeCode: String = ""
    var trackStatusList = [TrackListModel]()
    var totalDistance : String = "0.0"
    var SelectedDateFilter = ""
    var coordinates: [[String: Double]] = []
    @IBOutlet weak var titleNameNavigation: UILabel!
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var dateBtn: UIButton!
    @IBOutlet weak var kmBtn: UIButton!
    @IBOutlet weak var locationBtn: UIButton!
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        setUI()
        titleNameNavigation.text = titleName
        
        kmBtn.setTitle("0.0 KM", for: .normal)
      //  titleNameNavigation.text = navigationName
        tableView.register(UINib(nibName: "TaskTrackingTableViewCell", bundle: nil), forCellReuseIdentifier: "TaskTrackingTableViewCell")
     tableView.register(UINib(nibName: "TaskTrackingHeaderView", bundle: nil), forHeaderFooterViewReuseIdentifier: "TaskTrackingHeaderView")
        dateBtn.setCorner(borderWidth: 1, borderColor: AppColor.app_LightGray?.cgColor, cornerRadius: dateBtn.frame.height/6)
        kmBtn.setCorner(borderWidth: 1, borderColor: AppColor.app_LightGray?.cgColor, cornerRadius: kmBtn.frame.height/6)
        locationBtn.setCorner(borderWidth: 1, borderColor: AppColor.app_LightGray?.cgColor, cornerRadius: locationBtn.frame.height/6)
    }
    func setUI() {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        SelectedDateFilter = formatter.string(from: Date())
        dateBtn.setTitle(SelectedDateFilter, for: .normal)
        galaxyTracking(dateFilter: SelectedDateFilter,salesEmployeeCode: salesEmployeeCode)
    }
    @IBAction func backButtonTapped(_ sender: Any) {
        NotificationCenter.default.post(name: .exployeeListReload, object: nil)
            self.navigationController?.popViewController(animated: true)
//        self.navigationController?.popViewController(animated: true)
    }
    
    @IBAction func dateBtnActn(_ sender: UIButton) {
        RPicker.selectDate(title: "Select Date", datePickerMode: .date, minDate: nil, maxDate: Date()) { [self] (selcteDate) in
            let formatter = DateFormatter()
            formatter.dateFormat = "yyyy-MM-dd"
            self.SelectedDateFilter = formatter.string(from: selcteDate)
            dateBtn.setTitle(SelectedDateFilter, for: .normal)
            self.galaxyTracking(dateFilter: SelectedDateFilter,salesEmployeeCode: salesEmployeeCode)
        }
    }
   
    @IBAction func locationBtnActn(_ sender: UIButton) {
        //AlertController.alert(title: "Ledure", message: "Work in progress")
        if !coordinates.isEmpty {
            let vc = GoogleDirectionViewController.instantiate(fromAppStoryboard: .ExpenseModule)
            vc.coordinates = coordinates
            vc.nav = navigationController
            vc.modalPresentationStyle = .overFullScreen
            vc.modalTransitionStyle = .coverVertical
            self.navigationController?.present(vc, animated: false)
        } else {
            AlertHelper.showAlert(message: "Sorry, we could not find Any Location")
        }
    }

}
extension TeamStatusLocationViewController: UITableViewDelegate, UITableViewDataSource {
    func numberOfSections(in tableView: UITableView) -> Int {
        return 1
    }
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if trackStatusList.count == 0 {
            tableView.setEmptyView(image: "No_Data")
        }else{
            tableView.restore()
            return trackStatusList.count
        }
        return 0
    }
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "TaskTrackingTableViewCell", for: indexPath) as! TaskTrackingTableViewCell
        cell.timeLabel.text = DateFormater.getDateINStringwithDateOnlyYYYYMMDD(dateInString: trackStatusList[indexPath.row].Create_Date)
        cell.taskLabel.text = trackStatusList[indexPath.row].Address
        return cell
    }
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        
        
    }
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        guard let headerView = tableView.dequeueReusableHeaderFooterView(withIdentifier: "TaskTrackingHeaderView") as? TaskTrackingHeaderView else {
            return nil
        }
        
        return headerView
    }
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        return 29
    }
}
extension TeamStatusLocationViewController {
    func galaxyTracking(dateFilter: String,salesEmployeeCode:String) {
        var requestDic = [String:Any]()
       
//        guard let saleemployeecode = salesEmployeeCode as? String else {
//            AlertController.alert(title: "Ledure", message: "We could not get salesEmployeeID")
//            return
//        }
        requestDic = ["SalesEmployeeCode": salesEmployeeCode,
                      "DateFilter":dateFilter
                      
        ]  as [String : Any]
        ServiceHelper.request(requestDic, method: .post, apiName: API_galaxy_tracking, hudType: .simple) {(result, error, code) in
            
            self.hideLoader()
            
            if result == nil{  AlertController.alert(title: "", message: "Something went wrong.");return}
            
            let responseDict = result as! [String:Any]
            let responseCode = responseDict.validatedValue("status", expected: "" as AnyObject) as! String
            let responseMessagefromServer = responseDict.validatedValue("message", expected: "" as AnyObject) as! String
            let formatterdate = responseDict.validatedValue("total_distance", expected: 0.0 as AnyObject) as! Double
            self.totalDistance = String(format: "%.2f", formatterdate)
            print("the toal Distance is \(self.totalDistance)")
            self.kmBtn.setTitle("\(self.totalDistance) KM", for: .normal)
            Debug.log("Response  ==\(responseDict)")
            if responseCode == String(200)
            {
                let resultsTempDict = responseDict.validatedValue("data", expected: [[:]] as AnyObject) as! [[String : Any]]
                self.trackStatusList.removeAll()
                self.trackStatusList = TrackListModel.teamList(responseArray: resultsTempDict)
                self.coordinates = self.createCoordinateDictionary(from: self.trackStatusList)
                self.tableView.reloadData()
                Debug.log("Response  ==\(responseDict)")
            }
            else
            {
                AlertController.alert(message: responseMessagefromServer)
            }
        }
    }
    
    
    func createCoordinateDictionary(from locations: [TrackListModel]) -> [[String: Double]] {
        var coordinates: [[String: Double]] = []
        
        for location in locations {
            if let latitude = Double(location.Latitude),
               let longitude = Double(location.Longitude) {
                // Append a dictionary with latitude and longitude
                coordinates.append([
                    "latitude": latitude,
                    "longitude": longitude
                ])
            }
        }
        return coordinates
    }
}

