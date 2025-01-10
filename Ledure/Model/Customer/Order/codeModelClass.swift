//
//  codeModelClass.swift
//  BridgeSales
//
//  Created by Ashutosh on 24/11/22.
//

import Foundation
class DocumentLineModel: NSObject
{
    var id = ""
    var LineNum = ""
    var OrderID = ""
    var Quantity = ""
    var UnitPrice = ""
    var DiscountPercent = ""
    var ItemDescription = ""
    var ItemCode = ""
    var TaxCode = ""
    var U_FGITEM = ""
    var CostingCode2 = ""
    var ProjectCode = ""
    var FreeText = ""
    var Tap_Qty = ""
    var Tap_Type = ""
    var Ht_Capacity = ""
    var Ct_Capacity = ""
    var At_Capacity = ""
    var Pro_Capacity = ""
    var Machine_Dimension = ""
    var Machine_Colour = ""
    var Type_of_Machine = ""
    var Machine_Body_Material = ""
    var UV_Germ = ""
    var Sales_Type = ""
    var Special_Remark = ""
    var Tax = ""
    var UomNo = ""
    var PriceType = ""
    var QuotationID = ""
    class func documentLinesDataArray(responseArray : [[String: Any]]) -> [DocumentLineModel]
     {
         var resultsArray = [DocumentLineModel]()

         for tempDict in responseArray
         {
             let objTemp = DocumentLineModel()
             
             objTemp.id = tempDict.validatedValue("id", expected: "" as AnyObject) as! String
             objTemp.LineNum = tempDict.validatedValue("LineNum", expected: "" as AnyObject) as! String
             objTemp.OrderID = tempDict.validatedValue("OrderID", expected:  "" as AnyObject) as! String
             objTemp.Quantity = tempDict.validatedValue("Quantity", expected: "" as AnyObject) as! String
             objTemp.UnitPrice = tempDict.validatedValue("UnitPrice", expected: "" as AnyObject) as! String
           
             objTemp.PriceType = tempDict.validatedValue("PriceType", expected: "" as AnyObject) as! String             
             objTemp.DiscountPercent = tempDict.validatedValue("DiscountPercent", expected: "" as AnyObject) as! String
             objTemp.ItemDescription = tempDict.validatedValue("ItemDescription", expected: "" as AnyObject) as! String
             objTemp.ItemCode = tempDict.validatedValue("ItemCode", expected: "" as AnyObject) as! String
             objTemp.TaxCode = tempDict.validatedValue("TaxCode", expected: "" as AnyObject) as! String
             objTemp.U_FGITEM = tempDict.validatedValue("U_FGITEM", expected: "" as AnyObject) as! String
             objTemp.CostingCode2 = tempDict.validatedValue("CostingCode2", expected: "" as AnyObject) as! String
             objTemp.ProjectCode = tempDict.validatedValue("ProjectCode", expected: "" as AnyObject) as! String
             objTemp.FreeText = tempDict.validatedValue("FreeText", expected: "" as AnyObject) as! String
             objTemp.Tap_Qty = tempDict.validatedValue("Tap_Qty", expected: "" as AnyObject) as! String
             objTemp.Tap_Type = tempDict.validatedValue("Tap_Type", expected: "" as AnyObject) as! String
             objTemp.Ht_Capacity = tempDict.validatedValue("Ht_Capacity", expected: "" as AnyObject) as! String

             objTemp.Ct_Capacity = tempDict.validatedValue("Ct_Capacity", expected: "" as AnyObject) as! String
             objTemp.At_Capacity = tempDict.validatedValue("At_Capacity", expected: "" as AnyObject) as! String
             objTemp.Pro_Capacity = tempDict.validatedValue("Pro_Capacity", expected: "" as AnyObject) as! String
             objTemp.Machine_Dimension = tempDict.validatedValue("Machine_Dimension", expected: "" as AnyObject) as! String
             objTemp.Machine_Colour = tempDict.validatedValue("Machine_Colour", expected: "" as AnyObject) as! String
             objTemp.Type_of_Machine = tempDict.validatedValue("Type_of_Machine", expected: "" as AnyObject) as! String
             objTemp.Machine_Body_Material = tempDict.validatedValue("Machine_Body_Material", expected: "" as AnyObject) as! String
             objTemp.UV_Germ = tempDict.validatedValue("UV_Germ", expected: "" as AnyObject) as! String
             objTemp.Sales_Type = tempDict.validatedValue("Sales_Type", expected: "" as AnyObject) as! String
             objTemp.Special_Remark = tempDict.validatedValue("Special_Remark", expected: "" as AnyObject) as! String
             objTemp.Tax = tempDict.validatedValue("Tax", expected: "" as AnyObject) as! String
             objTemp.UomNo = tempDict.validatedValue("UomNo", expected: "" as AnyObject) as! String

             objTemp.QuotationID = tempDict.validatedValue("QuotationID", expected: "" as AnyObject) as! String

             
             resultsArray.append(objTemp)
         }


