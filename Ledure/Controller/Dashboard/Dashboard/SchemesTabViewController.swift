//
//  SchemesTabViewController.swift
//  ledure
//
//  Created by Abhay on 28/10/24.
//

import UIKit
import CoreLocation
import DropDown
import IQKeyboardManagerSwift
class SchemesTabViewController: UIViewController, UIImagePickerControllerDelegate, UINavigationControllerDelegate,CLLocationManagerDelegate {
    
    var galaxyUserName = ""
    var attendanceList = [AttendanceSubModelListing]()
    var attendacneStartDate = ""
    var attendacneEndDate = ""
    var attendaceHitApi: Bool = true
    
    var leaveList = [LeaveListModel]()
    var leaveStatus = ["","Pending","Approved","Rejected"]
    var leaveTypeItem = "Sick Leave"
    var leaveReasonText = ""
    var leaveId = ""
    var leaveEditId = 1
    var leaveStartDate = ""
    var leaveEndDate = ""
    var leaveAddDate = ""
    var collectionList = ["All", "Pending", "Approved" ,"Rejected"]
    var leaveSelectedIndex = 0
    var expenseSelectedIndex = 0
    var expenseList = [ExpenseListModel]()
    var expenseOneList = [ExpenseListModel]()
    var expenseTypeCategory = [ExpenseTypeCategory]()
    var expenseStartDate = ""
    var expenseEndDate = ""
    
    private let dropDown = DropDown()
    
    var SelectedIndex = 0
    var latitute: Double = 0.0
    var longitude: Double = 0.0
    var CurrentAddress = ""
    let locationManager = CLLocationManager()
    var timer: Timer?
    var elapsedSeconds = 0
    
    @IBOutlet weak var galaxyUserNameLbl: UILabel!
    @IBOutlet weak var ProfileIcon: UIImageView!
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var attendanceVw: UIView!
    @IBOutlet weak var leaveVw: UIView!
    @IBOutlet weak var expenseVw: UIView!
    @IBOutlet weak var attendcheckInBtn: UIButton!
    @IBOutlet weak var attendcheckOutBtn: UIButton!
    @IBOutlet weak var attendanceDateVw: UIView!
    @IBOutlet weak var attendanceDateHeight: NSLayoutConstraint!
    @IBOutlet weak var durationLbl: UILabel!
    @IBOutlet weak var backBtn: UIButton!
    @IBOutlet weak var backConstraint: NSLayoutConstraint!
    
    @IBOutlet weak var leavestartDateBtn: UIButton!
    @IBOutlet weak var leaveEndDateBtn: UIButton!
    @IBOutlet weak var leaveMainAddBtn: UIButton!
    @IBOutlet weak var leaveAddBtn: UIButton!
    @IBOutlet weak var leaveAddBtnClickView: UIView!
    @IBOutlet weak var typeBtn: UIButton!
    @IBOutlet weak var reasonTextView: UITextView!
    @IBOutlet weak var leaveRequestsaveBtn: UIButton!
    @IBOutlet weak var leaveRequestcancelBtn:  UIButton!
    @IBOutlet weak var leaveViewHeight: NSLayoutConstraint!
    @IBOutlet weak var leaveCollectionVw: UICollectionView!
    
    @IBOutlet weak var expensecheckInBtn: UIButton!
    @IBOutlet weak var expensecheckOutBtn: UIButton!
    @IBOutlet weak var expenseCollectionVw: UICollectionView!
    @IBOutlet weak var expenseCollectionview: UICollectionView!
    @IBOutlet weak var segmentControl: UISegmentedControl!
    @IBOutlet weak var checkoutInOutBtn: UIButton!
    @IBOutlet weak var addBtn: UIButton!
    @IBOutlet weak var cartCountlbl: UILabel!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        tableView.register(UINib(nibName: "AttendanceTableViewCell", bundle: nil), forCellReuseIdentifier: "AttendanceTableViewCell")
        tableView.register(UINib(nibName: "ExpenseListTableViewCell", bundle: nil), forCellReuseIdentifier: "ExpenseListTableViewCell")
        tableView.register(UINib(nibName: "LeaveListTableViewCell", bundle: nil), forCellReuseIdentifier: "LeaveListTableViewCell")
        expenseCollectionview.register(UINib(nibName: "LeaveListCollectionViewCell", bundle: nil), forCellWithReuseIdentifier: "LeaveListCollectionViewCell")
        leaveCollectionVw.register(UINib(nibName: "LeaveListCollectionViewCell", bundle: nil), forCellWithReuseIdentifier: "LeaveListCollectionViewCell")
        backBtn.isHidden = true
        backConstraint.constant = 0
        self.view.layoutIfNeeded()
        
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        // checkInOutStatus()
        IQKeyboardManager.shared.enable = true
        ProfileIcon.setCorner(borderWidth: 1, borderColor: UIColor.white.cgColor, cornerRadius: ProfileIcon.frame.height / 2)
        getProfileApi()
        singleton().firstName = UserDefaults.standard.value(forKey: "_firstName_") as! String
        singleton().lastName = UserDefaults.standard.value(forKey: "_lastName_") as! String
        galaxyUserNameLbl.text = singleton().firstName + " " + singleton().lastName
        attendanceDateVw.isHidden = false
        attendanceDateHeight.constant = 26
        cartCountlbl.setCorner(borderWidth: 0, borderColor: .none, cornerRadius: cartCountlbl.frame.width/2)
        
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        attendacneEndDate = formatter.string(from: Date())
        leaveEndDate = formatter.string(from: Date())
        expenseEndDate = formatter.string(from: Date())
        leaveAddDate = formatter.string(from: Date())
        
        attendanceSetupUI()
        apicallIng()
        leaveSetupUI()
        
        
        
