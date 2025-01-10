//
//  NotesModel.swift
//  ledure
//
//  Created by Abhay on 27/11/24.
//

import Foundation
class NotesModel: NSObject {
    
                var  id =  0
                var  BeatPlan_id = ""
                var  CardCode =  ""
                var  CardName =  ""
                var  Title =  ""
                var  Remark =  ""
                var  CreatedBy =  ""
                var  Create_Date =  ""
                var  Create_Time =  ""
                var  Update_Date =  ""
                var  Update_Time =  ""
    var  Attach : [AttachmentModel] = []
    
    static func companyProfile(responseArray : [[String: Any]]) -> [NotesModel]
    {
        var resultsArray = [NotesModel]()
        
        for tempDict in responseArray
        {
            let objTemp = NotesModel()
            
            objTemp.id = tempDict.validatedValue("id", expected: 0 as AnyObject) as! Int
            objTemp.BeatPlan_id = tempDict.validatedValue("BeatPlan_id", expected: "" as AnyObject) as! String
            objTemp.CardCode = tempDict.validatedValue("CardCode", expected: "" as AnyObject) as! String
            objTemp.CardName = tempDict.validatedValue("CardName", expected: "" as AnyObject)  as! String
            objTemp.Title = tempDict.validatedValue("Title", expected: "" as AnyObject) as! String
            objTemp.Remark = tempDict.validatedValue("Remark", expected: "" as AnyObject) as! String
            objTemp.CreatedBy = tempDict.validatedValue("CreatedBy", expected: "" as AnyObject) as! String
            objTemp.Create_Date = tempDict.validatedValue("Create_Date", expected: "" as AnyObject) as! String
            objTemp.Create_Time = tempDict.validatedValue("Create_Time", expected: "" as AnyObject) as! String
            objTemp.Update_Date = tempDict.validatedValue("Update_Date", expected: "" as AnyObject) as! String
            objTemp.Update_Time = tempDict.validatedValue("Update_Time", expected: "" as AnyObject) as! String
            
            let attach = tempDict.validatedValue("Attach", expected: [[:]] as AnyObject) as! [[String: Any]]
            objTemp.Attach = AttachmentModel.attachMent(responseArray: attach)
            resultsArray.append(objTemp)
        }
        
        
        return resultsArray
        
    }
}
