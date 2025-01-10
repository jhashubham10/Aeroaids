//
//  ItemModelClass.swift
//  BridgeSales
//
//  Created by Ashutosh on 24/02/23.
//

import Foundation

class ItemModelClass: NSObject
{
   
    var id = ""
    var codeType = ""
    var itemName = ""
    var itemCode = ""
    var Image = ""
    var ItemImage = ""
    var U_UTL_ITMCT = ""
    var CategoryImage = ""
    var SubCategoryImage = ""
    var U_UTL_ITSBG = ""
    var inventory = ""
    var datumDescription = ""
    var unitPrice = ""
    var unitPrice1 = 0
    var uoS = ""
    var packing = ""
    var currency = ""
    var hsn = ""
    var taxCode = ""
    var discount = 0.0
    var status = ""
    var createdDate = ""
    var createdTime = ""
    var updatedDate = ""
    var updatedTime = ""
    
    var DMS_Offer_Discount = ""
    var TotalQty = ""
    var TotalPrice = ""
    var LastSalesDate = ""
    var TotalPriceWithoutHeadDiscount = ""
    var GroupCode = ""
    var GroupName = ""
    var CreateTime = ""
    var ApprovalStatus = ""
    var DocTotal = ""
    var CreateDate = ""
    var DocNum = ""
    var ItemDescription = ""
    var DiscountAmount = ""
    var TotalQuantity = ""
    var Name = ""
    var TypeName = ""
    var quantity = 0
    var Title = ""
    var NetTotal = ""
    var DMS_Offer_Status = ""
    var SalesQtyPerPackUnit = ""
    var PriceType = ""
    var MonthGroupSalesList = [SalesLedgerParty]()

    var DocumentLines = [DocumentLineModel]()

    var AddressData = [addressModelClass]()
    
    class func ItemsList(responseArray : [[String: Any]]) -> [ItemModelClass]
     {
         var resultsArray = [ItemModelClass]()