        leaveReasonText = reasonTextView.text
        NotificationCenter.default.addObserver(self, selector: #selector(reloadExpenseList(_ :)), name: .expenseApiReload, object: nil)
    }
    override func viewDidDisappear(_ animated: Bool) {
        super.viewDidDisappear(animated)
        if segmentControl.selectedSegmentIndex == 2 {
            
        } else {
            attendaceHitApi = true
            backBtn.isHidden = true
            backConstraint.constant = 0
            self.view.layoutIfNeeded()
            let vc:[UIViewController] = self.navigationController?.viewControllers ?? []
            for i in vc {
                if i is SchemesTabViewController {
                    self.navigationController?.popToViewController(i, animated: false)
                }else {
                    self.navigationController?.dismiss(animated: false)
                    return
                }
            }
        }
    }
    
    
    func apicallIng() {
        if segmentControl.selectedSegmentIndex == 0 {
            self.AttendanceListApi(fromDate: attendacneStartDate, to_date: attendacneEndDate)
        } else if segmentControl.selectedSegmentIndex == 1 {
            leaveListApi(datefilter: "",statusType: "",fromDate: leaveStartDate, endDate: leaveEndDate)
        } else if segmentControl.selectedSegmentIndex == 2 {
            expenseListApi(typeofExpense: "Local", startDate: expenseStartDate, endDate: expenseEndDate, dateFilter: "", status: leaveStatus[0])
            expenseCategoryApi()
            
        } else {
            print("No segment found")
        }
    }
    
    //MARK: --for refresh APi--
    @objc func reloadExpenseList(_ notification: Notification){
        if let typeExpense = notification.userInfo?["typeExpense"] as? String {
            print(typeExpense)
            expenseListApi(typeofExpense: typeExpense, startDate: expenseStartDate, endDate: expenseEndDate, dateFilter: "", status: leaveStatus[0])
        }
        
    }
    //MARK: --check In check Out--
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
    
    
    func attendanceSetupUI() {
        let attendaceEndconvertString = convertDateFormat(from: attendacneEndDate)
        attendcheckOutBtn.setTitle(attendaceEndconvertString, for: .normal)
        let leaveEndconvertString = convertDateFormat(from: leaveEndDate)
        leaveEndDateBtn.setTitle(leaveEndconvertString, for: .normal)
        let expenseEndconvertString = convertDateFormat(from: expenseEndDate)
        expensecheckOutBtn.setTitle(expenseEndconvertString, for: .normal)
        let leaveInnerStartConvertString = convertDateFormat(from: leaveAddDate)
        leaveAddBtn.setTitle(leaveInnerStartConvertString, for: .normal)
        if let firstDayString = getFirstDayOfCurrentMonthString() {
            print("First day of the current month: \(firstDayString)")
            let convertString = convertDateFormat(from: firstDayString)
            attendcheckInBtn.setTitle(convertString, for: .normal)
            attendacneStartDate = firstDayString
            leaveStartDate = firstDayString
            expenseStartDate = firstDayString
            
            leavestartDateBtn.setTitle(convertString, for: .normal)
            expensecheckInBtn.setTitle(convertString, for: .normal)
        } else {
            print("Error: Couldn't get the first day of the current month.")
        }
    }
    @IBAction func backBtnActn(_ sender: Any) {
        backButtonFunctionality()
        self.AttendanceListApi(fromDate: attendacneStartDate, to_date: attendacneEndDate)
    }
    func backButtonFunctionality() {
        attendanceDateVw.isHidden = false
        attendanceDateHeight.constant = 26
        attendaceHitApi = true
        backBtn.isHidden = true
        backConstraint.constant = 0
    }
    func leaveSetupUI() {
        leaveMainAddBtn.isUserInteractionEnabled = true
        leaveAddBtnClickView.setCorner(borderWidth: 1, borderColor: UIColor.gray.cgColor, cornerRadius: leaveAddBtnClickView.frame.height/10)
        leaveAddBtn.setCorner(borderWidth: 1, borderColor: UIColor.gray.cgColor, cornerRadius: leaveAddBtn.frame.height/4)
        typeBtn.setCorner(borderWidth: 1, borderColor: UIColor.gray.cgColor, cornerRadius: typeBtn.frame.height/4)
        leaveViewHeight.constant = 0
        leaveAddBtnClickView.layoutIfNeeded()
        reasonTextView.setCorner(borderWidth: 1, borderColor: UIColor.gray.cgColor, cornerRadius: reasonTextView.frame.height/10)
        leaveRequestsaveBtn.setCorner(borderWidth: 0, borderColor: nil, cornerRadius: leaveRequestsaveBtn.frame.height/4)
        leaveRequestcancelBtn.setCorner(borderWidth: 1, borderColor: UIColor.gray.cgColor, cornerRadius: leaveRequestcancelBtn.frame.height/10)
        
    }
    
    func startdateAttendancePickerValue(button: UIButton) {
        RPicker.selectDate(title: "Select Date", datePickerMode: .date, minDate: nil, maxDate:  nil) { [self] (selcteDate) in
            
            let formatter = DateFormatter()
            formatter.dateFormat = "yyyy-MM-dd"
            self.attendacneStartDate = formatter.string(from: selcteDate)
            let convertString = convertDateFormat(from: attendacneStartDate)
            attendcheckInBtn.setTitle(convertString, for: .normal)
            self.AttendanceListApi(fromDate: attendacneStartDate, to_date: attendacneEndDate)
        }
    }
    func enddateAttendancePickerValue(button: UIButton) {
        RPicker.selectDate(title: "Select Date", datePickerMode: .date, minDate: nil, maxDate:  nil) { [self] (selcteDate) in
            
            let formatter = DateFormatter()
            formatter.dateFormat = "yyyy-MM-dd"
            
            self.attendacneEndDate = formatter.string(from: selcteDate)
            let convertString = convertDateFormat(from: attendacneEndDate)
            attendcheckOutBtn.setTitle(convertString, for: .normal)
            self.AttendanceListApi(fromDate: attendacneStartDate, to_date: attendacneEndDate)
        }
    }
    @IBAction func checkInBtnAction(_ sender: Any) {
        print("date select range")
        startdateAttendancePickerValue(button: attendcheckInBtn)
    }
    @IBAction func checkOutBtnAction(_ sender: Any) {
        enddateAttendancePickerValue(button: attendcheckOutBtn)
    }
    
    
    @IBAction func expenseAddBtn(_ sender: UIButton) {
        RPicker.selectDate(title: "Select Date", datePickerMode: .date, minDate: nil, maxDate:  Date()) { [self] (selcteDate) in
            let formatter = DateFormatter()
            formatter.dateFormat = "yyyy-MM-dd"
            
            self.expenseStartDate = formatter.string(from: selcteDate)
            let convertString = convertDateFormat(from: expenseStartDate)
            expensecheckInBtn.setTitle(convertString, for: .normal)
            self.expenseListApi(typeofExpense: "Local", startDate: expenseStartDate, endDate: expenseEndDate, dateFilter: "", status: leaveStatus[0])
        }
    }
    @IBAction func expenseOutBtn(_ sender: UIButton) {
        RPicker.selectDate(title: "Select Date", datePickerMode: .date, minDate: nil, maxDate:  Date()) { [self] (selcteDate) in
            
            let formatter = DateFormatter()
            formatter.dateFormat = "yyyy-MM-dd"
            
            self.expenseEndDate = formatter.string(from: selcteDate)
            let convertString = convertDateFormat(from: expenseEndDate)
            expensecheckOutBtn.setTitle(convertString, for: .normal)
            self.expenseListApi(typeofExpense: "Local", startDate: expenseStartDate, endDate: expenseEndDate, dateFilter: "", status: "")
        }
    }
    //MARK: leave section--
    
