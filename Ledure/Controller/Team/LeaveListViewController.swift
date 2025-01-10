//
//  LeaveListViewController.swift
//  ledure
//
//  Created by Abhay on 11/11/24.
//

import UIKit

class LeaveListViewController: UIViewController {

    //MARK: --Variable/INSTANCE----
    var titleName: String = "admin"
    var salesEmployeeCode: String = ""
    var collectionList = ["All", "Pending", "Approved" ,"Rejected"]
    var leaveStatus = ["","Pending","Approved","Rejected"]
    var leaveList = [LeaveListModel]()
    var attendanceList = [AttendanceSubModelListing]()
    var expenseList = [ExpenseListModel]()
    var SelectedIndex = 0
    
    var leaveStartDate = ""
    var leaveEndDate = ""
    var leaveAddDate = ""
    var endDate = ""
    var startDate = ""
    var isfromAttendace: Bool = false
    var maxsize = "All"
    var tableDataIndex = 1
    
    //MARK: --outlets--
    @IBOutlet weak var titleNameNavigation: UILabel!
    @IBOutlet weak var lineview: UIView!
    @IBOutlet weak var expenseView: UIView!
    @IBOutlet weak var expenseFromDateBtn: UIButton!
    @IBOutlet weak var expenseToEndBtn: UIButton!
    @IBOutlet weak var attendanceCheckInchecOutView: UIView!
    @IBOutlet weak var allEndPendignView: UIView!
    @IBOutlet weak var collectionview: UICollectionView!
    @IBOutlet weak var tableview: UITableView!
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        titleNameNavigation.text = titleName
        cellRegister()
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        setUI()
        collectionview.allowsMultipleSelection = true
        collectionview.allowsSelection = true
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        endDate = formatter.string(from: Date())
        leaveEndDate = formatter.string(from: Date())
        expenseToEndBtn.setTitle(endDate, for: .normal)
        
        if let firstDayString = getFirstDayOfCurrentMonthString() {
            print("First day of the current month: \(firstDayString)")
            let firstConvertString = convertDateFormat(from: firstDayString)
            expenseFromDateBtn.setTitle(firstConvertString, for: .normal)
            startDate = firstDayString
            leaveStartDate = firstDayString
        } else {
            print("Error: Couldn't get the first day of the current month.")
        }
       
        let leaveEndconvertString = convertDateFormat(from: leaveEndDate)
        expenseToEndBtn.setTitle(leaveEndconvertString, for: .normal)
       
        
        if tableDataIndex == 1 {
            self.leaveListApi(datefilter: "", statusType: "", fromDate: leaveStartDate, endDate: leaveEndDate)
        } else if tableDataIndex == 2 {
            self.expenseListApi(typeofExpense: "", startDate: startDate, endDate: endDate, dateFilter: "", status: leaveStatus[SelectedIndex])
            
        } else if tableDataIndex == 3 {
            self.AttendanceListApi(fromDate: startDate, to_date: endDate)
        } else {
            print("please check flow not path found in leavelist scenrio")
        }
        
        
        NotificationCenter.default.addObserver(self, selector: #selector(self.listReload(notification:)), name: .expenseLeaveListAPIReload, object: nil)

    
   
        
        
    }
    
    @objc func listReload(notification: Notification) {
        if tableDataIndex == 1 {
            self.leaveListApi(datefilter: "", statusType: leaveStatus[SelectedIndex],fromDate: leaveStartDate, endDate: leaveEndDate)
        } else if tableDataIndex == 2 {
            self.expenseListApi(typeofExpense: "", startDate: startDate, endDate: endDate, dateFilter: "", status: leaveStatus[SelectedIndex])
        } else {
            print("not relaod list")
        }
        

    }
    func cellRegister() {
        collectionview.register(UINib(nibName: "LeaveListCollectionViewCell", bundle: nil), forCellWithReuseIdentifier: "LeaveListCollectionViewCell")
        tableview.register(UINib(nibName: "LeaveListTableViewCell", bundle: nil), forCellReuseIdentifier: "LeaveListTableViewCell")
        tableview.register(UINib(nibName: "ExpenseListTableViewCell", bundle: nil), forCellReuseIdentifier: "ExpenseListTableViewCell")
        tableview.register(UINib(nibName: "AttendanceTableViewCell", bundle: nil), forCellReuseIdentifier: "AttendanceTableViewCell")
    }
    func setUI() {
        if isfromAttendace == false  {
            attendanceCheckInchecOutView.isHidden = false
            allEndPendignView.isHidden = true
        } else {
            attendanceCheckInchecOutView.isHidden = true
            allEndPendignView.isHidden = false
        }
    }
    
