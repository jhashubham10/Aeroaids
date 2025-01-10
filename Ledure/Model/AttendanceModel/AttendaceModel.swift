//
//  AttendaceModel.swift
//  ledure
//
//  Created by Abhay on 29/10/24.
//

import Foundation
struct AttendanceListModel: Codable {
    let message: String
    let status: Int
    let data: [AttendanceSubModel]
}

// MARK: - Datum
struct AttendanceSubModel: Codable {
    let id: Int
    let createDate, createTime: String
    let totalHour: Int
    let checkInLat, checkInLong, checkInImage, checkInAddress: String
    let updateDate, updateTime, checkOutLat, checkOutLong: String
    let checkOutAddress, checkOutImage, salesEmployeeCode: String
    init(id: Int, createDate: String, createTime: String, totalHour: Int, checkInLat: String, checkInLong: String, checkInImage: String, checkInAddress: String, updateDate: String, updateTime: String, checkOutLat: String, checkOutLong: String, checkOutAddress: String, checkOutImage: String, salesEmployeeCode: String) {
        self.id = id
        self.createDate = createDate
        self.createTime = createTime
        self.totalHour = totalHour
        self.checkInLat = checkInLat
        self.checkInLong = checkInLong
        self.checkInImage = checkInImage
        self.checkInAddress = checkInAddress
        self.updateDate = updateDate
        self.updateTime = updateTime
        self.checkOutLat = checkOutLat
        self.checkOutLong = checkOutLong
        self.checkOutAddress = checkOutAddress
        self.checkOutImage = checkOutImage
        self.salesEmployeeCode = salesEmployeeCode
    }
 
    
    enum CodingKeys: String, CodingKey {
        case id
        case createDate = "Create_Date"
        case createTime = "Create_Time"
        case totalHour = "Total_Hour"
        case checkInLat = "CheckIn_Lat"
        case checkInLong = "CheckIn_Long"
        case checkInImage = "CheckIn_Image"
        case checkInAddress = "CheckIn_Address"
        case updateDate = "Update_Date"
        case updateTime = "Update_Time"
        case checkOutLat = "CheckOut_Lat"
        case checkOutLong = "CheckOut_Long"
        case checkOutAddress = "CheckOut_Address"
        case checkOutImage = "CheckOut_Image"
        case salesEmployeeCode = "SalesEmployeeCode"
    }
}
class AttendanceSubModelListing: NSObject {
    var id = ""
    var createDate = ""
    var createTime = ""
    var totalHour = ""
    var total_Hour = ""
    var checkInLat = ""
    var checkInLong = ""
    var checkInImage = ""
    var checkInAddress = ""
    var updateDate = ""
    var updateTime = ""
    var checkOutLat = ""
    var checkOutLong = ""
    var checkOutAddress = ""
    var checkOutImage = ""
    var salesEmployeeCode = ""
    static func AttendanceList(responseArray : [[String: Any]]) -> [AttendanceSubModelListing]
    {
        var resultsArray = [AttendanceSubModelListing]()
        
        for tempDict in responseArray
        {
            let objTemp = AttendanceSubModelListing()
            
            
            objTemp.id = tempDict.validatedValue("id", expected: "" as AnyObject) as! String
            objTemp.createDate = tempDict.validatedValue("Create_Date", expected: "" as AnyObject) as! String
            objTemp.createTime = tempDict.validatedValue("Create_Time", expected: "" as AnyObject) as! String
            objTemp.totalHour = tempDict.validatedValue("Total_Hour", expected: "" as AnyObject)  as! String
            objTemp.total_Hour = tempDict.validatedValue("total_hour", expected: "" as AnyObject)  as! String
            objTemp.createTime = tempDict.validatedValue("Create_Time", expected: "" as AnyObject) as! String
            objTemp.checkInLat = tempDict.validatedValue("CheckIn_Lat", expected: "" as AnyObject) as! String
            objTemp.checkInLong = tempDict.validatedValue("CheckIn_Long", expected: "" as AnyObject) as! String
            objTemp.checkInImage = tempDict.validatedValue("CheckIn_Image", expected: "" as AnyObject) as! String
            
            objTemp.checkInAddress = tempDict.validatedValue("CheckIn_Address", expected: "" as AnyObject) as! String
            
            objTemp.updateDate = tempDict.validatedValue("Update_Date", expected: "" as AnyObject) as! String
            objTemp.updateTime = tempDict.validatedValue("Update_Time", expected: "" as AnyObject) as! String
            objTemp.checkOutLat = tempDict.validatedValue("CheckOut_Lat", expected: "" as AnyObject) as! String
            objTemp.checkOutLong = tempDict.validatedValue("CheckOut_Long", expected: "" as AnyObject) as! String
            objTemp.checkOutAddress = tempDict.validatedValue("CheckOut_Address", expected: "" as AnyObject) as! String
            objTemp.checkOutImage = tempDict.validatedValue("CheckOut_Image", expected: "" as AnyObject) as! String
            objTemp.salesEmployeeCode = tempDict.validatedValue("SalesEmployeeCode", expected: "" as AnyObject) as! String
           
            
            resultsArray.append(objTemp)
        }
        
        
        return resultsArray
        
    }
}
class AttachData: NSObject
{
   
    var File = ""
    var id = ""
    
    class func AttachmentData(responseArray : [[String: Any]]) -> [AttachData]
     {
         var resultsArray = [AttachData]()

         for tempDict in responseArray
         {
             let objTemp = AttachData()
             
             objTemp.id = tempDict.validatedValue("id", expected: "" as AnyObject) as! String
           
             objTemp.File = tempDict.validatedValue("File", expected: "" as AnyObject) as! String

             resultsArray.append(objTemp)
         }
         return resultsArray

     }
   
}
