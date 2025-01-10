//
//  LedgerOrdersList.swift
//  BridgeB2C
//
//  Created by Ashutosh on 31/03/23.
//


import Foundation

class LedgerOrdersList: NSObject
{
    var OrderID = ""
    var OrderDocEntry = ""
    var CardCode = ""
    var CardName = ""
    var PendingAmount = ""
    var TotalSales = ""
    var AvgInvoiceAmount = ""
    var InvoiceCount = ""
    var LastRecipetDate = ""
    var LastSalesDate = ""
    var AvgPayDays = ""
    var SalesListArray = [SalesLedgerParty]()
    var ReceivalbleListArray = [SalesLedgerParty]()
    var ReceipstsListArray = [SalesLedgerParty]()

    var MonthGroupSalesList = [SalesLedgerParty]()
    var MonthGroupReceivableList = [SalesLedgerParty]()
    var MonthGroupReceiptList = [SalesLedgerParty]()
    var MonthGroupPurchaseList = [SalesLedgerParty]()
    var MonthGroupPayableList = [SalesLedgerParty]()
    
    
    var OverList = [SalesLedgerParty]()
    var UnderList = [SalesLedgerParty]()
    var OverListpay = [SalesLedgerParty]()
    
    var TotalSalesValue  = ""
    var TotalReceivableValue  = 0.0
    var TotalReceiptValue = ""
    var TotalPayable = 0.0
    var TotalJECreditNote = 0.0
    class func PendingOrders(responseArray : [[String: Any]]) -> [LedgerOrdersList]
     {
         var resultsArray = [LedgerOrdersList]()

         for tempDict in responseArray
         {
             let objTemp = LedgerOrdersList()
             
             objTemp.OrderID = tempDict.validatedValue("OrderID", expected: "" as AnyObject) as! String
             objTemp.OrderDocEntry = tempDict.validatedValue("OrderDocEntry", expected: "" as AnyObject) as! String
             objTemp.CardCode = tempDict.validatedValue("CardCode", expected:  "" as AnyObject) as! String
           
             objTemp.CardName = tempDict.validatedValue("CardName", expected:  "" as AnyObject) as! String
             objTemp.PendingAmount = tempDict.validatedValue("PendingAmount", expected:  "" as AnyObject) as! String
           
             resultsArray.append(objTemp)
         }

         return resultsArray

     }
    
    
    class func PartyDetails(responseArray : [[String: Any]]) -> [LedgerOrdersList]
     {
         var resultsArray = [LedgerOrdersList]()