    @IBAction func backButtonTapped(_ sender: Any) {
        NotificationCenter.default.post(name: .exployeeListReload, object: nil)
            self.navigationController?.popViewController(animated: true)
        
    }
    
    @IBAction func dateBtnActn(_ sender: UIButton) {
        
            if tableDataIndex == 1 {
                
                RPicker.selectDate(title: "Select Date", datePickerMode: .date, minDate: nil, maxDate: nil) { [self] (selcteDate) in
                    let formatter = DateFormatter()
                    formatter.dateFormat = "yyyy-MM-dd"
                    self.leaveStartDate = formatter.string(from: selcteDate)
                    let firstString = convertDateFormat(from: leaveStartDate)
                    expenseFromDateBtn.setTitle(firstString, for: .normal)
                    self.leaveListApi(datefilter: "", statusType: "", fromDate: leaveStartDate, endDate: leaveEndDate)
                }
                
            } else if tableDataIndex == 2 {
                RPicker.selectDate(title: "Select Date", datePickerMode: .date, minDate: nil, maxDate: nil) { [self] (selcteDate) in
                    let formatter = DateFormatter()
                    formatter.dateFormat = "yyyy-MM-dd"
                    self.startDate = formatter.string(from: selcteDate)
                    let firstString = convertDateFormat(from: startDate)
                    expenseFromDateBtn.setTitle(firstString, for: .normal)
                    self.expenseListApi(typeofExpense: "", startDate: startDate, endDate: endDate, dateFilter: "", status: leaveStatus[SelectedIndex])
                }
                
            } else if tableDataIndex == 3 {
                RPicker.selectDate(title: "Select Date", datePickerMode: .date, minDate: nil, maxDate: nil) { [self] (selcteDate) in
                    let formatter = DateFormatter()
                    formatter.dateFormat = "yyyy-MM-dd"
                    self.startDate = formatter.string(from: selcteDate)
                    let firstString = convertDateFormat(from: startDate)
                    expenseFromDateBtn.setTitle(firstString, for: .normal)
                    self.AttendanceListApi(fromDate: startDate, to_date: endDate)
                }
                
            } else {
                print("please check flow not path found in leavelist scenrio")
            }
    }
    @IBAction func endDateBtn(_ sender: UIButton) {
        
            if tableDataIndex == 1 {
                RPicker.selectDate(title: "Select Date", datePickerMode: .date, minDate: nil, maxDate: nil) { [self] (selcteDate) in
                    let formatter = DateFormatter()
                    formatter.dateFormat = "yyyy-MM-dd"
                    self.leaveEndDate = formatter.string(from: selcteDate)
                     let convertendString = convertDateFormat(from: leaveEndDate)
                    expenseToEndBtn.setTitle(convertendString, for: .normal)
                    self.leaveListApi(datefilter: "", statusType: "", fromDate: leaveStartDate, endDate: leaveEndDate)
                }
            } else if tableDataIndex == 2 {
                RPicker.selectDate(title: "Select Date", datePickerMode: .date, minDate: nil, maxDate: nil) { [self] (selcteDate) in
                    let formatter = DateFormatter()
                    formatter.dateFormat = "yyyy-MM-dd"
                    self.endDate = formatter.string(from: selcteDate)
                    let convertendString = convertDateFormat(from: endDate)
                   expenseToEndBtn.setTitle(convertendString, for: .normal)
                    self.expenseListApi(typeofExpense: "", startDate: startDate, endDate: endDate, dateFilter: "", status: leaveStatus[SelectedIndex])
                }
            } else if tableDataIndex == 3 {
                RPicker.selectDate(title: "Select Date", datePickerMode: .date, minDate: nil, maxDate: nil) { [self] (selcteDate) in
                    let formatter = DateFormatter()
                    formatter.dateFormat = "yyyy-MM-dd"
                    self.endDate = formatter.string(from: selcteDate)
                    let convertendString = convertDateFormat(from: endDate)
                   expenseToEndBtn.setTitle(convertendString, for: .normal)
                    self.AttendanceListApi(fromDate: startDate, to_date: endDate)
                }
            } else {
                print("please check flow not path found in leavelist scenrio")
            }
    }
   
