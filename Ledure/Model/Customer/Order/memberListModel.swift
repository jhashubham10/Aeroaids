//
//  memberListModel.swift
//  BridgeSales
//
//  Created by Archit Sharma on 27/07/22.
//


import Foundation
import CoreMedia
class memberListModel: NSObject
{
   
    var id = ""
    var Name = ""
    var Phone = ""
    var Email = ""
    var CampSetId = ""
    
    //ItemsDetils
    var OrderId = ""
    var UnitPirce = ""
    var SoldDate = ""
    var TotalQty = ""
    
    class func campaignDetailsDataArray(responseArray : [[String: Any]]) -> [memberListModel]
     {
         var resultsArray = [memberListModel]()

         for tempDict in responseArray
         {
             let objTemp = memberListModel()
             
             objTemp.id = tempDict.validatedValue("id", expected: "" as AnyObject) as! String
             objTemp.Name = tempDict.validatedValue("Name", expected: "" as AnyObject) as! String
             objTemp.Phone = tempDict.validatedValue("Phone", expected:  "" as AnyObject) as! String
             objTemp.Email = tempDict.validatedValue("Email", expected: "" as AnyObject) as! String
             objTemp.CampSetId = tempDict.validatedValue("CampSetId", expected: "" as AnyObject) as! String

             
             objTemp.OrderId = tempDict.validatedValue("OrderId", expected: "" as AnyObject) as! String
             objTemp.UnitPirce = tempDict.validatedValue("UnitPirce", expected: "" as AnyObject) as! String
             objTemp.SoldDate = tempDict.validatedValue("SoldDate", expected: "" as AnyObject) as! String
             objTemp.TotalQty = tempDict.validatedValue("TotalQty", expected: "" as AnyObject) as! String

             resultsArray.append(objTemp)
         }


         return resultsArray

     }
   
}
