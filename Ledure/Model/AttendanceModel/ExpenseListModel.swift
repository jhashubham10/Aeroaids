//
//  ExpenseListModel.swift
//  ledure
//
//  Created by Abhay on 01/11/24.
//

import Foundation
class ExpenseTypeCategory : NSObject {
    var id = ""
    var name = ""
    var status = ""
    static func expenseCategory(responseArray : [[String: Any]]) -> [ExpenseTypeCategory]
    {
        var resultsArray = [ExpenseTypeCategory]()
        
        for tempDict in responseArray
        {
            let objTemp = ExpenseTypeCategory()
            objTemp.id = tempDict.validatedValue("id", expected: "" as AnyObject) as! String
            objTemp.name = tempDict.validatedValue("name", expected: "" as AnyObject) as! String
            objTemp.status = tempDict.validatedValue("status", expected: "" as AnyObject) as! String
            resultsArray.append(objTemp)
        }
        
        
        return resultsArray
        
    }
}
class ExpenseListModel: NSObject {
    var id = 0
    var salesemployeecode = ""
    var type_of_expense = ""
    var expense_name = ""
    var from_date = ""
    var to_date = ""
    var num_person = ""
    var meal_status = ""
    var mode = ""
    var expense_amount = ""
    var latitude = ""
    var longitude = ""
    var address = ""
    var latitude2 = ""
    var longitude2 = ""
    var address2 = ""
    var hotel_name = ""
    var remarks = ""
    var createDate = ""
    var createTime = ""
    var createdBy = ""
    var updateDate = ""
    var updateTime = ""
    var updatedBy =  ""
    var approvedBy = ""
    var approval_status = ""
    var persons_name = ""
    
    var attach : [AttachmentModel] = []
    
    static func expenseList(responseArray : [[String: Any]]) -> [ExpenseListModel]
    {
        var resultsArray = [ExpenseListModel]()
        
        for tempDict in responseArray
        {
            let objTemp = ExpenseListModel()
            
            objTemp.id = tempDict.validatedValue("id", expected: 0 as AnyObject) as! Int
            objTemp.salesemployeecode = tempDict.validatedValue("salesemployeecode", expected: "" as AnyObject)  as! String
            objTemp.type_of_expense = tempDict.validatedValue("type_of_expense", expected: "" as AnyObject) as! String
            objTemp.expense_name = tempDict.validatedValue("expense_name", expected: "" as AnyObject) as! String
            objTemp.from_date = tempDict.validatedValue("from_date", expected: "" as AnyObject) as! String
            objTemp.to_date = tempDict.validatedValue("to_date", expected: "" as AnyObject) as! String
            objTemp.num_person = tempDict.validatedValue("num_person", expected: "" as AnyObject) as! String
            objTemp.meal_status = tempDict.validatedValue("meal_status", expected: "" as AnyObject) as! String
            objTemp.mode = tempDict.validatedValue("mode", expected: "" as AnyObject) as! String
            objTemp.expense_amount = tempDict.validatedValue("expense_amount", expected: "" as AnyObject) as! String
            objTemp.latitude = tempDict.validatedValue("latitude", expected: "" as AnyObject) as! String
            objTemp.longitude = tempDict.validatedValue("longitude", expected: "" as AnyObject) as! String
            objTemp.address = tempDict.validatedValue("address", expected: "" as AnyObject) as! String
            objTemp.latitude2 = tempDict.validatedValue("latitude2", expected: "" as AnyObject) as! String
            objTemp.longitude2 = tempDict.validatedValue("longitude2", expected: "" as AnyObject) as! String
            objTemp.address2 = tempDict.validatedValue("address2", expected: "" as AnyObject) as! String
            objTemp.hotel_name = tempDict.validatedValue("hotel_name", expected: "" as AnyObject) as! String
            objTemp.remarks = tempDict.validatedValue("remarks", expected: "" as AnyObject) as! String
            objTemp.createDate = tempDict.validatedValue("createDate", expected: "" as AnyObject) as! String
            objTemp.createTime = tempDict.validatedValue("createTime", expected: "" as AnyObject) as! String
            
            objTemp.createdBy = tempDict.validatedValue("createdBy", expected: "" as AnyObject) as! String
            objTemp.updateDate = tempDict.validatedValue("updateDate", expected: "" as AnyObject) as! String
            objTemp.updateTime = tempDict.validatedValue("updateTime", expected: "" as AnyObject) as! String
            objTemp.updatedBy = tempDict.validatedValue("updatedBy", expected: "" as AnyObject) as! String
            objTemp.approvedBy = tempDict.validatedValue("approvedBy", expected: "" as AnyObject) as! String
            objTemp.approval_status = tempDict.validatedValue("approval_status", expected: "" as AnyObject) as! String
            objTemp.persons_name = tempDict.validatedValue("persons_name", expected: "" as AnyObject) as! String
            let attach = tempDict.validatedValue("attach", expected: [[:]] as AnyObject) as! [[String: Any]]
            objTemp.attach = AttachmentModel.attachMent(responseArray: attach)
            resultsArray.append(objTemp)
        }
        
        
        return resultsArray
        
    }
}
class AttachmentModel : NSObject {
    var id = ""
    var File = ""
    
    static func attachMent(responseArray : [[String: Any]]) -> [AttachmentModel]
    {
        var resultsArray = [AttachmentModel]()
        
        for tempDict in responseArray
        {
            let objTemp = AttachmentModel()
            
            objTemp.id = tempDict.validatedValue("id", expected: "" as AnyObject) as! String
            objTemp.File = tempDict.validatedValue("File", expected: "" as AnyObject)  as! String
           
            resultsArray.append(objTemp)
        }
        
        
        return resultsArray
        
    }
}
class DetailModel: NSObject {

    var id = ""
    var EmployeeID = ""
    var firstName = ""
    var lastName = ""
    var SalesEmployeeName = ""
    static func detailList(responseArray : [[String: Any]]) -> [DetailModel]
    {
        var resultsArray = [DetailModel]()
        
        for tempDict in responseArray
        {
            let objTemp = DetailModel()
            
            objTemp.id = tempDict.validatedValue("id", expected: "" as AnyObject) as! String
            objTemp.EmployeeID = tempDict.validatedValue("EmployeeID", expected: "" as AnyObject)  as! String
            objTemp.firstName = tempDict.validatedValue("firstName", expected: "" as AnyObject) as! String
            objTemp.lastName = tempDict.validatedValue("lastName", expected: "" as AnyObject)  as! String
            objTemp.SalesEmployeeName = tempDict.validatedValue("SalesEmployeeName", expected: "" as AnyObject)  as! String
           
            resultsArray.append(objTemp)
        }
        
        
        return resultsArray
        
    }
}