    @IBAction func leaveStartDateActn(_ sender: UIButton) {
        RPicker.selectDate(title: "Select Date", datePickerMode: .date, minDate: nil, maxDate:  nil) { [self] (selcteDate) in
            
            let formatter = DateFormatter()
            formatter.dateFormat = "yyyy-MM-dd"
            
            self.leaveStartDate = formatter.string(from: selcteDate)
            let firstString = convertDateFormat(from: leaveStartDate)
            leavestartDateBtn.setTitle(firstString, for: .normal)
            leaveListApi(datefilter: "",statusType: leaveStatus[SelectedIndex],fromDate: leaveStartDate, endDate: leaveEndDate)
            
        }
    }
    @IBAction func leaveEndDateActn(_ sender: UIButton) {
        RPicker.selectDate(title: "Select Date", datePickerMode: .date, minDate: nil, maxDate:  nil) { [self] (selcteDate) in
            
            let formatter = DateFormatter()
            
            formatter.dateFormat = "yyyy-MM-dd"
            self.leaveEndDate = formatter.string(from: selcteDate)
            let setString = convertDateFormat(from: leaveEndDate)
            leaveEndDateBtn.setTitle(setString, for: .normal)
            self.leaveListApi(datefilter: "", statusType: leaveStatus[SelectedIndex], fromDate: leaveStartDate, endDate: leaveEndDate)
        }
    }
    
    @IBAction func leaveAddBtn(_ sender: UIButton) {
        reasonTextView.text = ""
        leaveMainAddBtn.isUserInteractionEnabled = false
        leaveAddBtnClickView.isHidden = false
        leaveViewHeight.constant = 281
        self.leaveAddBtnClickView.layoutIfNeeded()
    }
    @IBAction func leaveDateBtnInnerViewActn(_ sender: UIButton) {
        RPicker.selectDate(title: "Select Date", datePickerMode: .date, minDate: Date(), maxDate: nil) { [self] (selcteDate) in
            
            let formatter = DateFormatter()
            formatter.dateFormat = "yyyy-MM-dd"
            self.leaveAddDate = formatter.string(from: selcteDate)
            let setString = convertDateFormat(from: leaveAddDate)
            leaveAddBtn.setTitle(setString, for: .normal)
        }
    }
    @IBAction func leaveDateBtnTypeViewActn(_ sender: UIButton) {
        dropDown.anchorView = typeBtn
        dropDown.selectionAction = { [unowned self] (index: Int, item: String) in
            typeBtn.setTitle(item, for: .normal)
            leaveTypeItem = item
        }
        //  dropDown.textFont = AppFont.font(type: .clanPro_Medium, size: 14.0)
        dropDown.direction = .bottom
        dropDown.selectionBackgroundColor = AppColor.app_Green ?? .green
        dropDown.selectedTextColor = .white
        dropDown.bottomOffset = CGPoint(x: 0, y:typeBtn.frame.height)
        dropDown.dataSource = ["Sick Leave", "Casual Leave"]
        dropDown.show()
        
        
    }
    @IBAction func leavecancelBtnActn(_ sender: UIButton) {
        leaveMainAddBtn.isUserInteractionEnabled = true
        leaveAddBtnClickView.isHidden = true
        leaveViewHeight.constant = 0
        self.leaveAddBtnClickView.layoutIfNeeded()
    }
    @IBAction func leaveSaveBtnActn(_ sender: UIButton) {
        guard let leaveReasonText = reasonTextView.text else { return}
        leaveMainAddBtn.isUserInteractionEnabled = true
        self.view.endEditing(true)
        if leaveEditId == 0 {
            self.leaveEditUpdateApi(id: leaveId, leavedate: leaveAddDate, type: leaveTypeItem, reason: leaveReasonText)
        } else {
            self.leaveRequestApi(reason: leaveReasonText, reasonType: leaveTypeItem, leaveDate: leaveAddDate)
        }
        
    }
    