         for tempDict in responseArray
         {
             let objTemp = ItemModelClass()
             
             objTemp.id = tempDict.validatedValue("id", expected: "" as AnyObject) as! String
             objTemp.codeType = tempDict.validatedValue("CodeType", expected: "" as AnyObject) as! String
             objTemp.itemCode = tempDict.validatedValue("ItemCode", expected:  "" as AnyObject) as! String
             objTemp.itemName = tempDict.validatedValue("ItemName", expected: "" as AnyObject) as! String
             objTemp.inventory = tempDict.validatedValue("Inventory", expected: "" as AnyObject) as! String
             objTemp.datumDescription = tempDict.validatedValue("Description", expected: "" as AnyObject) as! String
             
             objTemp.Title = tempDict.validatedValue("Title", expected: "" as AnyObject) as! String
             objTemp.Image = tempDict.validatedValue("Image", expected: "" as AnyObject) as! String
             
             objTemp.U_UTL_ITMCT = tempDict.validatedValue("U_UTL_ITMCT", expected: "" as AnyObject) as! String
             objTemp.CategoryImage = tempDict.validatedValue("CategoryImage", expected: "" as AnyObject) as! String

             objTemp.U_UTL_ITSBG = tempDict.validatedValue("U_UTL_ITSBG", expected: "" as AnyObject) as! String
             objTemp.SubCategoryImage = tempDict.validatedValue("SubCategoryImage", expected: "" as AnyObject) as! String

             objTemp.TotalQty = tempDict.validatedValue("TotalQty", expected: "" as AnyObject) as! String
             objTemp.TotalPrice = tempDict.validatedValue("TotalPrice", expected: "" as AnyObject) as! String
             objTemp.LastSalesDate = tempDict.validatedValue("LastSalesDate", expected: "" as AnyObject) as! String
             objTemp.NetTotal = tempDict.validatedValue("NetTotal", expected: "" as AnyObject) as! String

             
             
             
             objTemp.PriceType = tempDict.validatedValue("PriceType", expected: "" as AnyObject) as! String

             objTemp.Name = tempDict.validatedValue("Name", expected: "" as AnyObject) as! String
             objTemp.TypeName = tempDict.validatedValue("Type", expected: "" as AnyObject) as! String
             
             objTemp.TotalQuantity = tempDict.validatedValue("TotalQuantity", expected: "" as AnyObject) as! String
             objTemp.DMS_Offer_Status = tempDict.validatedValue("DMS_Offer_Status", expected: "" as AnyObject) as! String
             objTemp.DMS_Offer_Discount = tempDict.validatedValue("DMS_Offer_Discount", expected: "" as AnyObject) as! String
             
             objTemp.ItemImage = tempDict.validatedValue("ItemImage", expected: "" as AnyObject) as! String
             
             objTemp.unitPrice = tempDict.validatedValue("UnitPrice", expected: "" as AnyObject) as! String
              objTemp.unitPrice1 = Int(truncating: tempDict.validatedValue("UnitPrice", expected:  0 as AnyObject) as! NSNumber)

             objTemp.ItemDescription = tempDict.validatedValue("ItemDescription", expected: "" as AnyObject) as! String
             objTemp.DiscountAmount = tempDict.validatedValue("DiscountAmount", expected: "" as AnyObject) as! String
             
             objTemp.SalesQtyPerPackUnit = tempDict.validatedValue("SalesQtyPerPackUnit", expected: "" as AnyObject) as! String
             objTemp.TotalPriceWithoutHeadDiscount = tempDict.validatedValue("TotalPriceWithoutHeadDiscount", expected: "" as AnyObject) as! String

             
             
             objTemp.uoS = tempDict.validatedValue("UoS", expected: "" as AnyObject) as! String
             objTemp.packing = tempDict.validatedValue("Packing", expected: "" as AnyObject) as! String
             objTemp.currency = tempDict.validatedValue("Currency", expected: "" as AnyObject) as! String
             objTemp.hsn = tempDict.validatedValue("HSN", expected: "" as AnyObject) as! String
             objTemp.taxCode = tempDict.validatedValue("TaxCode", expected: "" as AnyObject) as! String
             objTemp.discount = tempDict.validatedValue("Discount", expected: 0.0 as AnyObject) as! Double
             objTemp.status = tempDict.validatedValue("Status", expected: "" as AnyObject) as! String
             objTemp.createdDate = tempDict.validatedValue("CreatedDate", expected: "" as AnyObject) as! String
             objTemp.createdTime = tempDict.validatedValue("CreatedTime", expected: "" as AnyObject) as! String
             objTemp.updatedDate = tempDict.validatedValue("UpdatedDate", expected: "" as AnyObject) as! String
             objTemp.updatedTime = tempDict.validatedValue("UpdatedTime", expected: "" as AnyObject) as! String

             
             objTemp.GroupCode = tempDict.validatedValue("GroupCode", expected: "" as AnyObject) as! String
             objTemp.GroupName = tempDict.validatedValue("GroupName", expected: "" as AnyObject) as! String
             objTemp.ApprovalStatus = tempDict.validatedValue("ApprovalStatus", expected: "" as AnyObject) as! String
             objTemp.DocTotal = tempDict.validatedValue("DocTotal", expected: "" as AnyObject) as! String
             objTemp.CreateDate = tempDict.validatedValue("CreateDate", expected: "" as AnyObject) as! String
             
             
             objTemp.CreateTime = tempDict.validatedValue("CreateTime", expected: "" as AnyObject) as! String
             objTemp.DocNum = tempDict.validatedValue("DocNum", expected: "" as AnyObject) as! String

             
             let DocumentLines = tempDict.validatedValue("DocumentLines", expected: [[:]] as AnyObject) as! [[String : Any]]
             objTemp.DocumentLines = DocumentLineModel.documentLinesDataArray(responseArray: DocumentLines)
             
             
             let AdressData = tempDict.validatedValue("AddressExtension", expected: [[:]] as AnyObject) as! [[String : Any]]
             objTemp.AddressData = addressModelClass.addressDetailsDataArray(responseArray: AdressData)
             
             resultsArray.append(objTemp)
         }


         return resultsArray

     }
   
}
