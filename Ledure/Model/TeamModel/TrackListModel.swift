//
//  TrackListModel.swift
//  ledure
//
//  Created by Abhay on 07/11/24.
//

import Foundation
class TrackListModel: NSObject {
    
    var id = ""
    var salesEmployeeCode = ""
    var Latitude = ""
    var Longitude = ""
    var Address = ""
    var Distance = ""
    var Create_Date = ""
    var Create_Time = ""
    var app_type = ""
    
    
    static func teamList(responseArray : [[String: Any]]) -> [TrackListModel]
    {
        var resultsArray = [TrackListModel]()
        
        for tempDict in responseArray
        {
            let objTemp = TrackListModel()
            
            
            objTemp.id = tempDict.validatedValue("id", expected: "" as AnyObject) as! String
            objTemp.salesEmployeeCode = tempDict.validatedValue("SalesEmployeeCode", expected: "" as AnyObject) as! String
            objTemp.Latitude = tempDict.validatedValue("Latitude", expected: "" as AnyObject) as! String
            objTemp.Longitude = tempDict.validatedValue("Longitude", expected: "" as AnyObject)  as! String
            objTemp.Address = tempDict.validatedValue("Address", expected: "" as AnyObject) as! String
            objTemp.Distance = tempDict.validatedValue("Distance", expected: "" as AnyObject) as! String
            objTemp.Create_Date = tempDict.validatedValue("Create_Date", expected: "" as AnyObject) as! String
            objTemp.Create_Time = tempDict.validatedValue("Create_Time", expected: "" as AnyObject) as! String
            
            objTemp.app_type = tempDict.validatedValue("app_type", expected: "" as AnyObject) as! String
            resultsArray.append(objTemp)
        }
        
        
        return resultsArray
        
    }
    
}