    @objc func editleaveEdit(_ sender: UIButton) {
        let vc = LeaveApprovedCancelVC.instantiate(fromAppStoryboard: .ExpenseModule)
        if tableDataIndex == 1 {
            vc.tableDataIndex = 1
            vc.leaveId = leaveList[sender.tag].id
            vc.leaveData = leaveList[sender.tag].approvalStatus
            vc.leavesalesPersonId = leaveList[sender.tag].SalesEmployeeCode
        } else if tableDataIndex == 2 {
            vc.tableDataIndex = 2
            vc.expenseId = String(expenseList[sender.tag].id)
            vc.expenseData = expenseList[sender.tag].approval_status
            vc.expensesalesPersonId = expenseList[sender.tag].salesemployeecode
        }
        vc.delegate = self
        vc.nav = navigationController
        vc.modalPresentationStyle = .overFullScreen
        vc.modalTransitionStyle = .coverVertical
        self.navigationController?.present(vc, animated: false)
    }
    
    
    
    
    
 //MARK: ---for attendace image location show --
    @objc func checkInlocationActn(_ sender: UIButton) {
        if attendanceList[sender.tag].checkInAddress == "" {
            AlertController.alert(title: "Ledure", message: "Sorry! No check In location found")
        } else {
            print("okay AttendanceLocationImageShowViewController open")
            let vc = AttendanceLocationImageShowViewController.instantiate(fromAppStoryboard: .ExpenseModule)
            vc.locationData = attendanceList[sender.tag].checkInAddress
            vc.nav = navigationController
            vc.modalPresentationStyle = .overFullScreen
            vc.modalTransitionStyle = .coverVertical
            self.navigationController?.present(vc, animated: false)
        }
        
    }
    @objc func checkOutlocationActn(_ sender: UIButton) {
        if attendanceList[sender.tag].checkOutAddress == "" {
            AlertController.alert(title: "Ledure", message: "Sorry! No check out location found")
        } else {
            print("okay AttendanceLocationImageShowViewController open")
            let vc = AttendanceLocationImageShowViewController.instantiate(fromAppStoryboard: .ExpenseModule)
            vc.locationData = attendanceList[sender.tag].checkOutAddress
            vc.nav = navigationController
            vc.modalPresentationStyle = .overFullScreen
            vc.modalTransitionStyle = .coverVertical
            self.navigationController?.present(vc, animated: false)
        }
        
    }
    @objc func checkInImageActn(_ sender: UIButton) {
        if attendanceList[sender.tag].checkInImage == "" {
            AlertController.alert(title: "Ledure", message: "Sorry! No check in image available")
        } else {
            let vc = AttendanceImageListViewController.instantiate(fromAppStoryboard: .ExpenseModule)
            vc.imageData = attendanceList[sender.tag].checkInImage
            print("the attendace image is\(attendanceList[sender.tag].checkInImage)")
            vc.nav = navigationController
            vc.modalPresentationStyle = .overFullScreen
            vc.modalTransitionStyle = .coverVertical
            self.navigationController?.present(vc, animated: false)
        }
    }
    @objc func checkOutImageActn(_ sender: UIButton) {
        if attendanceList[sender.tag].checkOutImage == "" {
            AlertController.alert(title: "Ledure", message: "Sorry! No image available")
        } else {
            print("okay AttendanceLocationImageShowViewController open")
            let vc = AttendanceImageListViewController.instantiate(fromAppStoryboard: .ExpenseModule)
            vc.imageData = attendanceList[sender.tag].checkOutImage
            
            vc.nav = navigationController
            vc.modalPresentationStyle = .overFullScreen
            vc.modalTransitionStyle = .coverVertical
            self.navigationController?.present(vc, animated: false)
        }
    }

}
extension LeaveListViewController: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if tableDataIndex == 1 {

