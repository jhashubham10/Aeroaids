//
//  addressModelClass.swift
//  BridgeSales
//
//  Created by Ashutosh on 24/08/22.
//

import Foundation


class addressModelClass: NSObject
{
    var id = ""
    var BPID = ""
    var AddressName = ""
    var Street = ""
    var Block = ""
    var City = ""
    var State = ""
    var ZipCode = ""
    var Country = ""
    var U_COUNTRY = ""
    var U_STATE = ""
    var AddressType = ""
    var U_Type = ""
    var RowNum = ""
    var FirstName = ""
    var InternalCode = ""
    var CardCode = ""
    var SalesEmployeeCodes = ""
    var SalesEmployeeName = ""
        
    var OrderID = ""
    var BillToBuilding = ""
    var ShipToState = ""
    var BillToCity = ""
    var ShipToCountry = ""
    var BillToZipCode = ""
    var ShipToStreet = ""
    var BillToState = ""
    var ShipToZipCode = ""
    var BillToStreet = ""
    var ShipToBuilding = ""
    var ShipToCity = ""
    var BillToCountry = ""
    var U_SCOUNTRY = ""
    var U_SSTATE = ""
    var U_SHPTYPB = ""
    var U_BSTATE = ""
    var U_BCOUNTRY = ""
    var U_SHPTYPS = ""
    
    var MobilePhone = ""
    var E_Mail = ""
    class func addressDetailsDataArray(responseArray : [[String: Any]]) -> [addressModelClass]
     {
         var resultsArray = [addressModelClass]()

         for tempDict in responseArray
         {
             let objTemp = addressModelClass()
             
             objTemp.AddressName = tempDict.validatedValue("AddressName", expected: "" as AnyObject) as! String
             objTemp.id = tempDict.validatedValue("id", expected: "" as AnyObject) as! String
             objTemp.Street = tempDict.validatedValue("Street", expected:  "" as AnyObject) as! String
             objTemp.Block = tempDict.validatedValue("Block", expected: "" as AnyObject) as! String
             objTemp.City = tempDict.validatedValue("City", expected: "" as AnyObject) as! String
             objTemp.State = tempDict.validatedValue("State", expected: "" as AnyObject) as! String
             objTemp.ZipCode = tempDict.validatedValue("ZipCode", expected: "" as AnyObject) as! String
             objTemp.Country = tempDict.validatedValue("Country", expected: "" as AnyObject) as! String
             objTemp.AddressType = tempDict.validatedValue("AddressType", expected: "" as AnyObject) as! String
             objTemp.U_COUNTRY = tempDict.validatedValue("U_COUNTRY", expected: "" as AnyObject) as! String
             objTemp.U_STATE = tempDict.validatedValue("U_STATE", expected: "" as AnyObject) as! String
             objTemp.BPID = tempDict.validatedValue("BPID", expected: "" as AnyObject) as! String
             objTemp.RowNum = tempDict.validatedValue("RowNum", expected: "" as AnyObject) as! String

             objTemp.OrderID = tempDict.validatedValue("OrderID", expected: "" as AnyObject) as! String
             objTemp.BillToBuilding = tempDict.validatedValue("BillToBuilding", expected: "" as AnyObject) as! String
             objTemp.ShipToState = tempDict.validatedValue("ShipToState", expected: "" as AnyObject) as! String
             objTemp.BillToCity = tempDict.validatedValue("BillToCity", expected: "" as AnyObject) as! String
             objTemp.ShipToCountry = tempDict.validatedValue("ShipToCountry", expected: "" as AnyObject) as! String
             objTemp.BillToZipCode = tempDict.validatedValue("BillToZipCode", expected: "" as AnyObject) as! String
             objTemp.ShipToStreet = tempDict.validatedValue("ShipToStreet", expected: "" as AnyObject) as! String
             objTemp.BillToState = tempDict.validatedValue("BillToState", expected: "" as AnyObject) as! String
             objTemp.ShipToZipCode = tempDict.validatedValue("ShipToZipCode", expected: "" as AnyObject) as! String
             objTemp.BillToStreet = tempDict.validatedValue("BillToStreet", expected: "" as AnyObject) as! String
             objTemp.ShipToBuilding = tempDict.validatedValue("ShipToBuilding", expected: "" as AnyObject) as! String
             objTemp.ShipToCity = tempDict.validatedValue("ShipToCity", expected: "" as AnyObject) as! String
             
             objTemp.BillToCountry = tempDict.validatedValue("BillToCountry", expected: "" as AnyObject) as! String
             objTemp.U_SCOUNTRY = tempDict.validatedValue("U_SCOUNTRY", expected: "" as AnyObject) as! String
             objTemp.U_SSTATE = tempDict.validatedValue("U_SSTATE", expected: "" as AnyObject) as! String
             objTemp.U_SHPTYPB = tempDict.validatedValue("U_SHPTYPB", expected: "" as AnyObject) as! String
             objTemp.U_BSTATE = tempDict.validatedValue("U_BSTATE", expected: "" as AnyObject) as! String
             objTemp.U_BCOUNTRY = tempDict.validatedValue("U_BCOUNTRY", expected: "" as AnyObject) as! String
             objTemp.U_SHPTYPS = tempDict.validatedValue("U_SHPTYPS", expected: "" as AnyObject) as! String

             resultsArray.append(objTemp)
         }
         return resultsArray

     }
    
    class func u_TypeDataArray(responseArray : [[String: Any]]) -> [addressModelClass]
     {
         var resultsArray = [addressModelClass]()

         for tempDict in responseArray
         {
             let objTemp = addressModelClass()
             
             objTemp.U_Type = tempDict.validatedValue("Type", expected: "" as AnyObject) as! String
             objTemp.id = tempDict.validatedValue("id", expected: "" as AnyObject) as! String
            

             resultsArray.append(objTemp)
         }
         return resultsArray

     }
    
    class func contactEmployeeDataArray(responseArray : [[String: Any]]) -> [addressModelClass]
     {
         var resultsArray = [addressModelClass]()

         for tempDict in responseArray
         {
             let objTemp = addressModelClass()
             
             objTemp.FirstName = tempDict.validatedValue("FirstName", expected: "" as AnyObject) as! String
             objTemp.id = tempDict.validatedValue("id", expected: "" as AnyObject) as! String
             objTemp.InternalCode = tempDict.validatedValue("InternalCode", expected: "" as AnyObject) as! String
             objTemp.CardCode = tempDict.validatedValue("CardCode", expected: "" as AnyObject) as! String
             objTemp.MobilePhone = tempDict.validatedValue("MobilePhone", expected: "" as AnyObject) as! String
             objTemp.E_Mail = tempDict.validatedValue("E_Mail", expected: "" as AnyObject) as! String

             resultsArray.append(objTemp)
         }
         return resultsArray

     }
    class func salesPersonCodeDataArray(responseArray : [[String: Any]]) -> [addressModelClass]
     {
         var resultsArray = [addressModelClass]()

         for tempDict in responseArray
         {
             let objTemp = addressModelClass()
             
             objTemp.id = tempDict.validatedValue("id", expected: "" as AnyObject) as! String
             objTemp.SalesEmployeeCodes = tempDict.validatedValue("SalesEmployeeCode", expected: "" as AnyObject) as! String
             objTemp.SalesEmployeeName = tempDict.validatedValue("SalesEmployeeName", expected: "" as AnyObject) as! String
             
             resultsArray.append(objTemp)
         }
         return resultsArray

     }
}
