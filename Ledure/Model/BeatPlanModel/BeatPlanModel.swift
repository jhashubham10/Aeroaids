//
//  BeatPlanModel.swift
//  ledure
//
//  Created by Abhay on 13/11/24.
//

import Foundation
class BeatPlanModel: NSObject {

        var id = ""
        var cardCode = ""
        var cardName = ""
        var lat = ""
        var long = ""
        var priority = ""
        var purpose = ""
        var assignedTo = ""
        var createdBy = ""
        var approvedBy = ""
        var approvalStatus = ""
        var visitStatus = ""
        var visitDate = ""
        var arrivedTimestamp = ""
        var completedTimestamp = ""
        var arrivedLat = ""
        var arrivedLong = ""
        var arrivedImage = ""
        var completedLat = ""
        var completedLong = ""
        var completedImage = ""
        var createDate = ""
        var createTime = ""
        var updateDate = ""
        var updateTime = ""
        var remark = ""
        var phone = ""
        var bpAddressDetail = [BeatPlanSubModel]()
        var distance = ""
    
    
    static func beatPlanList(responseArray : [[String: Any]]) -> [BeatPlanModel]
    {
        var resultsArray = [BeatPlanModel]()
        
        for tempDict in responseArray
        {
            let objTemp = BeatPlanModel()
            
            
            objTemp.id = tempDict.validatedValue("id", expected: "" as AnyObject) as! String
            objTemp.cardCode = tempDict.validatedValue("CardCode", expected: "" as AnyObject) as! String
            objTemp.cardName = tempDict.validatedValue("CardName", expected: "" as AnyObject) as! String
            objTemp.lat = tempDict.validatedValue("Lat", expected: "" as AnyObject)  as! String
            objTemp.long = tempDict.validatedValue("Long", expected: "" as AnyObject) as! String
            objTemp.priority = tempDict.validatedValue("Priority", expected: "" as AnyObject) as! String
            objTemp.purpose = tempDict.validatedValue("Purpose", expected: "" as AnyObject) as! String
            objTemp.assignedTo = tempDict.validatedValue("AssignedTo", expected: "" as AnyObject) as! String
            objTemp.approvedBy = tempDict.validatedValue("ApprovedBy", expected: "" as AnyObject) as! String
            objTemp.createdBy = tempDict.validatedValue("CreatedBy", expected: "" as AnyObject) as! String
            objTemp.approvalStatus = tempDict.validatedValue("Approval_Status", expected: "" as AnyObject) as! String
            objTemp.visitStatus = tempDict.validatedValue("Visit_Status", expected: "" as AnyObject) as! String
            objTemp.visitDate = tempDict.validatedValue("Visit_Date", expected: "" as AnyObject) as! String
            objTemp.arrivedTimestamp = tempDict.validatedValue("Arrived_Timestamp", expected: "" as AnyObject) as! String
            objTemp.completedTimestamp = tempDict.validatedValue("Completed_Timestamp", expected: "" as AnyObject) as! String
            objTemp.arrivedLat = tempDict.validatedValue("Arrived_Lat", expected: "" as AnyObject) as! String
            objTemp.arrivedLong = tempDict.validatedValue("Arrived_Long", expected: "" as AnyObject) as! String
            objTemp.arrivedImage = tempDict.validatedValue("Arrived_Image", expected: "" as AnyObject) as! String
            objTemp.completedLat = tempDict.validatedValue("Completed_Lat", expected: "" as AnyObject) as! String
            objTemp.completedLong = tempDict.validatedValue("Completed_Long", expected: "" as AnyObject) as! String
            objTemp.completedImage = tempDict.validatedValue("Completed_Image", expected: "" as AnyObject) as! String
            objTemp.createDate = tempDict.validatedValue("Create_Date", expected: "" as AnyObject) as! String
            objTemp.createTime = tempDict.validatedValue("Create_Time", expected: "" as AnyObject) as! String
            objTemp.updateDate = tempDict.validatedValue("Update_Date", expected: "" as AnyObject) as! String
            objTemp.updateTime = tempDict.validatedValue("Update_Time", expected: "" as AnyObject) as! String
            objTemp.remark = tempDict.validatedValue("Remark", expected: "" as AnyObject) as! String
            let bp_address_detail = tempDict.validatedValue("bp_address_detail", expected: [[:]] as AnyObject) as! [[String:Any]]
            objTemp.bpAddressDetail = BeatPlanSubModel.beatPlanSubList(responseArray: bp_address_detail)
            objTemp.phone = tempDict.validatedValue("phone", expected: "" as AnyObject) as! String
            objTemp.distance = tempDict.validatedValue("distance", expected: "" as AnyObject) as! String
            
            resultsArray.append(objTemp)
        }
        
        
        return resultsArray
        
    }
}