    @objc func editleaveEdit(_ sender: UIButton) {
        leaveAddBtnClickView.isHidden = false
        leaveViewHeight.constant = 281
        self.leaveAddBtnClickView.layoutIfNeeded()
        leaveAddBtn.setTitle(leaveList[sender.tag].leaveDate, for: .normal)
        typeBtn.setTitle(leaveList[sender.tag].type, for: .normal)
        reasonTextView.text = leaveList[sender.tag].Reason
        leaveId = leaveList[sender.tag].id
        leaveEditId = 0
        self.view.endEditing(true)
    }
    @IBAction func checkIn(_ sender: Any) {
        DispatchQueue.main.async {
            self.checkoutInOutBtn.addTarget(self, action: #selector(self.showPopup), for: .touchUpInside)
        }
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
    
    // Function to handle segment changes
    
    @IBAction func segmentValueChange(_ sender: Any) {
        
        if segmentControl.selectedSegmentIndex == 0 {
            self.navigationController?.popViewController(animated: false)
            attendanceVw.isHidden = false
            leaveVw.isHidden = true
            expenseVw.isHidden = true
            addBtn.isHidden = true
            AttendanceListApi(fromDate: attendacneStartDate, to_date: attendacneEndDate)
            
            
        } else if segmentControl.selectedSegmentIndex == 1{
            backButtonFunctionality()
            print("Second segment selected")
            attendanceVw.isHidden = true
            leaveVw.isHidden = false
            expenseVw.isHidden = true
            addBtn.isHidden = true
            self.leaveListApi(datefilter: "", statusType: "",fromDate: leaveStartDate, endDate: leaveEndDate)
            
        }else if segmentControl.selectedSegmentIndex == 2 {
            backButtonFunctionality()
            print("Third segment selected")
            attendanceVw.isHidden = true
            leaveVw.isHidden = true
            expenseVw.isHidden = false
            addBtn.isHidden = false
            expenseCategoryApi()
            self.expenseListApi(typeofExpense: "Local", startDate: expenseStartDate, endDate: expenseEndDate, dateFilter: "", status: leaveStatus[0])
        }
    }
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
    @IBAction func profileBtn(_ sender: Any) {
        let vc = profileViewController.instantiate(fromAppStoryboard: .Main)
        self.navigationController?.pushViewController(vc, animated: false)
    }
    @IBAction func addBtnAction(_ sender: Any) {
        let vc = AddExpenseViewController.instantiate(fromAppStoryboard: .ExpenseModule)
        self.navigationController?.pushViewController(vc, animated: false)
    }
    
    
}
extension SchemesTabViewController: UITableViewDataSource, UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if segmentControl.selectedSegmentIndex == 0 {
            
            if attendanceList.count == 0 {
                tableView.setEmptyView(image: "No_Data")
            }else{
                tableView.restore()
                return attendanceList.count
                
            }
            
        } else if segmentControl.selectedSegmentIndex == 1 {
            if leaveList.count == 0 {
                tableView.setEmptyView(image: "No_Data")
            }else{
                tableView.restore()
                return leaveList.count
                
            }
        } else if segmentControl.selectedSegmentIndex == 2 {
            // return expenseList.count
            if expenseList.count == 0 {
                tableView.setEmptyView(image: "No_Data")
            }else{
                tableView.restore()
                return expenseList.count
                
            }
        }
        return 0
    }
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if segmentControl.selectedSegmentIndex == 0 {
            
            guard  indexPath.row >= 0 ,  indexPath.row < attendanceList.count else { return UITableViewCell()}
            
            
            let cell = tableView.dequeueReusableCell(withIdentifier: "AttendanceTableViewCell", for: indexPath) as! AttendanceTableViewCell
            cell.dataLbl.text = DateFormater.getDateINStringwithDateOnlyYYYYMMDD(dateInString: attendanceList[indexPath.row].createDate)
            cell.timecheckIN.text = attendanceList[indexPath.row].createTime
            cell.CheckOutTimeLbl.text = DateFormater.getDateINStringwithDateOnlyYYYYMMDD(dateInString: attendanceList[indexPath.row].updateTime)
            if attendaceHitApi {
                print(Double(attendanceList[indexPath.row].totalHour))
                let timestamp = Double(attendanceList[indexPath.row].totalHour) ?? 0.0
                print("the timestamp is \(timestamp)")
                let convertedTimes = convertDoubleSecondsToHoursMinutesSeconds(seconds: timestamp)
                cell.totlHrsLbl.text = "\(convertedTimes.hours): \(convertedTimes.minutes):\(convertedTimes.seconds)"
            } else {
                print(Double(attendanceList[indexPath.row].total_Hour))
                let timestamp = Double(attendanceList[indexPath.row].total_Hour) ?? 0.0
                print("the timestamp is \(timestamp)")
                let convertedTimes = convertDoubleSecondsToHoursMinutesSeconds(seconds: timestamp)
                cell.totlHrsLbl.text = "\(convertedTimes.hours): \(convertedTimes.minutes):\(convertedTimes.seconds)"
            }
            
            
            
            
            
            
            cell.checkInLocationBtn.tag = indexPath.row
            cell.checkInImgBtn.tag = indexPath.row
            cell.checkOutImgBtn.tag = indexPath.row
            cell.checkOutLocationBtn.tag = indexPath.row
            cell.checkInLocationBtn.addTarget(self, action: #selector(checkInlocationActn), for: .touchUpInside)
            cell.checkOutLocationBtn.addTarget(self, action: #selector(checkOutlocationActn), for: .touchUpInside)
            cell.checkInImgBtn.addTarget(self, action: #selector(checkInImageActn), for: .touchUpInside)
            cell.checkOutImgBtn.addTarget(self, action: #selector(checkOutImageActn), for: .touchUpInside)
            
            return cell
        } else if segmentControl.selectedSegmentIndex == 1{
            //            let index = indexPath.row
            guard indexPath.row >= 0 ,  indexPath.row < leaveList.count else { return UITableViewCell()}
            
            
            
            let cell = tableView.dequeueReusableCell(withIdentifier: "LeaveListTableViewCell", for: indexPath) as! LeaveListTableViewCell
            cell.dateBtn.setTitle(DateFormater.getDateINStringwithDateOnlyYYYYMMDD(dateInString: leaveList[indexPath.row].leaveDate), for: .normal)
            cell.leaveTypeLbl.text = leaveList[indexPath.row].type
            cell.editBtn.tag = indexPath.row
            cell.editBtn.addTarget(self, action: #selector(editleaveEdit), for: .touchUpInside)
            if leaveList[indexPath.row].approvalStatus == leaveStatus[1] {
                cell.pedningBtn.setTitle("Pending", for: .normal)
                //MARK: --show attributed reason type--
                let firstPartStr =  "Reason : "
                let secPartStr = leaveList[indexPath.row].Reason
                
                let firstPartAttrString = NSMutableAttributedString(attributedString: firstPartStr.strikeThrough(lineColor: AppColor.app_BlackPrimary!, lineThick: 0, textColor: AppColor.app_BlackPrimary!.withAlphaComponent(1), font: UIFont.boldSystemFont(ofSize: 18)))
                let ratioStrAttrString = NSMutableAttributedString(string:secPartStr, attributes:
                                                                    [NSAttributedString.Key.foregroundColor: AppColor.app_BlackPrimary!,
                                                                     NSAttributedString.Key.font: UIFont.systemFont(ofSize: 18)])
                firstPartAttrString.append(ratioStrAttrString)
                cell.leaveStatusLbl.attributedText = firstPartAttrString
                cell.leaveStatusLbl.isHidden = false
                cell.editBtn.isHidden = false
            } else if leaveList[indexPath.row].approvalStatus == leaveStatus[2] {
                cell.pedningBtn.setTitle("Approved", for: .normal)
                cell.pedningBtn.setTitleColor(AppColor.greenThemeColor, for: .normal)
                cell.editBtn.isHidden = true
                cell.leaveStatusLbl.isHidden = true
            } else if leaveList[indexPath.row].approvalStatus == leaveStatus[3] {
                cell.pedningBtn.setTitle("Rejected", for: .normal)
                cell.pedningBtn.setTitleColor(.red, for: .normal)
                cell.leaveStatusLbl.isHidden = true
                cell.editBtn.isHidden = true
            } else {
                cell.pedningBtn.setTitle("Pending", for: .normal)
                cell.pedningBtn.setTitleColor(AppColor.skyblueColor, for: .normal)
                cell.editBtn.isHidden = false
                //MARK: --show attributed reason type--
                let firstPartStr =  "Reason : "
                let secPartStr = leaveList[indexPath.row].Reason
                
                let firstPartAttrString = NSMutableAttributedString(attributedString: firstPartStr.strikeThrough(lineColor: AppColor.app_BlackPrimary!, lineThick: 0, textColor: AppColor.app_BlackPrimary!.withAlphaComponent(1), font: UIFont.boldSystemFont(ofSize: 18)))
                let ratioStrAttrString = NSMutableAttributedString(string:secPartStr, attributes:
                                                                    [NSAttributedString.Key.foregroundColor: AppColor.app_BlackPrimary!,
                                                                     NSAttributedString.Key.font: UIFont.systemFont(ofSize: 18)])
                firstPartAttrString.append(ratioStrAttrString)
                cell.leaveStatusLbl.attributedText = firstPartAttrString
                cell.leaveStatusLbl.isHidden = false
            }
            
            
            
            
            return cell
            
        }else if segmentControl.selectedSegmentIndex == 2 {
            let cell = tableView.dequeueReusableCell(withIdentifier: "ExpenseListTableViewCell", for: indexPath) as! ExpenseListTableViewCell
            
            guard indexPath.row >= 0 ,  indexPath.row < expenseList.count else { return UITableViewCell()}
            cell.dateBtn.setTitle(DateFormater.getDateINStringwithDateOnlyYYYYMMDD(dateInString: expenseList[indexPath.row].from_date), for: .normal)
            
            
            let firstPartStr =  expenseList[indexPath.row].expense_name + ": "
            let secPartStr = "₹ " + expenseList[indexPath.row].expense_amount
            
            let firstPartAttrString = NSMutableAttributedString(attributedString: firstPartStr.strikeThrough(lineColor: AppColor.app_BlackPrimary!, lineThick: 0, textColor: AppColor.app_BlackPrimary!.withAlphaComponent(1), font: UIFont.systemFont(ofSize: 14)))
            let ratioStrAttrString = NSMutableAttributedString(string:secPartStr, attributes:
                                                                [NSAttributedString.Key.foregroundColor: AppColor.app_BlackPrimary!,
                                                                 NSAttributedString.Key.font: UIFont.boldSystemFont(ofSize: 16)])
            firstPartAttrString.append(ratioStrAttrString)
            cell.expenseTypeLbl.attributedText = firstPartAttrString
            
            
            
            
            
            
            
            
            cell.expenseStatus.setTitle(expenseList[indexPath.row].approval_status, for: .normal)
            
            if expenseList[indexPath.row].approval_status == leaveStatus[1] {
                cell.expenseStatus.setTitle("Pending", for: .normal)
                cell.expenseStatus.setTitleColor(AppColor.skyblueColor, for: .normal)
                
                
            }else  if expenseList[indexPath.row].approval_status == leaveStatus[2] {
                cell.expenseStatus.setTitle("Approved", for: .normal)
                cell.expenseStatus.setTitleColor(AppColor.greenThemeColor, for: .normal)
                
                
            } else if expenseList[indexPath.row].approval_status == leaveStatus[3] {
                cell.expenseStatus.setTitle("Rejected", for: .normal)
                cell.expenseStatus.setTitleColor(.red, for: .normal)
                
                
            } else {
                print("no found")
                cell.expenseStatus.setTitle("Pending", for: .normal)
                cell.expenseStatus.setTitleColor(AppColor.skyblueColor, for: .normal)
            }
            
            return cell
        }
        return UITableViewCell()
    }
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        if segmentControl.selectedSegmentIndex == 0 {
            attendanceDateVw.isHidden = true
            attendanceDateHeight.constant = 0
            print(attendanceList[indexPath.row].createDate)
            let fromDate = attendanceList[indexPath.row].createDate
            print(fromDate)
            if attendaceHitApi == true {
                self.AttendancCheckListAlltApi(fromDate: fromDate)
            } else {
                print("No api hit")
            }
        }else if segmentControl.selectedSegmentIndex == 1 {
            
        } else if segmentControl.selectedSegmentIndex == 2 {
            
            self.expenseOneApi(id: String(expenseList[indexPath.row].id))
        }
    }
}
extension SchemesTabViewController: UICollectionViewDataSource, UICollectionViewDelegate, UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        if collectionView == expenseCollectionVw {
            return expenseTypeCategory.count
        } else if collectionView == expenseCollectionview || collectionView == leaveCollectionVw  {
            return collectionList.count
        } else {
            return 0
        }
        return 0
    }
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        
        
        if collectionView == expenseCollectionVw {
            let cell = expenseCollectionVw.dequeueReusableCell(withReuseIdentifier: "ExpenseListCategoryCollectionViewCell", for: indexPath) as! ExpenseListCategoryCollectionViewCell
            cell.categoryBtn.setTitle(expenseTypeCategory[indexPath.row].name, for: .normal)
            if indexPath.item == SelectedIndex{
                cell.categoryBtn.setTitleColor(.white, for: .normal)
                cell.categoryBtn.backgroundColor = AppColor.greenThemeColor
            } else {
                cell.categoryBtn.setTitleColor(.black, for: .normal)
                cell.categoryBtn.backgroundColor = AppColor.app_GrayText
                
            }
            return cell
        } else if collectionView == expenseCollectionview {
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "LeaveListCollectionViewCell", for: indexPath) as! LeaveListCollectionViewCell
            cell.leaveLbl.text = collectionList[indexPath.row]
            if indexPath.row == expenseSelectedIndex {
                cell.leaveView.backgroundColor = AppColor.app_Green
            } else {
                cell.leaveView.backgroundColor = AppColor.app_GrayText
            }
            return cell
        } else if collectionView == leaveCollectionVw {
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "LeaveListCollectionViewCell", for: indexPath) as! LeaveListCollectionViewCell
            cell.leaveLbl.text = collectionList[indexPath.row]
            if indexPath.row == leaveSelectedIndex {
                cell.leaveView.backgroundColor = AppColor.app_Green
            } else {
                cell.leaveView.backgroundColor = AppColor.app_GrayText
            }
            return cell
        } else {
            print("no cell found")
        }
        return UICollectionViewCell()
        
    }
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        print(indexPath.item)
        if collectionView == expenseCollectionVw {
            SelectedIndex = indexPath.item
            self.expenseListApi(typeofExpense: "\(expenseTypeCategory[SelectedIndex].name)", startDate: expenseStartDate, endDate: expenseEndDate, dateFilter: "", status: leaveStatus[expenseSelectedIndex])
            
            expenseCollectionVw.reloadData()
            tableView.reloadData()
        } else if collectionView == expenseCollectionview {
            expenseSelectedIndex = indexPath.item
            self.expenseListApi(typeofExpense: "\(expenseTypeCategory[SelectedIndex].name)", startDate: expenseStartDate, endDate: expenseEndDate, dateFilter: "",status: leaveStatus[expenseSelectedIndex])
            tableView.reloadData()
            expenseCollectionview.reloadData()
        } else if collectionView == leaveCollectionVw {
            leaveSelectedIndex = indexPath.item
            self.leaveListApi(datefilter: "", statusType: leaveStatus[leaveSelectedIndex],fromDate: leaveStartDate, endDate: leaveEndDate)
            leaveCollectionVw.reloadData()
            tableView.reloadData()
        }
    }
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        if collectionView == expenseCollectionview || collectionView == leaveCollectionVw {
            return CGSize(width: expenseCollectionview.frame.width/4, height: expenseCollectionview.frame.height)
        }
        else if collectionView == expenseCollectionVw {
            return CGSize(width: expenseCollectionVw.frame.width/4.5, height: expenseCollectionVw.frame.height)
        }
        return CGSize(width: 0, height: 0)
    }
}
extension SchemesTabViewController {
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
extension SchemesTabViewController {
    func expenseListApi(typeofExpense: String, startDate: String, endDate: String, dateFilter: String,status: String) {
        let requestDic = ["SalesEmployeeCode": singleton().SalesEmployeeCode,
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
                self.tableView.reloadData()
                
                Debug.log("Response  ==\(responseDict)")
            }
            else
            {
                AlertController.alert(message: responseMessagefromServer)
            }
        }
    }
    func expenseCategoryApi() {
        let requestDic = [String:Any]()
        
        self.showLoader()
        Debug.log("Req is  ==\(requestDic)")
        ServiceHelper.request(requestDic, method: .get, apiName: API_expense_category, hudType: .simple) {(result, error, code) in
            self.hideLoader()
            
            if result == nil{  AlertController.alert(title: "", message: "Something went wrong.");return}
            
            let responseDict = result as! [String:Any]
            let responseMessagefromServer = responseDict.validatedValue("message", expected: "" as AnyObject) as! String
            let responseCode = responseDict.validatedValue("status", expected: "" as AnyObject) as! String
            
            if responseCode == String(200)
            {
                
                let resultsTempDict = responseDict.validatedValue("data", expected: [[:]] as AnyObject) as! [[String : Any]]
                self.expenseTypeCategory.removeAll()
                self.expenseTypeCategory = ExpenseTypeCategory.expenseCategory(responseArray: resultsTempDict)
                
                self.expenseCollectionVw.reloadData()
                
                Debug.log("Response  ==\(responseDict)")
                
            }
            else
            {
                AlertController.alert(message: "error")
            }
        }
    }
    func expenseOneApi(id: String) {
        let requestDic = ["id": id,
        ]  as [String : Any]
        
        self.showLoader()
        print(requestDic)
        Debug.log("Req is  ==\(requestDic)")
        
        ServiceHelper.request(requestDic, method: .post, apiName: API_expenseOne, hudType: .simple) {(result, error, code) in
            
            self.hideLoader()
            
            if result == nil{  AlertController.alert(title: "", message: "Something went wrong.");return}
            
            let responseDict = result as! [String:Any]
            let responseCode = responseDict.validatedValue("status", expected: 0 as AnyObject) as! Int
            let responseMessagefromServer = responseDict.validatedValue("message", expected: "" as AnyObject) as! String
            if responseCode == 200
            {
                
                let resultsTempDict = responseDict.validatedValue("data", expected: [[:]] as AnyObject) as! [[String : Any]]
                Debug.log("Response  ==\(responseDict)")
                self.expenseOneList = ExpenseListModel.expenseList(responseArray: resultsTempDict)
                
                let id = self.expenseOneList[0].id
                let salesEmployeeId = self.expenseOneList[0].salesemployeecode
                let typesExpense = self.expenseOneList[0].type_of_expense
                let expenseName = self.expenseOneList[0].expense_name
                let fromDate = self.expenseOneList[0].from_date
                let toDate = self.expenseOneList[0].to_date
                let address2 = self.expenseOneList[0].address2
                let address = self.expenseOneList[0].address
                let mode = self.expenseOneList[0].mode
                let expenseamount = self.expenseOneList[0].expense_amount
                let remark = self.expenseOneList[0].remarks
                let hotelName = self.expenseOneList[0].hotel_name
                let numberOfPeople = self.expenseOneList[0].num_person
                let personName = self.expenseOneList[0].persons_name
                let imageUrl = self.expenseOneList[0].attach.first?.File
                print(imageUrl)
                
                if typesExpense == self.expenseTypeCategory[0].name {
                    if expenseName == "Conveyance" {
                        let vc = AddConveyanceViewController.instantiate(fromAppStoryboard: .ExpenseModule)
                        vc.titleName = "Add Conveyance (Local)"
                        vc.expense_name = expenseName
                        vc.id = String(id)
                        vc.salesEmployeeCode = salesEmployeeId
                        vc.typeExpense = typesExpense
                        vc.selectedDateFilter = fromDate
                        vc.expenseMode = mode
                        vc.amount = expenseamount
                        vc.location = address
                        vc.remark = remark
                        vc.imageUrl = imageUrl ?? ""
                        vc.fromLoationtxt = false
                        vc.toLocationTxt = true
                        vc.amoutnTxt = false
                        vc.unitBtnCondition = false
                        vc.nav = self.navigationController
                        vc.modalPresentationStyle = .overFullScreen
                        vc.modalTransitionStyle = .coverVertical
                        self.navigationController?.present(vc, animated: false)
                    } else {
                        print("no expense found")
                    }
                } else if typesExpense == self.expenseTypeCategory[1].name {
                    if expenseName == "Conveyance" {
                        let vc = AddConveyanceViewController.instantiate(fromAppStoryboard: .ExpenseModule)
                        vc.titleName = "Add Conveyance (Travelling)"
                        vc.typeExpense = typesExpense
                        vc.expense_name = expenseName
                        vc.id = String(id)
                        vc.salesEmployeeCode = salesEmployeeId
                        vc.typeExpense = typesExpense
                        vc.selectedDateFilter = fromDate
                        vc.expenseMode = mode
                        vc.amount = expenseamount
                        vc.location = address
                        vc.tolocation = address2
                        vc.remark = remark
                        vc.imageUrl = imageUrl ?? ""
                        vc.fromLoationtxt = false
                        vc.toLocationTxt = false
                        vc.amoutnTxt = false
                        vc.unitBtnCondition = false
                        vc.nav = self.navigationController
                        vc.modalPresentationStyle = .overFullScreen
                        vc.modalTransitionStyle = .coverVertical
                        self.navigationController?.present(vc, animated: false)
                    } else if expenseName == "Food" {
                        let vc = AddConveyanceViewController.instantiate(fromAppStoryboard: .ExpenseModule)
                        vc.titleName = "Add Food (Travelling)"
                        vc.typeExpense = typesExpense
                        vc.expense_name = expenseName
                        vc.id = String(id)
                        vc.salesEmployeeCode = salesEmployeeId
                        vc.selectedDateFilter = fromDate
                        vc.expenseMode = mode
                        vc.amount = expenseamount
                        vc.location = address
                        vc.tolocation = address2
                        vc.remark = remark
                        vc.imageUrl = imageUrl ?? ""
                        vc.fromLoationtxt = false
                        vc.toLocationTxt = true
                        vc.amoutnTxt = false
                        vc.unitBtnCondition = false
                        vc.nav = self.navigationController
                        vc.modalPresentationStyle = .overFullScreen
                        vc.modalTransitionStyle = .coverVertical
                        self.navigationController?.present(vc, animated: false)
                    }else {
                        print("no expense found")
                    }
                } else if typesExpense == self.expenseTypeCategory[2].name {
                    if expenseName == "Conveyance" {
                        let vc = AddConveyanceViewController.instantiate(fromAppStoryboard: .ExpenseModule)
                        vc.titleName = "Add Conveyance (Outstation)"
                        vc.typeExpense = typesExpense
                        vc.expense_name = expenseName
                        vc.id = String(id)
                        vc.salesEmployeeCode = salesEmployeeId
                        vc.selectedDateFilter = fromDate
                        vc.expenseMode = mode
                        vc.amount = expenseamount
                        vc.location = address
                        vc.tolocation = address2
                        vc.remark = remark
                        vc.imageUrl = imageUrl ?? ""
                        vc.fromLoationtxt = false
                        vc.toLocationTxt = true
                        vc.amoutnTxt = false
                        vc.unitBtnCondition = false
                        vc.nav = self.navigationController
                        vc.modalPresentationStyle = .overFullScreen
                        vc.modalTransitionStyle = .coverVertical
                        self.navigationController?.present(vc, animated: false)
                    } else if expenseName == "Food" {
                        let vc = AddConveyanceViewController.instantiate(fromAppStoryboard: .ExpenseModule)
                        vc.titleName = "Add Food (Outstation)"
                        vc.typeExpense = typesExpense
                        vc.expense_name = expenseName
                        vc.id = String(id)
                        vc.salesEmployeeCode = salesEmployeeId
                        vc.selectedDateFilter = fromDate
                        vc.expenseMode = mode
                        vc.amount = expenseamount
                        vc.location = address
                        vc.tolocation = address2
                        vc.remark = remark
                        vc.imageUrl = imageUrl ?? ""
                        vc.fromLoationtxt = false
                        vc.toLocationTxt = true
                        vc.amoutnTxt = false
                        vc.unitBtnCondition = false
                        vc.nav = self.navigationController
                        vc.modalPresentationStyle = .overFullScreen
                        vc.modalTransitionStyle = .coverVertical
                        self.navigationController?.present(vc, animated: false)
                    }else if expenseName == "Lodging"{
                        let vc = AddLodgingViewController.instantiate(fromAppStoryboard: .ExpenseModule)
                        vc.titleName = "Add Lodging (Outstation)"
                        vc.typeExpense = typesExpense
                        vc.expense_name = expenseName
                        vc.id = String(id)
                        vc.salesEmployeeCode = salesEmployeeId
                        vc.selectedDateFilter = fromDate
                        vc.endDate = toDate
                        // vc.expenseMode = mode
                        vc.amount = expenseamount
                        vc.location = address
                        vc.hotelNameVariable = hotelName
                        vc.totalpeople = numberOfPeople
                        vc.tolocation = address2
                        vc.remark = personName
                        vc.imageUrl = imageUrl ?? ""
                        vc.nav = self.navigationController
                        vc.modalPresentationStyle = .overFullScreen
                        vc.modalTransitionStyle = .coverVertical
                        self.navigationController?.present(vc, animated: false)
                    } else {
                        print("no expense found")
                    }
                } else if typesExpense == self.expenseTypeCategory[3].name {
                    if expenseName == "Miscellaneous" {
                        let vc = AddConveyanceViewController.instantiate(fromAppStoryboard: .ExpenseModule)
                        vc.titleName = "Add Miscellaneous"
                        vc.typeExpense = typesExpense
                        vc.expense_name = expenseName
                        vc.id = String(id)
                        vc.salesEmployeeCode = salesEmployeeId
                        vc.selectedDateFilter = fromDate
                        //                   vc.expenseMode = mode
                        //                   vc.amount = expenseamount
                        //                    vc.location = address
                        //                    vc.tolocation = address2
                        vc.remark = remark
                        vc.imageUrl = imageUrl ?? ""
                        vc.fromLoationtxt = true
                        vc.toLocationTxt = true
                        vc.amoutnTxt = true
                        vc.unitBtnCondition = true
                        vc.nav = self.navigationController
                        vc.modalPresentationStyle = .overFullScreen
                        vc.modalTransitionStyle = .coverVertical
                        self.navigationController?.present(vc, animated: false)
                    } else {
                        print("no expense found")
                    }
                } else {
                    print("no segment found")
                }
                
            } else {
                AlertController.alert(message: responseMessagefromServer)
            }
        }
        
    }
    func leaveRequestApi(reason: String, reasonType: String, leaveDate: String) {
        
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        let currentDate = formatter.string(from: Date())
        let formatter1 = DateFormatter()
        formatter1.dateFormat = "HH:mm:ss"
        let currentTime = formatter1.string(from: Date())
        
        
        let requestDic = ["SalesEmployeeCode": singleton().SalesEmployeeCode,
                          "Type": reasonType,
                          "Leave_Date": leaveDate,
                          "Reason": reason,
                          "Create_Date": currentDate,
                          "Create_Time": currentTime]  as [String : Any]
        
        self.showLoader()
        print(requestDic)
        Debug.log("Req is  ==\(requestDic)")
        
        ServiceHelper.request(requestDic, method: .post, apiName: API_leave_request, hudType: .simple) {(result, error, code) in
            
            self.hideLoader()
            
            if result == nil{  AlertController.alert(title: "", message: "Something went wrong.");return}
            
            let responseDict = result as! [String:Any]
            let responseCode = responseDict.validatedValue("status", expected: 0 as AnyObject) as! Int
            let responseMessagefromServer = responseDict.validatedValue("message", expected: "" as AnyObject) as! String
            if responseCode == 200
            {
                
                let resultsTempDict = responseDict.validatedValue("data", expected: [[:]] as AnyObject) as! [[String : Any]]
                Debug.log("Response  ==\(responseDict)")
                self.leaveAddBtnClickView.isHidden = true
                self.leaveViewHeight.constant = 0
                self.leaveAddBtnClickView.layoutIfNeeded()
                self.leaveListApi(datefilter: "", statusType: "",fromDate: self.leaveStartDate, endDate: self.leaveEndDate)
                
            }
            else
            {
                AlertController.alert(message: responseMessagefromServer)
            }
        }
    }
    
