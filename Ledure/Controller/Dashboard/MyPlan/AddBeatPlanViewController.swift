//
//  AddBeatPlanViewController.swift
//  ledure
//
//  Created by Abhay on 13/11/24.
//

import UIKit
import Alamofire
class AddBeatPlanViewController: UIViewController,BeatPlanDataCardNameCode {
  
   
    func sendData(data: [[String: String]]) {
        self.cardsArray = data
        }
    
    
    var cardCode = ""
    var bpid = ""
    var codeName = ""
    var remark = ""
    var priority = "High"
    var timing = "Morning"
    var dataSource = ["Item1"]
    var visitDate = ""
    let salesEmployeecode = singleton().SalesEmployeeCode
    var currentDate = ""
    var currentTime = ""
   
    var cardsArray: [[String: String]] = []
    
    
    @IBOutlet weak var tableview: UITableView!
    @IBOutlet weak var dateBtn: UIButton!
    @IBOutlet weak var saveBtn: UIButton!
    @IBOutlet weak var addBtn: UIButton!
    @IBOutlet weak var addView: UIView!
    @IBOutlet weak var bottomConstraint: NSLayoutConstraint!
    
    override func viewDidLoad() {
        super.viewDidLoad()
//        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(dismissKeyboard))
//        view.addGestureRecognizer(tapGesture)
        tableview.register(UINib(nibName: "AddBeatPlanTableViewCell", bundle: nil), forCellReuseIdentifier: "AddBeatPlanTableViewCell")
      //  tableview.register(UINib(nibName: "CustomerFooterView", bundle: nil), forHeaderFooterViewReuseIdentifier: "CustomerFooterView")
        saveBtn.setCorner(borderWidth: 0, borderColor: .none, cornerRadius: saveBtn.frame.height/4)
        
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        currentDate = formatter.string(from: Date())
        let formatter1 = DateFormatter()
        formatter1.dateFormat = "HH:mm a"
        currentTime = formatter1.string(from: Date())
        let firstDictionary = ["bpid": bpid,"CardCode": cardCode,"CardName": codeName,"Priority":priority,"Purpose":timing ,"Visit_Date": visitDate,"AssignedTo": salesEmployeecode,"CreatedBy": salesEmployeecode,"ApprovedBy": salesEmployeecode,"Remark":remark,"Approval_Status":"Pending","Create_Date": currentDate,"Create_Time":currentTime]
        cardsArray.append(firstDictionary)
        
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        visitDate = formatter.string(from: Date())
        let ConvertDatashow = convertDateFormat(from: visitDate)
        dateBtn.setTitle(ConvertDatashow, for: .normal)
        for index in 0..<cardsArray.count {
            cardsArray[index]["Visit_Date"] = visitDate
        }
        
        NotificationCenter.default.addObserver(self, selector: #selector(keyboardWillShow), name: UIResponder.keyboardWillShowNotification, object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(keyboardWillHide), name: UIResponder.keyboardWillHideNotification, object: nil)
    }
    @objc override func dismissKeyboard() {
        self.view.endEditing(true)
    }
    deinit {
        NotificationCenter.default.removeObserver(self)
    }

    
    @objc func keyboardWillShow(notification: Notification) {
        guard let keyboardFrame = notification.userInfo?[UIResponder.keyboardFrameEndUserInfoKey] as? CGRect else { return }
        guard let animationDuration = notification.userInfo?[UIResponder.keyboardAnimationDurationUserInfoKey] as? Double else { return }
        print(keyboardFrame.height)
        bottomConstraint.constant = keyboardFrame.height - 80

        UIView.animate(withDuration: animationDuration) {
           
            self.addView.layoutIfNeeded()
        }
    }

    @objc func keyboardWillHide(notification: Notification) {
        guard let animationDuration = notification.userInfo?[UIResponder.keyboardAnimationDurationUserInfoKey] as? Double else { return }
        bottomConstraint.constant = 0
        UIView.animate(withDuration: animationDuration) {
    
            self.addView.layoutIfNeeded()
        }
    }

    
    @IBAction func addDatebtnActn(_ sender: UIButton) {
        RPicker.selectDate(title: "Select Date", datePickerMode: .date, minDate: Date(), maxDate:  nil) { [self] (selcteDate) in
            let formatter = DateFormatter()
            formatter.dateFormat = "yyyy-MM-dd"
            self.visitDate = formatter.string(from: selcteDate)
            let convertString = convertDateFormat(from: visitDate)
            dateBtn.setTitle(convertString, for: .normal)
            for index in 0..<cardsArray.count {
                cardsArray[index]["Visit_Date"] = visitDate
            }
        }
    }
    
    @IBAction func backButtonTapped(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
    }
    @IBAction func addBtnActn(_ sender: UIButton) {
        print("Footer button tapped!")

        // Example: Add a new item and refresh the table view
        dataSource.append("New Item")
       
        let salesEmployeecode = singleton().SalesEmployeeCode
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        let currentDate = formatter.string(from: Date())
        let formatter1 = DateFormatter()
        formatter1.dateFormat = "HH:mm a"
        let currentTime = formatter1.string(from: Date())
        
        let newDictionary: [String: String] =  ["bpid": bpid,"CardCode": cardCode,"CardName": codeName,"Priority":priority,"Purpose":timing ,"Visit_Date": visitDate,"AssignedTo": salesEmployeecode,"CreatedBy": salesEmployeecode,"ApprovedBy": salesEmployeecode,"Remark":remark,"Approval_Status":"Pending","Create_Date": currentDate,"Create_Time":currentTime]
                
        cardsArray.append(newDictionary)
         tableview.reloadData()
    
    }
    @IBAction func saveBtnActn(_ sender: UIButton) {
        self.beatSaveApi(data: cardsArray)
    }
    @objc func crossBtnActn(_ sender: UIButton) {
        guard !dataSource.isEmpty else { return }
        let index = sender.tag
        guard index >= 0 && index < dataSource.count else {
            print("Invalid index: \(index). Array count: \(dataSource.count)")
            return
        }
        let lastIndex = dataSource.count - 1
        print("the sender tag is \(index)")
        dataSource.remove(at: index)
        let indexPath = IndexPath(row: index, section: 0)
        tableview.deleteRows(at: [indexPath], with: .left)
        let indexToRemove = index

        if indexToRemove < cardsArray.count {
            cardsArray.remove(at: indexToRemove)
            print(cardsArray) // Check the updated array
        }
               // Optionally, reload if removing all rows
               if dataSource.isEmpty {
                   tableview.reloadData()
               }
    }
}
extension AddBeatPlanViewController: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if dataSource.count == 0 {
            tableView.setEmptyView(image: "No_Data")
        }else{
            tableView.restore()
            return dataSource.count
        }
        return 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "AddBeatPlanTableViewCell", for: indexPath) as! AddBeatPlanTableViewCell
        cell.cardsArray = cardsArray
        cell.delegate = self
        cell.crossBtn.tag = indexPath.row
        cell.timingBtn.tag = indexPath.row
        cell.priorityBtn.tag = indexPath.row
        cell.crossBtn.addTarget(self, action: #selector(crossBtnActn), for: .touchUpInside)
        return cell
    }
}
extension AddBeatPlanViewController {
    func beatSaveApi(data: [[String: String]]) {
        

        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        let currentDate = formatter.string(from: Date())
        let formatter1 = DateFormatter()
        formatter1.dateFormat = "HH:mm a"
        let currentTime = formatter1.string(from: Date())
        print("the final cardArray is \(cardsArray)")
        let requestDic = cardsArray
//        let requestDic : [[String : Any]] = [[
//                    "bpid": bpid,
//                    "CardCode": cardCode,
//                    "CardName": cardName,
//                    "Priority": priority,
//                    "Purpose": purpose,
//                    "Visit_Date": visitDate,
//                    "AssignedTo": singleton().SalesEmployeeCode,
//                    "CereatedBy": singleton().SalesEmployeeCode,
//                    "ApprovedBy": singleton().SalesEmployeeCode,
//                    "Remark": remark,
//                    "Approval_Status": "Pending",
//                    "Create_Date": currentDate,
//                    "Create_Time": currentTime
//                          ]]
        
        self.showLoader()
        print("Req is  ==\(requestDic)")
        Debug.log("Req is  ==\(requestDic)")
        
        ServiceHelper.requestMultiParameter(requestDic, method: .post, apiName: API_creteBeatPlan, hudType: .simple) {(result, error, code) in
            
            self.hideLoader()
            
            if result == nil{  AlertController.alert(title: "", message: "Something went wrong.");return}
            
            let responseDict = result as! [String:Any]
            let responseCode = responseDict.validatedValue("status", expected: "" as AnyObject) as! String
            let responseMessagefromServer = responseDict.validatedValue("message", expected: "" as AnyObject) as! String
            if responseCode == String(200)
            {
                
                let resultsTempDict = responseDict.validatedValue("data", expected: [[:]] as AnyObject) as! [[String : Any]]
                self.navigationController?.popViewController(animated: false)
                
                Debug.log("Response  ==\(responseDict)")
            }
            else
            {
                AlertController.alert(message: responseMessagefromServer)
            }
        }
    }
}
