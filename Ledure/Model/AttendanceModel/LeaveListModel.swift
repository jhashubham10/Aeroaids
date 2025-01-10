//
//  LeaveListModel.swift
//  ledure
//
//  Created by Abhay on 30/10/24.
//

import Foundation
class LeaveListModel: NSObject {
    var id = ""
    var EmployeeID = ""
    var SalesEmployeeCode = ""
    var type = ""
    var Reason = ""
    var Emp_Name = ""
    var approvalStatus = ""
    var Approval_Id = ""
    var leaveDate = ""
    var  Create_Date = ""
    var Create_Time =  ""
    var  Update_Date = ""
    var Update_Time = ""
    static func LeaveList(responseArray : [[String: Any]]) -> [LeaveListModel]
    {
        var resultsArray = [LeaveListModel]()
        
        for tempDict in responseArray
        {
            let objTemp = LeaveListModel()
            
            objTemp.id = tempDict.validatedValue("id", expected: "" as AnyObject) as! String
            objTemp.EmployeeID = tempDict.validatedValue("EmployeeID", expected: "" as AnyObject) as! String
            objTemp.SalesEmployeeCode = tempDict.validatedValue("SalesEmployeeCode", expected: "" as AnyObject)  as! String
            objTemp.type = tempDict.validatedValue("Type", expected: "" as AnyObject) as! String
            objTemp.Reason = tempDict.validatedValue("Reason", expected: "" as AnyObject) as! String
            
            objTemp.Emp_Name = tempDict.validatedValue("Emp_Name", expected: "" as AnyObject) as! String
            objTemp.approvalStatus = tempDict.validatedValue("Approval_Status", expected: "" as AnyObject) as! String
            
            objTemp.leaveDate = tempDict.validatedValue("Leave_Date", expected: "" as AnyObject) as! String
            
            objTemp.Create_Date = tempDict.validatedValue("Create_Date", expected: "" as AnyObject) as! String
            objTemp.Create_Time = tempDict.validatedValue("Create_Time", expected: "" as AnyObject) as! String
            objTemp.Update_Date = tempDict.validatedValue("Update_Date", expected: "" as AnyObject) as! String
            objTemp.Update_Time = tempDict.validatedValue("Update_Time", expected: "" as AnyObject) as! String
           
            
            resultsArray.append(objTemp)
        }
        
        
        return resultsArray
        
    }
}