class BeatPlanSubModel: NSObject {
    
                       var id = 0
                       var BPID = ""
                       var BPCode = ""
                       var AddressName = ""
                       var Street = ""
                       var Block = ""
                       var City = ""
                       var State = ""
                       var ZipCode = ""
                       var Country = ""
                       var AddressType = ""
                       var RowNum = ""
                       var U_SHPTYP = ""
                       var U_COUNTRY = ""
                       var U_STATE = ""
                       var District = ""
                       var GSTIN = ""
                       var GstType = ""
    
    static func beatPlanSubList(responseArray : [[String: Any]]) -> [BeatPlanSubModel]
    {
        var resultsArray = [BeatPlanSubModel]()
        
        for tempDict in responseArray
        {
            let objTemp = BeatPlanSubModel()
            
            objTemp.id = tempDict.validatedValue("id", expected: 0 as AnyObject) as! Int
            objTemp.BPID = tempDict.validatedValue("BPID", expected: "" as AnyObject) as! String
            objTemp.BPCode = tempDict.validatedValue("BPCode", expected: "" as AnyObject) as! String
            objTemp.AddressName = tempDict.validatedValue("AddressName", expected: "" as AnyObject)  as! String
            objTemp.Street = tempDict.validatedValue("Street", expected: "" as AnyObject) as! String
            objTemp.Block = tempDict.validatedValue("Block", expected: "" as AnyObject) as! String
            objTemp.City = tempDict.validatedValue("City", expected: "" as AnyObject) as! String
            objTemp.State = tempDict.validatedValue("State", expected: "" as AnyObject) as! String
            objTemp.ZipCode = tempDict.validatedValue("ZipCode", expected: "" as AnyObject) as! String
            objTemp.Country = tempDict.validatedValue("Country", expected: "" as AnyObject) as! String
            objTemp.AddressType = tempDict.validatedValue("AddressType", expected: "" as AnyObject) as! String
            objTemp.RowNum = tempDict.validatedValue("RowNum", expected: "" as AnyObject) as! String
            objTemp.U_SHPTYP = tempDict.validatedValue("U_SHPTYP", expected: "" as AnyObject) as! String
            objTemp.U_COUNTRY = tempDict.validatedValue("U_COUNTRY", expected: "" as AnyObject) as! String
            objTemp.U_STATE = tempDict.validatedValue("U_STATE", expected: "" as AnyObject) as! String
            objTemp.District = tempDict.validatedValue("District", expected: "" as AnyObject) as! String
            objTemp.GSTIN = tempDict.validatedValue("GSTIN", expected: "" as AnyObject) as! String
            objTemp.GstType = tempDict.validatedValue("GstType", expected: "" as AnyObject) as! String
            
            
            resultsArray.append(objTemp)
        }
        
        
        return resultsArray
        
    }
    
    
}
class DashboardModel: NSObject {
    var attendance_count =  0
    var completed_visit =  0
    var total_visit =  0
    static func dashboardPlanData(responseArray : [[String: Any]]) -> [DashboardModel]
    {
        var resultsArray = [DashboardModel]()
        
        for tempDict in responseArray
        {
            let objTemp = DashboardModel()
            objTemp.attendance_count = tempDict.validatedValue("attendance_count", expected: 0 as AnyObject) as! Int
            objTemp.completed_visit = tempDict.validatedValue("completed_visit", expected: 0 as AnyObject) as! Int
            objTemp.total_visit = tempDict.validatedValue("total_visit", expected: 0 as AnyObject) as! Int
            resultsArray.append(objTemp)
        }
        
        
        return resultsArray
        
    }
}