            if leaveList.count == 0 {
                tableView.setEmptyView(image: "No_Data")
            }else{
                tableView.restore()
                return leaveList.count
            }
            
        } else if tableDataIndex == 2 {
            
            if expenseList.count == 0 {
                tableView.setEmptyView(image: "No_Data")
            }else{
                tableView.restore()
                return expenseList.count
            }
            
            
        } else if tableDataIndex == 3 {
            
            if attendanceList.count == 0 {
                tableView.setEmptyView(image: "No_Data")
            }else{
                tableView.restore()
                return attendanceList.count
            }
            
        }
            return 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        if tableDataIndex == 1 {
            
            let cell = tableView.dequeueReusableCell(withIdentifier: "LeaveListTableViewCell", for: indexPath) as! LeaveListTableViewCell
            cell.editBtn.isHidden = true
            cell.dateBtn.setTitle(DateFormater.getDateINStringwithDateOnlyYYYYMMDD(dateInString: leaveList[indexPath.row].leaveDate), for: .normal)
            cell.leaveTypeLbl.text = leaveList[indexPath.row].type
            if leaveList[indexPath.item].SalesEmployeeCode !=  singleton().SalesEmployeeCode {
                cell.pedningBtn.tag = indexPath.item
                cell.pedningBtn.addTarget(self, action: #selector(editleaveEdit), for: .touchUpInside)
            }
            
        
           
            
            if leaveList[indexPath.row].approvalStatus == leaveStatus[1] {
                cell.pedningBtn.setTitle("Pending", for: .normal)
                cell.leaveStatusLbl.isHidden = false
                cell.pedningBtn.setTitleColor(AppColor.skyblueColor, for: .normal)
                //MARK: --show attributed reason type--
                let firstPartStr =  "Reason : "
                let secPartStr = leaveList[indexPath.row].Reason
                
                let firstPartAttrString = NSMutableAttributedString(attributedString: firstPartStr.strikeThrough(lineColor: AppColor.app_BlackPrimary!, lineThick: 0, textColor: AppColor.app_BlackPrimary!.withAlphaComponent(1), font: UIFont.boldSystemFont(ofSize: 18)))
                let ratioStrAttrString = NSMutableAttributedString(string:secPartStr, attributes:
                                                                    [NSAttributedString.Key.foregroundColor: AppColor.app_BlackPrimary!,
                                                                     NSAttributedString.Key.font: UIFont.systemFont(ofSize: 18)])
                firstPartAttrString.append(ratioStrAttrString)
                cell.leaveStatusLbl.attributedText = firstPartAttrString
                
            } else if leaveList[indexPath.row].approvalStatus == leaveStatus[2] {
                cell.pedningBtn.setTitle("Approved", for: .normal)
                cell.pedningBtn.setTitleColor(AppColor.greenThemeColor, for: .normal)
                cell.leaveStatusLbl.isHidden = true
                
            } else if leaveList[indexPath.row].approvalStatus == leaveStatus[3] {
                cell.pedningBtn.setTitle("Rejected", for: .normal)
                cell.pedningBtn.setTitleColor(.red, for: .normal)
                cell.leaveStatusLbl.isHidden = true
                
            } else {
                cell.pedningBtn.setTitle("Pending", for: .normal)
                cell.leaveStatusLbl.isHidden = false
                cell.pedningBtn.setTitleColor(AppColor.skyblueColor, for: .normal)
                //MARK: --show attributed reason type--
                let firstPartStr =  "Reason : "
                let secPartStr = leaveList[indexPath.row].Reason
                
                let firstPartAttrString = NSMutableAttributedString(attributedString: firstPartStr.strikeThrough(lineColor: AppColor.app_BlackPrimary!, lineThick: 0, textColor: AppColor.app_BlackPrimary!.withAlphaComponent(1), font: UIFont.boldSystemFont(ofSize: 18)))
                let ratioStrAttrString = NSMutableAttributedString(string:secPartStr, attributes:
                                                                    [NSAttributedString.Key.foregroundColor: AppColor.app_BlackPrimary!,
                                                                     NSAttributedString.Key.font: UIFont.systemFont(ofSize: 18)])
                firstPartAttrString.append(ratioStrAttrString)
                cell.leaveStatusLbl.attributedText = firstPartAttrString
                
            }
            return cell
        } else if tableDataIndex == 2 {
            
            let cell = tableView.dequeueReusableCell(withIdentifier: "ExpenseListTableViewCell", for: indexPath) as! ExpenseListTableViewCell
            cell.dateBtn.setTitle(DateFormater.getDateINStringwithDateOnlyYYYYMMDD(dateInString: expenseList[indexPath.row].from_date), for: .normal)
            cell.expenseTypeLbl.text = expenseList[indexPath.row].expense_name + ": " + expenseList[indexPath.row].expense_amount
            cell.expenseStatus.setTitle(expenseList[indexPath.row].approval_status, for: .normal)
            if expenseList[indexPath.item].salesemployeecode !=  singleton().SalesEmployeeCode {
                cell.expenseStatus.tag = indexPath.item
                cell.expenseStatus.addTarget(self, action: #selector(editleaveEdit), for: .touchUpInside)
            }
            if expenseList[indexPath.row].approval_status == leaveStatus[1] {
                cell.expenseStatus.setTitle("Pending", for: .normal)
                cell.expenseStatus.setTitleColor(AppColor.skyblueColor, for: .normal)
                
                
            } else if expenseList[indexPath.row].approval_status == leaveStatus[2] {
                cell.expenseStatus.setTitle("Approved", for: .normal)
                cell.expenseStatus.setTitleColor(AppColor.greenThemeColor, for: .normal)
                
                
            } else if expenseList[indexPath.row].approval_status == leaveStatus[3] {
                cell.expenseStatus.setTitle("Rejected", for: .normal)
                cell.expenseStatus.setTitleColor(.red, for: .normal)
                
                
            } else {
                cell.expenseStatus.setTitle("Pending", for: .normal)
                cell.expenseStatus.setTitleColor(AppColor.skyblueColor, for: .normal)
            }
            return cell
            
        } else if tableDataIndex == 3 {
            let cell = tableView.dequeueReusableCell(withIdentifier: "AttendanceTableViewCell", for: indexPath) as! AttendanceTableViewCell
            cell.dataLbl.text = DateFormater.getDateINStringwithDateOnlyYYYYMMDD(dateInString: attendanceList[indexPath.row].createDate)
            cell.timecheckIN.text = attendanceList[indexPath.row].createTime
            cell.CheckOutTimeLbl.text = DateFormater.getDateINStringwithDateOnlyYYYYMMDD(dateInString: attendanceList[indexPath.row].updateTime)
            print(Double(attendanceList[indexPath.row].totalHour))
            let timestamp = Double(attendanceList[indexPath.row].totalHour) ?? 0.0
            print("the timestamp is \(timestamp)")
            
            let convertedTimes = convertDoubleSecondsToHoursMinutesSeconds(seconds: timestamp)
                cell.totlHrsLbl.text = "\(convertedTimes.hours): \(convertedTimes.minutes):\(convertedTimes.seconds)"
            
            cell.checkInLocationBtn.tag = indexPath.row
            cell.checkInImgBtn.tag = indexPath.row
            cell.checkOutImgBtn.tag = indexPath.row
            cell.checkOutLocationBtn.tag = indexPath.row
            cell.checkInLocationBtn.addTarget(self, action: #selector(checkInlocationActn), for: .touchUpInside)
            cell.checkOutLocationBtn.addTarget(self, action: #selector(checkOutlocationActn), for: .touchUpInside)
            cell.checkInImgBtn.addTarget(self, action: #selector(checkInImageActn), for: .touchUpInside)
            cell.checkOutImgBtn.addTarget(self, action: #selector(checkOutImageActn), for: .touchUpInside)
            
            return cell
        }
        return UITableViewCell()
            
    }
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        if tableDataIndex == 3 {
            let fromDate = attendanceList[indexPath.row].createDate
            print(fromDate)
            self.AttendancCheckListAlltApi(fromDate: fromDate)
        }
    }
   
}
extension LeaveListViewController: UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return collectionList.count
    }
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "LeaveListCollectionViewCell", for: indexPath) as! LeaveListCollectionViewCell
        cell.leaveLbl.text = collectionList[indexPath.row]
        if indexPath.row == SelectedIndex {
            cell.leaveView.backgroundColor = AppColor.app_Green
        } else {
            cell.leaveView.backgroundColor = AppColor.app_GrayText
        }
        return cell
    }
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        SelectedIndex = indexPath.row
         if tableDataIndex == 1 {
             self.leaveListApi(datefilter: "", statusType: leaveStatus[SelectedIndex],fromDate: leaveStartDate, endDate: leaveEndDate)
        } else if tableDataIndex == 2 {
            self.expenseListApi(typeofExpense: "", startDate: startDate, endDate: endDate, dateFilter: "", status: leaveStatus[SelectedIndex])
        } else if tableDataIndex == 3 {
            print("No selection found")
        }
        collectionview.reloadData()
    }