         return resultsArray

     }
   
}
class SalesPersonCodeModel: NSObject
{
   
    var SalesEmployeeCode = ""
    var SalesEmployeeName = ""
    var EmployeeID = ""
    var lastName = ""
    
    class func SalesEmployeeDataArray(responseArray : [[String: Any]]) -> [SalesPersonCodeModel]
     {
         var resultsArray = [SalesPersonCodeModel]()

         for tempDict in responseArray
         {
             let objTemp = SalesPersonCodeModel()
             
             objTemp.SalesEmployeeCode = tempDict.validatedValue("SalesEmployeeCode", expected: "" as AnyObject) as! String
             objTemp.SalesEmployeeName = tempDict.validatedValue("SalesEmployeeName", expected: "" as AnyObject) as! String
             objTemp.EmployeeID = tempDict.validatedValue("EmployeeID", expected:  "" as AnyObject) as! String
             objTemp.lastName = tempDict.validatedValue("lastName", expected: "" as AnyObject) as! String
             
             resultsArray.append(objTemp)
         }


         return resultsArray

     }
   
}

class ContactPersonCodeModel: NSObject
{
   
    var id = ""
    var Title = ""
    var FirstName = ""
    var MiddleName = ""
    var LastName = ""
    var Position = ""
    var Address = ""
    var MobilePhone = ""
    var Fax = ""
    var E_Mail = ""
    
    class func ContactPersonDataArray(responseArray : [[String: Any]]) -> [ContactPersonCodeModel]
     {
         var resultsArray = [ContactPersonCodeModel]()

         for tempDict in responseArray
         {
             let objTemp = ContactPersonCodeModel()
             
             objTemp.id = tempDict.validatedValue("id", expected: "" as AnyObject) as! String
             objTemp.Title = tempDict.validatedValue("Title", expected: "" as AnyObject) as! String
             objTemp.FirstName = tempDict.validatedValue("FirstName", expected:  "" as AnyObject) as! String
             objTemp.MiddleName = tempDict.validatedValue("MiddleName", expected: "" as AnyObject) as! String
             objTemp.Position = tempDict.validatedValue("Position", expected: "" as AnyObject) as! String
             objTemp.Address = tempDict.validatedValue("Address", expected: "" as AnyObject) as! String
             objTemp.MobilePhone = tempDict.validatedValue("MobilePhone", expected: "" as AnyObject) as! String
             objTemp.E_Mail = tempDict.validatedValue("E_Mail", expected: "" as AnyObject) as! String

             
             resultsArray.append(objTemp)
         }


         return resultsArray

     }
   
}

class OppItemsModel: NSObject
{
   
    var id = ""
    var LineNum = ""
    var OppID = ""
    var Quantity = ""
    var UnitPrice = ""
    var DiscountPercent = ""
    var ItemCode = ""
    var ItemDescription = ""
    var TaxCode = ""
    var U_FGITEM = ""
    var CostingCode2 = ""
    var ProjectCode = ""
    var FreeText = ""
    var Tax = ""
    var UomNo = ""
    var QuotationID = ""
    class func OppItemsModelDataArray(responseArray : [[String: Any]]) -> [OppItemsModel]
     {
         var resultsArray = [OppItemsModel]()