         for tempDict in responseArray
         {
             let objTemp = LedgerOrdersList()
             
             objTemp.CardCode = tempDict.validatedValue("CardCode", expected:  "" as AnyObject) as! String
             objTemp.CardName = tempDict.validatedValue("CardName", expected:  "" as AnyObject) as! String
             objTemp.TotalSales = tempDict.validatedValue("TotalSales", expected:  "" as AnyObject) as! String
             objTemp.AvgInvoiceAmount = tempDict.validatedValue("AvgInvoiceAmount", expected:  "" as AnyObject) as! String
             objTemp.InvoiceCount = tempDict.validatedValue("InvoiceCount", expected:  "" as AnyObject) as! String
             objTemp.LastRecipetDate = tempDict.validatedValue("LastRecipetDate", expected:  "" as AnyObject) as! String
             objTemp.LastSalesDate = tempDict.validatedValue("LastSalesDate", expected:  "" as AnyObject) as! String
             objTemp.AvgPayDays = tempDict.validatedValue("AvgPayDays", expected:  "" as AnyObject) as! String
             objTemp.PendingAmount = tempDict.validatedValue("PendingAmount", expected: "" as AnyObject) as! String
             
             objTemp.TotalSalesValue = tempDict.validatedValue("TotalSales", expected: "" as AnyObject) as! String
             objTemp.TotalReceivableValue = tempDict.validatedValue("TotalReceivable", expected: 0 as AnyObject) as! Double
             objTemp.TotalReceiptValue = tempDict.validatedValue("TotalReceipt", expected: "" as AnyObject) as! String
             objTemp.TotalJECreditNote = tempDict.validatedValue("TotalJECreditNote", expected: 0 as AnyObject) as! Double
             objTemp.TotalPayable = tempDict.validatedValue("TotalPayable", expected: 0 as AnyObject) as! Double
             
             
             let saleslistArray = tempDict.validatedValue("SalesList", expected: [[:]] as AnyObject) as! [[String : Any]]
             objTemp.SalesListArray = SalesLedgerParty.SalesLists(responseArray: saleslistArray)             
             
             let ReceivableList = tempDict.validatedValue("ReceivableList", expected: [[:]] as AnyObject) as! [[String : Any]]
             objTemp.ReceipstsListArray = SalesLedgerParty.ReceivableList(responseArray: ReceivableList)
             
             let ReceiptList = tempDict.validatedValue("ReceiptList", expected: [[:]] as AnyObject) as! [[String : Any]]
             objTemp.ReceivalbleListArray = SalesLedgerParty.ReceiptList(responseArray: ReceiptList)
                
             let OverListData = tempDict.validatedValue("OverList", expected: [[:]] as AnyObject) as! [[String : Any]]
             objTemp.OverList = SalesLedgerParty.ReceivableList(responseArray: OverListData)

             let UnderListData = tempDict.validatedValue("UnderList", expected: [[:]] as AnyObject) as! [[String : Any]]
             objTemp.UnderList = SalesLedgerParty.ReceivableList(responseArray: UnderListData)
             
             let OverListpay = tempDict.validatedValue("OverListpay", expected: [[:]] as AnyObject) as! [[String : Any]]
             objTemp.OverListpay = SalesLedgerParty.MonthGroupPayableList(responseArray: OverListpay)

             
             let MonthGroupSalesList = tempDict.validatedValue("MonthGroupSalesList", expected: [[:]] as AnyObject) as! [[String : Any]]
             objTemp.MonthGroupSalesList = SalesLedgerParty.MonthGroupSalesList(responseArray: MonthGroupSalesList)
             
             let MonthGroupReceivableList = tempDict.validatedValue("MonthGroupReceivableList", expected: [[:]] as AnyObject) as! [[String : Any]]
             objTemp.MonthGroupReceivableList = SalesLedgerParty.MonthGroupReceivableList(responseArray: MonthGroupReceivableList)
             
             let MonthGroupReceiptList = tempDict.validatedValue("MonthGroupReceiptList", expected: [[:]] as AnyObject) as! [[String : Any]]
             objTemp.MonthGroupReceiptList = SalesLedgerParty.MonthGroupReceiptList(responseArray: MonthGroupReceiptList)
             
             
             let MonthGroupPurchaseList = tempDict.validatedValue("MonthGroupPurchaseList", expected: [[:]] as AnyObject) as! [[String : Any]]
             objTemp.MonthGroupPurchaseList = SalesLedgerParty.MonthGroupPurchaseList(responseArray: MonthGroupPurchaseList)
             
             resultsArray.append(objTemp)
         }

         return resultsArray
     }
}
class SalesLedgerParty: NSObject
{
    var OrderIds = ""
    var DocEntry = ""
    var CreateDate = ""
    var DocTotal = 0.0
    var InvoiceId = ""
      
    var ReceiptId = ""
   
    var Month = ""
    var OverDueDays = ""
    var OverDueGroup = ""
    var OverPayDueDays = ""
    var OverPayDueGroup = ""
    class func SalesLists(responseArray : [[String: Any]]) -> [SalesLedgerParty]
     {
         var resultsArray = [SalesLedgerParty]()

         for tempDict in responseArray
         {
             let objTemp = SalesLedgerParty()
             
             objTemp.OrderIds = tempDict.validatedValue("OrderId", expected: "" as AnyObject) as! String
             objTemp.DocEntry = tempDict.validatedValue("DocEntry", expected: "" as AnyObject) as! String
             objTemp.CreateDate = tempDict.validatedValue("CreateDate", expected:  "" as AnyObject) as! String
             objTemp.DocTotal = tempDict.validatedValue("DocTotal", expected:  0.0 as AnyObject) as! Double
             objTemp.Month = tempDict.validatedValue("Month", expected:  "" as AnyObject) as! String

             resultsArray.append(objTemp)
         }

         return resultsArray

     }
    
    
    class func ReceivableList(responseArray : [[String: Any]]) -> [SalesLedgerParty]
     {
         var resultsArray = [SalesLedgerParty]()

         for tempDict in responseArray
         {
             let objTemp = SalesLedgerParty()
             
             objTemp.InvoiceId = tempDict.validatedValue("InvoiceId", expected: "" as AnyObject) as! String
             objTemp.DocEntry = tempDict.validatedValue("DocEntry", expected: "" as AnyObject) as! String
             objTemp.CreateDate = tempDict.validatedValue("CreateDate", expected:  "" as AnyObject) as! String
             objTemp.DocTotal = tempDict.validatedValue("DocTotal", expected:  0.0 as AnyObject) as! Double
             objTemp.Month = tempDict.validatedValue("Month", expected:  "" as AnyObject) as! String
             objTemp.OverDueDays = tempDict.validatedValue("OverDueDays", expected:  "" as AnyObject) as! String
             objTemp.OverDueGroup = tempDict.validatedValue("OverDueGroup", expected:  "" as AnyObject) as! String

             
             resultsArray.append(objTemp)
         }