func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
    return CGSize(width: collectionview.frame.width/4, height: collectionview.frame.height)
//    if collectionView == expenseCollectionview || collectionView == leaveCollectionVw {
//
//    }
//    else if collectionView == expenseCollectionVw {
//        return CGSize(width: expenseCollectionVw.frame.width/4.5, height: expenseCollectionVw.frame.height)
//    }
//    return CGSize(width: 0, height: 0)
}
}
extension LeaveListViewController {
        func leaveListApi(datefilter: String, statusType: String,fromDate: String, endDate : String) {
            //singleton().distributorId
            let requestDic = ["SalesEmployeeCode": salesEmployeeCode,
                              "Status": statusType,
                              "Datefilter": datefilter,
                              "FromDate": fromDate,
                              "ToDate": endDate
            ]  as [String : Any]
            
            self.showLoader()
            print(requestDic)
            Debug.log("Req is  ==\(requestDic)")
            
            ServiceHelper.request(requestDic, method: .post, apiName: API_LEAVE_ALL, hudType: .simple) {(result, error, code) in
                
                self.hideLoader()
                
                if result == nil{  AlertController.alert(title: "", message: "Something went wrong.");return}
                
                let responseDict = result as! [String:Any]
                let responseCode = responseDict.validatedValue("status", expected: 0 as AnyObject) as! Int
                let responseMessagefromServer = responseDict.validatedValue("message", expected: "" as AnyObject) as! String
                if responseCode == 200
                {
                    
                    let resultsTempDict = responseDict.validatedValue("data", expected: [[:]] as AnyObject) as! [[String : Any]]
                    self.leaveList.removeAll()
                    
                    self.leaveList = LeaveListModel.LeaveList(responseArray: resultsTempDict)
                    self.tableview.reloadData()
                    
                    Debug.log("Response  ==\(responseDict)")
                }
                else
                {
                    AlertController.alert(message: responseMessagefromServer)
                }
            }
        }
        func AttendanceListApi(fromDate: String, to_date: String){
            //singleton().distributorId
            let formatter = DateFormatter()
            formatter.dateFormat = "yyyy-MM-dd"
            let currentDate = formatter.string(from: Date())
            
            let requestDic = ["SalesEmployeeCode": salesEmployeeCode,
                              "From_Date": fromDate,
                              "To_Date": to_date]  as [String : Any]
            
            self.showLoader()
            print(requestDic)
            Debug.log("Req is  ==\(requestDic)")
            
            ServiceHelper.request(requestDic, method: .post, apiName: API_attendance_all, hudType: .simple) {(result, error, code) in
                
                self.hideLoader()
                
                if result == nil{  AlertController.alert(title: "", message: "Something went wrong.");return}
                
                let responseDict = result as! [String:Any]
                let responseCode = responseDict.validatedValue("status", expected: 0 as AnyObject) as! Int
                let responseMessagefromServer = responseDict.validatedValue("message", expected: "" as AnyObject) as! String
                if responseCode == 200
                {
                    
                    let resultsTempDict = responseDict.validatedValue("data", expected: [[:]] as AnyObject) as! [[String : Any]]
                    self.attendanceList.removeAll()
                    
                    self.attendanceList = AttendanceSubModelListing.AttendanceList(responseArray: resultsTempDict)
                    self.tableview.reloadData()
                    
                    Debug.log("Response  ==\(responseDict)")
                }
                else
                {
                    AlertController.alert(message: responseMessagefromServer)
                }
            }
        }
        func AttendancCheckListAlltApi(fromDate: String){
            //singleton().distributorId
            let formatter = DateFormatter()
            formatter.dateFormat = "yyyy-MM-dd"
            let currentDate = formatter.string(from: Date())
            
            let requestDic = ["SalesEmployeeCode": salesEmployeeCode,
                              "Date": fromDate
            ]  as [String : Any]
            
            self.showLoader()
            print(requestDic)
            Debug.log("Req is  ==\(requestDic)")
            
            ServiceHelper.request(requestDic, method: .post, apiName: API_attendacne_allfilter, hudType: .simple) {(result, error, code) in
                
                self.hideLoader()
                
                if result == nil{  AlertController.alert(title: "", message: "Something went wrong.");return}
                
                let responseDict = result as! [String:Any]
                let responseCode = responseDict.validatedValue("status", expected: 0 as AnyObject) as! Int
                let responseMessagefromServer = responseDict.validatedValue("message", expected: "" as AnyObject) as! String
                if responseCode == 200
                {
                    
                    let resultsTempDict = responseDict.validatedValue("data", expected: [[:]] as AnyObject) as! [[String : Any]]
                    self.attendanceList.removeAll()
                    
                    self.attendanceList = AttendanceSubModelListing.AttendanceList(responseArray: resultsTempDict)
                    self.tableview.reloadData()
                    
                    Debug.log("Response  ==\(responseDict)")
                }
                else
                {
                    AlertController.alert(message: responseMessagefromServer)
                }
            }
        }
//    expenseListApi(typeofExpense: "\(expenseTypeCategory[SelectedIndex].name)", startDate: expenseStartDate, endDate: expenseEndDate, dateFilter: "",status: leaveStatus[expenseSelectedIndex])
    func expenseListApi(typeofExpense: String, startDate: String, endDate: String, dateFilter: String,status: String) {
        let requestDic = ["SalesEmployeeCode": salesEmployeeCode,
                          "PageNo": 1,
                          "MaxSize": "All",
                          "TypeOfExpense": typeofExpense,
                          "FromDate": startDate,
                          "ToDate": endDate,
                          "Datefilter": dateFilter,
                          "status": status

        ]  as [String : Any]
            self.showLoader()
            print(requestDic)
            Debug.log("Req is  ==\(requestDic)")
            ServiceHelper.request(requestDic, method: .post, apiName: API_expense_all, hudType: .simple) {(result, error, code) in
                
                self.hideLoader()
                
                if result == nil{  AlertController.alert(title: "", message: "Something went wrong.");return}
                
                let responseDict = result as! [String:Any]
                let responseCode = responseDict.validatedValue("status", expected: 0 as AnyObject) as! Int
                let responseMessagefromServer = responseDict.validatedValue("message", expected: "" as AnyObject) as! String
                if responseCode == 200
                {
                    
                    let resultsTempDict = responseDict.validatedValue("data", expected: [[:]] as AnyObject) as! [[String : Any]]
                    self.expenseList.removeAll()
                    
                    self.expenseList = ExpenseListModel.expenseList(responseArray: resultsTempDict)
                    self.tableview.reloadData()
                    
                    Debug.log("Response  ==\(responseDict)")
                }
                else
                {
                    AlertController.alert(message: responseMessagefromServer)
                }
            }
        }
    }

extension LeaveListViewController: RefreshApiDelegate {
    func refreshApi() {
        if tableDataIndex == 1 {
            self.leaveListApi(datefilter: "", statusType: "", fromDate: leaveStartDate, endDate: leaveEndDate)
        } else if tableDataIndex == 2 {
            self.expenseListApi(typeofExpense: "", startDate: startDate, endDate: endDate, dateFilter: "", status: leaveStatus[SelectedIndex])
        } else {
            print("no table data index found")
        }
    }
}
