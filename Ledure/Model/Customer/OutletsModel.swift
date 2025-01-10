//
//  OutletsModel.swift
//  ledure
//
//  Created by Abhay on 30/11/24.
//

import Foundation
class OutletsModel: NSObject {
                var id = 0
                var SalesEmployeeCode = ""
                var CardCode = ""
                var CardName =  ""
                var Title =  ""
                var Remark = ""
                var Create_Date = ""
                var Create_Time = ""
    var Attach = [AttachmentModel]()
    
    
    static func bpPlanMarkStatus(responseArray : [[String: Any]]) -> [OutletsModel]
    {
        var resultsArray = [OutletsModel]()
        
        for tempDict in responseArray
        {
            let objTemp = OutletsModel()
            
            
            objTemp.id = tempDict.validatedValue("id", expected: 0 as AnyObject) as! Int
            objTemp.CardCode = tempDict.validatedValue("CardCode", expected: "" as AnyObject) as! String
            objTemp.CardName = tempDict.validatedValue("CardName", expected: "" as AnyObject) as! String
            objTemp.Remark = tempDict.validatedValue("Remark", expected: "" as AnyObject) as! String
            objTemp.SalesEmployeeCode = tempDict.validatedValue("SalesEmployeeCode", expected: "" as AnyObject) as! String
            objTemp.Title = tempDict.validatedValue("Title", expected: "" as AnyObject) as! String
            objTemp.Create_Date = tempDict.validatedValue("Create_Date", expected: "" as AnyObject) as! String
            objTemp.Create_Time = tempDict.validatedValue("Create_Time", expected: "" as AnyObject) as! String
            
            let attachData = tempDict.validatedValue("Attach", expected: [[:]] as AnyObject) as! [[String: Any]]
            objTemp.Attach  = AttachmentModel.attachMent(responseArray: attachData)
            
            
            resultsArray.append(objTemp)
        }
        
        
        return resultsArray
        
    }
    
    
}