         return resultsArray

     }
    
    class func ReceiptList(responseArray : [[String: Any]]) -> [SalesLedgerParty]
     {
         var resultsArray = [SalesLedgerParty]()

         for tempDict in responseArray
         {
             let objTemp = SalesLedgerParty()
             
             objTemp.ReceiptId = tempDict.validatedValue("ReceiptId", expected: "" as AnyObject) as! String
             objTemp.DocEntry = tempDict.validatedValue("DocEntry", expected: "" as AnyObject) as! String
             objTemp.CreateDate = tempDict.validatedValue("CreateDate", expected:  "" as AnyObject) as! String
             objTemp.DocTotal = tempDict.validatedValue("DocTotal", expected:  0.0 as AnyObject) as! Double
             objTemp.Month = tempDict.validatedValue("Month", expected:  "" as AnyObject) as! String

             resultsArray.append(objTemp)
         }

         return resultsArray

     }
    
    class func MonthGroupSalesList(responseArray : [[String: Any]]) -> [SalesLedgerParty]
     {
         var resultsArray = [SalesLedgerParty]()

         for tempDict in responseArray
         {
             let objTemp = SalesLedgerParty()
             
             objTemp.Month = tempDict.validatedValue("Month", expected: "" as AnyObject) as! String
             objTemp.DocTotal = tempDict.validatedValue("DocTotal", expected:  0.0 as AnyObject) as! Double

             resultsArray.append(objTemp)
         }

         return resultsArray

     }
    class func MonthGroupReceivableList(responseArray : [[String: Any]]) -> [SalesLedgerParty]
     {
         var resultsArray = [SalesLedgerParty]()

         for tempDict in responseArray
         {
             let objTemp = SalesLedgerParty()
             
             objTemp.Month = tempDict.validatedValue("Month", expected: "" as AnyObject) as! String
             objTemp.DocTotal = tempDict.validatedValue("DocTotal", expected:  0.0 as AnyObject) as! Double

             resultsArray.append(objTemp)
         }

         return resultsArray

     }
    class func MonthGroupReceiptList(responseArray : [[String: Any]]) -> [SalesLedgerParty]
     {
         var resultsArray = [SalesLedgerParty]()

         for tempDict in responseArray
         {
             let objTemp = SalesLedgerParty()
             
             objTemp.Month = tempDict.validatedValue("Month", expected: "" as AnyObject) as! String
             objTemp.DocTotal = tempDict.validatedValue("DocTotal", expected:  0.0 as AnyObject) as! Double

             resultsArray.append(objTemp)
         }

         return resultsArray

     }
    
    class func MonthGroupPurchaseList(responseArray : [[String: Any]]) -> [SalesLedgerParty]
    {
        var resultsArray = [SalesLedgerParty]()

        for tempDict in responseArray
        {
            let objTemp = SalesLedgerParty()
            
            objTemp.Month = tempDict.validatedValue("Month", expected: "" as AnyObject) as! String
            objTemp.DocTotal = tempDict.validatedValue("DocTotal", expected:  0.0 as AnyObject) as! Double

            resultsArray.append(objTemp)
        }

        return resultsArray

    }
    class func MonthGroupPayableList(responseArray : [[String: Any]]) -> [SalesLedgerParty]
     {
         var resultsArray = [SalesLedgerParty]()

         for tempDict in responseArray
         {
             let objTemp = SalesLedgerParty()
             
             objTemp.InvoiceId = tempDict.validatedValue("InvoiceId", expected: "" as AnyObject) as! String
             objTemp.DocEntry = tempDict.validatedValue("DocEntry", expected: "" as AnyObject) as! String
             objTemp.CreateDate = tempDict.validatedValue("CreateDate", expected:  "" as AnyObject) as! String
             objTemp.DocTotal = tempDict.validatedValue("DocTotal", expected:  0.0 as AnyObject) as! Double
             objTemp.Month = tempDict.validatedValue("Month", expected:  "" as AnyObject) as! String
             objTemp.OverPayDueDays = tempDict.validatedValue("OverDueDays", expected:  "" as AnyObject) as! String
             objTemp.OverPayDueGroup = tempDict.validatedValue("OverDueGroup", expected:  "" as AnyObject) as! String
            
             resultsArray.append(objTemp)
         }

         return resultsArray

     }
}