    func leaveListApi(datefilter: String, statusType: String,fromDate: String, endDate : String) {
        //singleton().distributorId
        let requestDic = ["SalesEmployeeCode": singleton().SalesEmployeeCode,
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
                self.tableView.reloadData()
                
                Debug.log("Response  ==\(responseDict)")
            }
            else
            {
                AlertController.alert(message: responseMessagefromServer)
            }
        }
    }
    func leaveEditUpdateApi(id: String, leavedate: String, type: String, reason: String) {
        //        leaveReasonText = reasonTextView.text
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        let currentDate = formatter.string(from: Date())
        
        let formatter1 = DateFormatter()
        formatter1.dateFormat = "HH:mm:ss"
        let currentTime = formatter1.string(from: Date())
        
        let requestDic = ["id": id,
                          "SalesEmployeeCode": singleton().SalesEmployeeCode,
                          "Type": type,
                          "Reason": reason,
                          "Leave_Date": leavedate,
                          "Update_Date": currentDate,
                          "Update_Time": currentTime]  as [String : Any]
        
        self.showLoader()
        print(requestDic)
        Debug.log("Req is  ==\(requestDic)")
        
        ServiceHelper.request(requestDic, method: .post, apiName: API_leave_update, hudType: .simple) {(result, error, code) in
            
            self.hideLoader()
            
            if result == nil{  AlertController.alert(title: "", message: "Something went wrong.");return}
            
            let responseDict = result as! [String:Any]
            let responseCode = responseDict.validatedValue("status", expected: 0 as AnyObject) as! Int
            let responseMessagefromServer = responseDict.validatedValue("message", expected: "" as AnyObject) as! String
            if responseCode == 200
            {
                self.leaveAddBtnClickView.isHidden = true
                self.leaveViewHeight.constant = 0
                self.leaveAddBtnClickView.layoutIfNeeded()
                self.leaveListApi(datefilter: "", statusType: "",fromDate: self.leaveStartDate, endDate: self.leaveEndDate)
                
                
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
        
        let requestDic = ["SalesEmployeeCode": singleton().SalesEmployeeCode,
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
                self.tableView.reloadData()
                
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
        
        let requestDic = ["SalesEmployeeCode": singleton().SalesEmployeeCode,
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
                self.attendaceHitApi = false
                self.backBtn.isHidden = false
                self.backConstraint.constant = 30
                self.view.layoutIfNeeded()
                self.attendanceList = AttendanceSubModelListing.AttendanceList(responseArray: resultsTempDict)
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
extension SchemesTabViewController {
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
                let expenseRate = employeedetail.validatedValue("ExpenseRate", expected: 0 as AnyObject) as! Int
                let profileImage = resultsTempDict[0].validatedValue("profileImage", expected: "" as AnyObject) as! String
                
                
                let imageUrl = DEVELOPMENT_WEBSERVICES_BASEURL + profileImage
                self.ProfileIcon.loadImage(from: imageUrl, placeholder: UIImage(named: "placeholderIcon"))
                
                
                
                
                singleton().firstName = firstName
                singleton().attendanceTimeStamp = attendanceTimeStamp
                UserDefaults.standard.set(firstName, forKey: "_firstName_")
                UserDefaults.standard.set(attendanceTimeStamp, forKey: "_attendanceTimeStamp_")
                UserDefaults.standard.set(expenseRate, forKey: "_expenseRate_")
                DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                    self.checkInOutStatus()
                }
            }
            else
            {
                AlertController.alert(message: responseMessagefromServer)
            }
        }
    }
}
extension SchemesTabViewController {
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