         for tempDict in responseArray
         {
             let objTemp = OppItemsModel()
             
             objTemp.id = tempDict.validatedValue("id", expected: "" as AnyObject) as! String
             objTemp.LineNum = tempDict.validatedValue("LineNum", expected: "" as AnyObject) as! String
             objTemp.OppID = tempDict.validatedValue("OppID", expected:  "" as AnyObject) as! String
             objTemp.Quantity = tempDict.validatedValue("Quantity", expected: "" as AnyObject) as! String
             objTemp.UnitPrice = tempDict.validatedValue("UnitPrice", expected: "" as AnyObject) as! String
             objTemp.DiscountPercent = tempDict.validatedValue("DiscountPercent", expected: "" as AnyObject) as! String
             objTemp.ItemCode = tempDict.validatedValue("ItemCode", expected: "" as AnyObject) as! String
             objTemp.ItemDescription = tempDict.validatedValue("ItemDescription", expected: "" as AnyObject) as! String
             
             objTemp.TaxCode = tempDict.validatedValue("TaxCode", expected: "" as AnyObject) as! String
             objTemp.U_FGITEM = tempDict.validatedValue("U_FGITEM", expected: "" as AnyObject) as! String
             objTemp.CostingCode2 = tempDict.validatedValue("CostingCode2", expected: "" as AnyObject) as! String
             objTemp.ProjectCode = tempDict.validatedValue("ProjectCode", expected: "" as AnyObject) as! String
             objTemp.FreeText = tempDict.validatedValue("FreeText", expected: "" as AnyObject) as! String
             objTemp.Tax = tempDict.validatedValue("Tax", expected: "" as AnyObject) as! String
             objTemp.UomNo = tempDict.validatedValue("UomNo", expected: "" as AnyObject) as! String
             objTemp.QuotationID = tempDict.validatedValue("QuotationID", expected: "" as AnyObject) as! String

             
             
             
             resultsArray.append(objTemp)
         }


         return resultsArray

     }
   
}

class PaymentGroupCodeModel: NSObject
{
   
    var id = ""
    var GroupNumber = ""
    var PaymentTermsGroupName = ""
    
    class func PaymentGroupArray(responseArray : [[String: Any]]) -> [PaymentGroupCodeModel]
     {
         var resultsArray = [PaymentGroupCodeModel]()

         for tempDict in responseArray
         {
             let objTemp = PaymentGroupCodeModel()
             
             objTemp.id = tempDict.validatedValue("id", expected: "" as AnyObject) as! String
             objTemp.GroupNumber = tempDict.validatedValue("GroupNumber", expected: "" as AnyObject) as! String
             objTemp.PaymentTermsGroupName = tempDict.validatedValue("PaymentTermsGroupName", expected:  "" as AnyObject) as! String
           
             
             resultsArray.append(objTemp)
         }


         return resultsArray

     }
   
}
//class AttachData: NSObject
//{
//   
//    var File = ""
//    var id = ""
//    
//    class func AttachmentData(responseArray : [[String: Any]]) -> [AttachData]
//     {
//         var resultsArray = [AttachData]()
//
//         for tempDict in responseArray
//         {
//             let objTemp = AttachData()
//             
//             objTemp.id = tempDict.validatedValue("id", expected: "" as AnyObject) as! String
//           
//             objTemp.File = tempDict.validatedValue("File", expected: "" as AnyObject) as! String
//
//             resultsArray.append(objTemp)
//         }
//         return resultsArray
//
//     }
//   
//}


class StockSubGroup: NSObject{
    
    
    var GroupCode = ""
    var GroupName = ""
    var TotalPrice = ""
    var TotalQty = ""

    
    class func StockSubGroupArray(responseArray : [[String: Any]]) -> [StockSubGroup]
     {
         var resultsArray = [StockSubGroup]()

         for tempDict in responseArray
         {
             let objTemp = StockSubGroup()
             
             objTemp.GroupCode = tempDict.validatedValue("GroupCode", expected: "" as AnyObject) as! String
             objTemp.GroupName = tempDict.validatedValue("GroupName", expected: "" as AnyObject) as! String
             objTemp.TotalPrice = tempDict.validatedValue("TotalPrice", expected:  "" as AnyObject) as! String
           
             objTemp.TotalQty = tempDict.validatedValue("TotalQty", expected:  "" as AnyObject) as! String
           
             resultsArray.append(objTemp)
         }


         return resultsArray

     }

    
}
