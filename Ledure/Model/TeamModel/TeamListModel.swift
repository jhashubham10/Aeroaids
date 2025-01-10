//
//  TeamListModel.swift
//  ledure
//
//  Created by Abhay on 07/11/24.
//

import Foundation
class TeamListModel: NSObject {
    var id = 0
    var salesEmployeeCode = ""
    var SalesEmployeeName = ""
    var EmployeeID = ""
    var firstName = ""
    var lastName = ""
    
    var Mobile = ""
    var role = ""
    var full_name = ""
    var staticreportee = [TeamListModel].self
    var reportees = [TeamListModel]()
    var isExpanded: Bool = false
    
    static func teamList(responseArray : [[String: Any]]) -> [TeamListModel]
    {
        var resultsArray = [TeamListModel]()
        
        for tempDict in responseArray
        {
            let objTemp = TeamListModel()
            
            
            objTemp.id = tempDict.validatedValue("id", expected: 0 as AnyObject) as! Int
            objTemp.salesEmployeeCode = tempDict.validatedValue("SalesEmployeeCode", expected: "" as AnyObject) as! String
            objTemp.SalesEmployeeName = tempDict.validatedValue("SalesEmployeeName", expected: "" as AnyObject) as! String
            objTemp.EmployeeID = tempDict.validatedValue("EmployeeID", expected: "" as AnyObject)  as! String
            objTemp.firstName = tempDict.validatedValue("firstName", expected: "" as AnyObject) as! String
            objTemp.lastName = tempDict.validatedValue("lastName", expected: "" as AnyObject) as! String
            objTemp.Mobile = tempDict.validatedValue("Mobile", expected: "" as AnyObject) as! String
            objTemp.role = tempDict.validatedValue("role", expected: "" as AnyObject) as! String
            
            objTemp.full_name = tempDict.validatedValue("full_name", expected: "" as AnyObject) as! String
         //   objTemp.reportees = tempDict.validatedValue("reportees", expected: [[:]] as AnyObject) as! [[String : Any]]
            let data = tempDict.validatedValue("reportees", expected: [] as AnyObject)   as! [[String : Any]]
            objTemp.reportees =  TeamListModel.teamList(responseArray: data)
            resultsArray.append(objTemp)
        }
        
        
        return resultsArray
        
    }
    
}
class TeamlistSubModel: NSObject {
    var id = ""
    var salesEmployeeCode = ""
    var SalesEmployeeName = ""
    var EmployeeID = ""
    var firstName = ""
    var lastName = ""
    
    var Mobile = ""
    var role = ""
    var full_name = ""
    var reportees = [TeamlistSubModel]()
    var isExpanded: Bool = false
    static func reportedd(responseArray : [[String: Any]])-> [TeamlistSubModel]
    {
        var resultsArray = [TeamlistSubModel]()
        
        for tempDict in responseArray
        {
            let objTemp = TeamlistSubModel()
            
            objTemp.id = tempDict.validatedValue("id", expected: "" as AnyObject) as! String
            objTemp.salesEmployeeCode = tempDict.validatedValue("salesEmployeeCode", expected: "" as AnyObject) as! String
            objTemp.SalesEmployeeName = tempDict.validatedValue("SalesEmployeeName", expected: "" as AnyObject) as! String
            objTemp.EmployeeID = tempDict.validatedValue("EmployeeID", expected: "" as AnyObject)  as! String
            objTemp.firstName = tempDict.validatedValue("firstName", expected: "" as AnyObject) as! String
            objTemp.lastName = tempDict.validatedValue("lastName", expected: "" as AnyObject) as! String
            objTemp.Mobile = tempDict.validatedValue("Mobile", expected: "" as AnyObject) as! String
            objTemp.role = tempDict.validatedValue("role", expected: "" as AnyObject) as! String
            
            objTemp.full_name = tempDict.validatedValue("full_name", expected: "" as AnyObject) as! String
            let reportede = tempDict.validatedValue("reportees", expected: [[:]] as AnyObject) as! [[String : Any]]
            
            resultsArray.append(objTemp)
        }
        
        
        return resultsArray
    }
}
