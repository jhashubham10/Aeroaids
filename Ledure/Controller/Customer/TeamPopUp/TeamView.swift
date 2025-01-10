//
//  TeamView.swift
//  BridgeSales
//
//  Created by Vijay on 18/08/21.
//

import Foundation
import UIKit
protocol TeamViewViewDelegate {
    func getName(_ name : String)
}
struct Team: Codable {
    var id: Int
    let companyID, salesEmployeeCode, salesEmployeeName, employeeID: String
    let userName, password, firstName, middleName: String
    let lastName, email, mobile: String
    var role : String
    let position, branch, active, passwordUpdatedOn: String
    let lastLoginOn, logedIn, reportingTo, timestamp: String

    enum CodingKeys: String, CodingKey {
        case id, companyID
        case salesEmployeeCode = "SalesEmployeeCode"
        case salesEmployeeName = "SalesEmployeeName"
        case employeeID = "EmployeeID"
        case userName, password, firstName, middleName, lastName
        case email = "Email"
        case mobile = "Mobile"
        case role, position, branch
        case active = "Active"
        case passwordUpdatedOn, lastLoginOn, logedIn, reportingTo, timestamp
    }
}

class TeamView: UIView {
    @IBOutlet weak var tableView: UITableView!
    var tapdelegate:TeamViewViewDelegate?
    var teamList = [Team]()
    
    override func awakeFromNib() {
        super.awakeFromNib()
//        self.requestForteam()
        self.tableView.delegate = self
        self.tableView.dataSource =  self
        self.tableView.register(UINib(nibName: "TeamTblViewCell", bundle: nil), forCellReuseIdentifier:"TeamTblViewCell")

    }
    
    @IBAction func btnCross(_ sender: Any) {
        singleton().HBRectView.removeSubviewFromParentWidnow()
    }
    
    
}
extension TeamView:UITableViewDelegate,UITableViewDataSource{
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return teamList.count 
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "TeamTblViewCell", for: indexPath) as! TeamTblViewCell
        cell.lblName.text = teamList[indexPath.row].salesEmployeeName
        cell.btnonClick.tag = indexPath.row
        cell.btnonClick.addTarget(self, action: #selector(onClickCell(_:)), for: .touchUpInside)
        return cell
    }
    
    @objc func onClickCell(_ sender : UIButton) {
        let data = teamList[sender.tag]
     //   singleton().logindtasunil?.salesEmployeeCode = data.salesEmployeeCode
        singleton().salesEmpName = data.salesEmployeeName
      //  singleton().logindtasunil?.role = data.role
      //  singleton().logindtasunil?.id = data.id
        self.tapdelegate?.getName(data.salesEmployeeName)
        singleton().HBRectView.removeSubviewFromParentWidnow()
    }
}
