//
//  LeaveApprovedCancelVC.swift
//  ledure
//
//  Created by Abhay on 18/11/24.
//

import UIKit
import DropDown
protocol RefreshApiDelegate: AnyObject {
    func refreshApi()
        
}
class LeaveApprovedCancelVC: UIViewController{
    
    
    var tableDataIndex = 0
    weak var delegate: RefreshApiDelegate?
    var nav: UINavigationController?
    var leaveId : String = ""
    var leavesalesPersonId : String = ""
    var leaveData: String = "Approved"
    
    var expenseId : String = ""
    var expensesalesPersonId : String = ""
    var expenseData: String = "Approved"
    
    private let dropDown = DropDown()
    private let leaveStatus = ["Approved" ,"Rejected","Pending"]
    @IBOutlet weak var approveBtn: UIButton!
    @IBOutlet weak var pendingBtn: UIButton!
    
    override func viewDidLoad() {
        super.viewDidLoad()
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        setLocation(location: leaveData ?? "")
        approveBtn.setCorner(borderWidth: 0, borderColor: nil, cornerRadius: approveBtn.frame.height/4)
        pendingBtn.setCorner(borderWidth: 1, borderColor: AppColor.app_BlackPrimary?.cgColor, cornerRadius: pendingBtn.frame.height/4)
        
    }
    func setLocation(location: String) {
        approveBtn.setTitle("SAVE", for: .normal)
    }

    @IBAction func crossBtnAction(_ sender: Any) {
        print("dismiss btn clicked")
        self.nav?.dismiss(animated: true)
    }
    @IBAction func dropDownActn(_ sender: UIButton) {
        dropDown.anchorView = pendingBtn
        dropDown.selectionAction = { [unowned self] (index: Int, item: String) in
            leaveData = item
            expenseData = item
            pendingBtn.setTitle(item, for: .normal)
        }
        dropDown.direction = .bottom
        dropDown.selectionBackgroundColor = AppColor.app_Green ?? .green
        dropDown.selectedTextColor = .white
        dropDown.bottomOffset = CGPoint(x: 0, y:pendingBtn.frame.height)
        dropDown.dataSource = leaveStatus
        dropDown.show()
    }
    @IBAction func saveBtnActn(_ sender: UIButton) {
        if tableDataIndex == 1 {
            leaveApprovedApi()
        } else if tableDataIndex == 2 {
            expenseApproveApi()
        } else {
            print("no tabledataindex found")
        }
    }

}
extension LeaveApprovedCancelVC {
    func leaveApprovedApi() {
        
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        let currentDate = formatter.string(from: Date())
        let formatter1 = DateFormatter()
        formatter1.dateFormat = "HH:mm a"
        let currentTime = formatter1.string(from: Date())
        let requestDic = [
            
            "id": leaveId,
            "Approval_Status": leaveData,
            "SalesEmployeeCode": leavesalesPersonId,
            "Update_Date": currentDate,
            "Update_Time": currentTime
        ]  as [String : Any]
        self.showLoader()
        print(requestDic)
        Debug.log("Req is  ==\(requestDic)")
        ServiceHelper.request(requestDic, method: .post, apiName: API_leaveApprovalAPI, hudType: .simple) {(result, error, code) in
            
            self.hideLoader()
            
            if result == nil{  AlertController.alert(title: "", message: "Something went wrong.");return}
            
            let responseDict = result as! [String:Any]
            let responseCode = responseDict.validatedValue("status", expected: 0 as AnyObject) as! Int
            let responseMessagefromServer = responseDict.validatedValue("message", expected: "" as AnyObject) as! String
            if responseCode == 200
            {
                
                let resultsTempDict = responseDict.validatedValue("data", expected: [[:]] as AnyObject) as! [[String : Any]]
                self.nav?.dismiss(animated: false) {
                    NotificationCenter.default.post(name: .expenseLeaveListAPIReload, object: nil)
                }
            
                
                Debug.log("Response  ==\(responseDict)")
                
            }
            else
            {
                AlertController.alert(message: responseMessagefromServer)
            }
        }
    }
    func expenseApproveApi() {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        let currentDate = formatter.string(from: Date())
        let formatter1 = DateFormatter()
        formatter1.dateFormat = "HH:mm a"
        let currentTime = formatter1.string(from: Date())
        let requestDic = [
            
            "id": expenseId,
            "status": expenseData,
            "salesemployeecode": expensesalesPersonId,
            "updateDate": currentDate,
            "updateTime": currentTime
        ]  as [String : Any]
        self.showLoader()
        print(requestDic)
        Debug.log("Req is  ==\(requestDic)")
        ServiceHelper.request(requestDic, method: .post, apiName: API_expenseApproval, hudType: .simple) {(result, error, code) in
            
            self.hideLoader()
            
            if result == nil{  AlertController.alert(title: "", message: "Something went wrong.");return}
            
            let responseDict = result as! [String:Any]
            let responseCode = responseDict.validatedValue("status", expected: "" as AnyObject) as! String
            let responseMessagefromServer = responseDict.validatedValue("message", expected: "" as AnyObject) as! String
            if responseCode == String(200)
            {
                
                let resultsTempDict = responseDict.validatedValue("data", expected: [[:]] as AnyObject) as! [[String : Any]]
                self.nav?.dismiss(animated: false) {
                    NotificationCenter.default.post(name: .expenseLeaveListAPIReload, object: nil)
                }
                Debug.log("Response  ==\(responseDict)")
                
            }
            else
            {
                AlertController.alert(message: responseMessagefromServer)
            }
        }
    }
}
