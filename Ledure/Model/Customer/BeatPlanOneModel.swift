//
//  BeatPlanOneModel.swift
//  ledure
//
//  Created by Abhay on 29/11/24.
//

import Foundation
class BeatPlanOneModel: NSObject {
                var id =  62
                var CardCode =  ""
                var CardName =  ""
                var Lat =  ""
                var Long =  ""
                var Priority =  ""
                var Purpose =  ""
                var AssignedTo =  ""
                var CreatedBy =  ""
                var ApprovedBy =  ""
                var Approval_Status =  ""
                var Visit_Status =  ""
                var Visit_Date =  ""
                var Arrived_Timestamp =  ""
                var Completed_Timestamp =  ""
                var Arrived_Lat =  ""
                var Arrived_Long =  ""
                var Arrived_Image =  ""
                var Completed_Lat =  ""
                var Completed_Long =  ""
                var Completed_Image =  ""
                var Create_Date =  ""
                var Create_Time =  ""
                var Update_Date =  ""
                var Update_Time =  ""
                var Remark =  ""
    
    
    static func bpPlanMarkStatus(responseArray : [[String: Any]]) -> [BeatPlanOneModel]
    {
        var resultsArray = [BeatPlanOneModel]()
        
        for tempDict in responseArray
        {
            let objTemp = BeatPlanOneModel()
            
            
            objTemp.id = tempDict.validatedValue("id", expected: 0 as AnyObject) as! Int
            objTemp.CardCode = tempDict.validatedValue("CardCode", expected: "" as AnyObject) as! String
            objTemp.CardName = tempDict.validatedValue("CardName", expected: "" as AnyObject) as! String
            objTemp.Lat = tempDict.validatedValue("Lat", expected: "" as AnyObject)  as! String
            objTemp.Long = tempDict.validatedValue("Long", expected: "" as AnyObject) as! String
            objTemp.Priority = tempDict.validatedValue("Priority", expected: "" as AnyObject) as! String
            objTemp.Purpose = tempDict.validatedValue("Purpose", expected: "" as AnyObject) as! String
            objTemp.AssignedTo = tempDict.validatedValue("AssignedTo", expected: "" as AnyObject) as! String
            objTemp.CreatedBy = tempDict.validatedValue("CreatedBy", expected: "" as AnyObject) as! String
            objTemp.ApprovedBy = tempDict.validatedValue("ApprovedBy", expected: "" as AnyObject) as! String
            objTemp.Approval_Status = tempDict.validatedValue("Approval_Status", expected: "" as AnyObject) as! String
            objTemp.Visit_Status = tempDict.validatedValue("Visit_Status", expected: "" as AnyObject) as! String
            objTemp.Visit_Date = tempDict.validatedValue("Visit_Date", expected: "" as AnyObject) as! String
            objTemp.Arrived_Timestamp = tempDict.validatedValue("Arrived_Timestamp", expected: "" as AnyObject) as! String
            objTemp.Completed_Timestamp = tempDict.validatedValue("Completed_Timestamp", expected: "" as AnyObject) as! String
            objTemp.Arrived_Lat = tempDict.validatedValue("Arrived_Lat", expected: "" as AnyObject) as! String
            objTemp.Arrived_Long = tempDict.validatedValue("Arrived_Long", expected: "" as AnyObject) as! String
            objTemp.Arrived_Image = tempDict.validatedValue("Arrived_Image", expected: "" as AnyObject) as! String
            objTemp.Completed_Lat = tempDict.validatedValue("Completed_Lat", expected: "" as AnyObject) as! String
            objTemp.Completed_Long = tempDict.validatedValue("Completed_Long", expected: "" as AnyObject) as! String
            objTemp.Completed_Image = tempDict.validatedValue("Completed_Image", expected: "" as AnyObject) as! String
            objTemp.Create_Date = tempDict.validatedValue("Create_Date", expected: "" as AnyObject) as! String
            objTemp.Create_Time = tempDict.validatedValue("Create_Time", expected: "" as AnyObject) as! String
            objTemp.Update_Date = tempDict.validatedValue("Update_Date", expected: "" as AnyObject) as! String
            objTemp.Update_Time = tempDict.validatedValue("Update_Time", expected: "" as AnyObject) as! String
            objTemp.Remark = tempDict.validatedValue("Remark", expected: "" as AnyObject) as! String
            
            resultsArray.append(objTemp)
        }
        
        
        return resultsArray
        
    }
}
