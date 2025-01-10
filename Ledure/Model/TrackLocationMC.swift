//
//  TrackLocationMC.swift
//  BridgeSales
//
//  Created by Ashutosh on 23/12/22.
//


import Foundation
import CoreMedia
class TrackLocationMC: NSObject
{
   var id = ""
    var Lat = ""
    var Long = ""
    var Address = ""
    var Emp_Id = ""
    var Emp_Name = ""
    var UpdateDate = ""
    var UpdateTime = ""
    var type = ""
    var shape = ""

    class func getLocationssList(responseArray : [[String: Any]]) -> [TrackLocationMC]
     {
         var resultsArray = [TrackLocationMC]()

         for tempDict in responseArray
         {
             let objTemp = TrackLocationMC()
             
             objTemp.id = tempDict.validatedValue("id", expected: "" as AnyObject) as! String
             objTemp.Lat = tempDict.validatedValue("Lat", expected: "" as AnyObject) as! String
             objTemp.Long = tempDict.validatedValue("Long", expected:  "" as AnyObject) as! String

             objTemp.Address = tempDict.validatedValue("Address", expected: "" as AnyObject) as! String
             objTemp.Emp_Id = tempDict.validatedValue("Emp_Id", expected: "" as AnyObject) as! String
             objTemp.Emp_Name = tempDict.validatedValue("Emp_Name", expected: "" as AnyObject) as! String
             objTemp.UpdateDate = tempDict.validatedValue("UpdateDate", expected: "" as AnyObject) as! String
             objTemp.UpdateTime = tempDict.validatedValue("UpdateTime", expected: "" as AnyObject) as! String

             objTemp.type = tempDict.validatedValue("type", expected: "" as AnyObject) as! String
             objTemp.shape = tempDict.validatedValue("shape", expected: "" as AnyObject) as! String
            
         
             resultsArray.append(objTemp)
         }


         return resultsArray

     }
   
}
 

import Foundation
import CoreMedia
class TicketsListModel: NSObject
{
   var id = ""
    var card_code = ""
    var card_name = ""
    var create_date = ""
    var create_time = ""
    var enquiry_type = ""
    var message = ""
    var status = ""
    var ticket_number = ""
    var name = ""
    var image = ""
    var descriptions = ""
    var file = ""
    var default_img_url = ""
    var file_type = ""
    var title = ""
    var doc_type = ""
    var size = ""
    var format = ""
    var thumbnail = ""
    var tags = ""
    class func getTicketsList(responseArray : [[String: Any]]) -> [TicketsListModel]
     {
         var resultsArray = [TicketsListModel]()

         for tempDict in responseArray
         {
             let objTemp = TicketsListModel()
             
             objTemp.id = tempDict.validatedValue("id", expected: "" as AnyObject) as! String
             objTemp.card_code = tempDict.validatedValue("card_code", expected: "" as AnyObject) as! String
             objTemp.card_name = tempDict.validatedValue("card_name", expected:  "" as AnyObject) as! String

             objTemp.create_date = tempDict.validatedValue("create_date", expected: "" as AnyObject) as! String
             objTemp.create_time = tempDict.validatedValue("create_time", expected: "" as AnyObject) as! String
             objTemp.enquiry_type = tempDict.validatedValue("enquiry_type", expected: "" as AnyObject) as! String
             objTemp.message = tempDict.validatedValue("message", expected: "" as AnyObject) as! String
             objTemp.status = tempDict.validatedValue("status", expected: "" as AnyObject) as! String

             objTemp.ticket_number = tempDict.validatedValue("ticket_number", expected: "" as AnyObject) as! String
             objTemp.name = tempDict.validatedValue("name", expected: "" as AnyObject) as! String
             objTemp.image = tempDict.validatedValue("image", expected: "" as AnyObject) as! String
             objTemp.descriptions = tempDict.validatedValue("description", expected: "" as AnyObject) as! String
             objTemp.file = tempDict.validatedValue("file", expected: "" as AnyObject) as! String

             objTemp.title = tempDict.validatedValue("title", expected: "" as AnyObject) as! String

             objTemp.default_img_url = tempDict.validatedValue("default_img_url", expected: "" as AnyObject) as! String
             objTemp.file_type = tempDict.validatedValue("file_type", expected: "" as AnyObject) as! String

             objTemp.doc_type = tempDict.validatedValue("doc_type", expected: "" as AnyObject) as! String
             objTemp.size = tempDict.validatedValue("size", expected: "" as AnyObject) as! String
             objTemp.format = tempDict.validatedValue("format", expected: "" as AnyObject) as! String
             objTemp.thumbnail = tempDict.validatedValue("thumbnail", expected: "" as AnyObject) as! String
             objTemp.tags = tempDict.validatedValue("tags", expected: "" as AnyObject) as! String
             
         
             resultsArray.append(objTemp)
         }


         return resultsArray

     }
   
}
