//
//  CreditNoteModel.swift
//  BridgeB2C
//
//  Created by Ashutosh on 23/03/23.
//

import Foundation

class CreditNoteModel: NSObject
{
   
    var CardName = ""
    var CardCode = ""
    var TotalSales = ""
    var TotalSales1 = 0
    var DifferenceAmount1 = 0
    var DifferenceAmount2 = 0
    var CreationDate = ""
    var Comments = ""
    var OrderId = ""
    var OrderAmount = ""
    var DifferenceAmount = ""
    var CreateDate = ""
    var GroupName = ""
    var Total = ""
    
    var Types = ""
    var Balance = ""
    var Amount = ""
    
    //cash discount
    var InvoiceNo = ""
    var OrderNo = ""
    var CustomerName = ""
    var InvoiceAmount = ""
    var PaymentDueDate = ""
    var DiscountAmount = ""
    var DiscountPercentage = ""
    var PaymentStatus = ""
    var U_TransporterName = ""
    var AvgPayDays = 0.0
    var CreditLimitDayes = ""
    var CreditLimit = ""
    var DocEntry = ""
    var GroupCode = ""
    var OverDueDays = 0
    //JourneyEntryLines
    
    var Debit = ""
    var Credit = ""
    var DueDate = ""
    var Reference1 = ""
    var EntryType = ""
    var AccountName = ""
    var OrderIDNew = ""
    var PendingQty = ""
    var PendingAmount = ""
    var OriginalJournal = ""
    var DocId = ""
    //pendingOrder
    
    
    var ItemCode = ""
    var ItemDescription = ""
    var Quantity = ""
    var UnitPrice = ""
    var DocDueDate = ""
    var TotalPrice = ""
    var TotalQty = ""
    
    var InvoiceId = ""
    var DocTotal = ""
    
    var id = ""
    var DocNum = ""
    var DocDate = ""
    var DocType = ""
    
    var MonthlySales = 0.0
    var Month = ""
    
    var OverDueDaysGroup = ""
    var TotalDue = 0.0
    
    var Original = ""
    
    var quantity = ""
    var Linetotal = ""
    var StockGroupSubGroup = [StockSubGroup]()
    
    var NetTotal = ""
    class func CreditList(responseArray : [[String: Any]]) -> [CreditNoteModel]
     {
         var resultsArray = [CreditNoteModel]()

         for tempDict in responseArray
         {
             let objTemp = CreditNoteModel()
             
             objTemp.CardName = tempDict.validatedValue("CardName", expected: "" as AnyObject) as! String
             objTemp.CardCode = tempDict.validatedValue("CardCode", expected: "" as AnyObject) as! String
             objTemp.TotalSales = tempDict.validatedValue("TotalSales", expected:  "" as AnyObject) as! String
             objTemp.TotalSales1 = Int(truncating: tempDict.validatedValue("TotalSales", expected:  0 as AnyObject) as! NSNumber)
             objTemp.DifferenceAmount1 = Int(truncating: tempDict.validatedValue("DifferenceAmount", expected:  0 as AnyObject) as! NSNumber)

            // objTemp.DifferenceAmount2 = Int(truncating: tempDict.validatedValue("DifferenceAmount", expected:  0 as AnyObject) as! NSNumber)
             
             objTemp.OverDueDaysGroup = tempDict.validatedValue("OverDueDaysGroup", expected:  "" as AnyObject) as! String
             objTemp.TotalDue = tempDict.validatedValue("TotalDue", expected: 0.0 as AnyObject) as! Double

             objTemp.NetTotal = tempDict.validatedValue("NetTotal", expected:  "" as AnyObject) as! String

             objTemp.GroupName = tempDict.validatedValue("GroupName", expected:  "" as AnyObject) as! String
             objTemp.AvgPayDays = tempDict.validatedValue("AvgPayDays", expected: 0.0 as AnyObject) as! Double
             objTemp.CreditLimitDayes = tempDict.validatedValue("CreditLimitDayes", expected: "" as AnyObject) as! String
             objTemp.CreditLimit = tempDict.validatedValue("CreditLimit", expected: "" as AnyObject) as! String
             
             objTemp.OverDueDays = tempDict.validatedValue("OverDueDays", expected: 0 as AnyObject) as! Int
             objTemp.TotalPrice = tempDict.validatedValue("TotalPrice", expected: "" as AnyObject) as! String
             objTemp.TotalQty = tempDict.validatedValue("TotalQty", expected: "" as AnyObject) as! String

             objTemp.InvoiceId = tempDict.validatedValue("InvoiceId", expected: "" as AnyObject) as! String
             objTemp.DocTotal = tempDict.validatedValue("DocTotal", expected: "" as AnyObject) as! String

             objTemp.OrderId = tempDict.validatedValue("OrderId", expected: "" as AnyObject) as! String
             objTemp.DocEntry = tempDict.validatedValue("DocEntry", expected: "" as AnyObject) as! String
             objTemp.OrderAmount = tempDict.validatedValue("OrderAmount", expected: "" as AnyObject) as! String
             objTemp.CreateDate = tempDict.validatedValue("CreateDate", expected: "" as AnyObject) as! String
             objTemp.PaymentStatus = tempDict.validatedValue("PaymentStatus", expected: "" as AnyObject) as! String
             objTemp.OrderIDNew = tempDict.validatedValue("OrderID", expected: "" as AnyObject) as! String
             objTemp.PendingQty = tempDict.validatedValue("PendingQty", expected: "" as AnyObject) as! String
             objTemp.PendingAmount = tempDict.validatedValue("PendingAmount", expected: "" as AnyObject) as! String

             objTemp.GroupCode = tempDict.validatedValue("GroupCode", expected: "" as AnyObject) as! String
             
             objTemp.U_TransporterName = tempDict.validatedValue("U_TransporterName", expected: "-" as AnyObject) as! String

             
             objTemp.ItemCode = tempDict.validatedValue("ItemCode", expected: "" as AnyObject) as! String
             objTemp.ItemDescription = tempDict.validatedValue("ItemDescription", expected: "" as AnyObject) as! String
             objTemp.Quantity = tempDict.validatedValue("Quantity", expected: "" as AnyObject) as! String
             objTemp.UnitPrice = tempDict.validatedValue("UnitPrice", expected: "" as AnyObject) as! String
             objTemp.DocDueDate = tempDict.validatedValue("DocDueDate", expected: "" as AnyObject) as! String

             objTemp.Comments = tempDict.validatedValue("Comments", expected: "" as AnyObject) as! String

             objTemp.DocNum = tempDict.validatedValue("DocNum", expected: "" as AnyObject) as! String
             objTemp.DocDate = tempDict.validatedValue("DocDate", expected: "" as AnyObject) as! String
             objTemp.DocType = tempDict.validatedValue("DocType", expected: "" as AnyObject) as! String
             objTemp.id = tempDict.validatedValue("id", expected: "" as AnyObject) as! String
             objTemp.DifferenceAmount = tempDict.validatedValue("DifferenceAmount", expected: "" as AnyObject) as! String
             objTemp.MonthlySales = tempDict.validatedValue("MonthlySales", expected: 0.0 as AnyObject) as! Double
             objTemp.Month = tempDict.validatedValue("Month", expected: "" as AnyObject) as! String

             objTemp.quantity = tempDict.validatedValue("Quantity", expected: "" as AnyObject) as! String
             objTemp.Linetotal = tempDict.validatedValue("LineTotalSum", expected: "" as AnyObject) as! String
             objTemp.ItemDescription = tempDict.validatedValue("ItemDescription", expected: "" as AnyObject) as! String

             
             let SubGroup = tempDict.validatedValue("SubGroup", expected: [[:]] as AnyObject) as! [[String : Any]]
              objTemp.StockGroupSubGroup = StockSubGroup.StockSubGroupArray(responseArray: SubGroup)

             
             resultsArray.append(objTemp)
         }


         return resultsArray

     }
    
    
    class func CreditTransactionList(responseArray : [[String: Any]]) -> [CreditNoteModel]
     {
         var resultsArray = [CreditNoteModel]()

         for tempDict in responseArray
         {
             let objTemp = CreditNoteModel()
             
             objTemp.OrderId = tempDict.validatedValue("OrderId", expected: "" as AnyObject) as! String
             objTemp.OrderAmount = tempDict.validatedValue("OrderAmount", expected: "" as AnyObject) as! String
             objTemp.CreateDate = tempDict.validatedValue("CreateDate", expected:  "" as AnyObject) as! String
           

             resultsArray.append(objTemp)
         }


         return resultsArray

     }
   
    class func TopFiveSales(responseArray : [[String: Any]]) -> [CreditNoteModel]
     {
         var resultsArray = [CreditNoteModel]()

         for tempDict in responseArray
         {
             let objTemp = CreditNoteModel()
             
             objTemp.CardCode = tempDict.validatedValue("CardCode", expected: "" as AnyObject) as! String
             objTemp.CardName = tempDict.validatedValue("CardName", expected: "" as AnyObject) as! String
             objTemp.Total = tempDict.validatedValue("Total", expected:  "" as AnyObject) as! String
             objTemp.CreationDate = tempDict.validatedValue("CreationDate", expected: "" as AnyObject) as! String
             objTemp.Comments = tempDict.validatedValue("Comments", expected: "" as AnyObject) as! String
             
             resultsArray.append(objTemp)
         }


         return resultsArray

     }
   
    class func CreditDebitLedgerList(responseArray : [[String: Any]]) -> [CreditNoteModel]
     {
         var resultsArray = [CreditNoteModel]()

         for tempDict in responseArray
         {
             let objTemp = CreditNoteModel()
             
             objTemp.OrderId = tempDict.validatedValue("OrderId", expected: "" as AnyObject) as! String
             objTemp.Types = tempDict.validatedValue("Type", expected: "" as AnyObject) as! String
             objTemp.CreateDate = tempDict.validatedValue("CreateDate", expected:  "" as AnyObject) as! String
             objTemp.Amount = tempDict.validatedValue("Amount", expected:  "" as AnyObject) as! String
             objTemp.Balance = tempDict.validatedValue("Balance", expected:  "" as AnyObject) as! String


             resultsArray.append(objTemp)
         }


         return resultsArray

     }
    
   class func CashDiscountList(responseArray : [[String: Any]]) -> [CreditNoteModel]
    {
        var resultsArray = [CreditNoteModel]()

        for tempDict in responseArray
        {
            let objTemp = CreditNoteModel()
            
            objTemp.CustomerName = tempDict.validatedValue("CustomerName", expected: "" as AnyObject) as! String
            objTemp.OrderAmount = tempDict.validatedValue("OrderAmount", expected: "" as AnyObject) as! String
            objTemp.InvoiceAmount = tempDict.validatedValue("InvoiceAmount", expected:  "" as AnyObject) as! String
            objTemp.DiscountPercentage = tempDict.validatedValue("DiscountPercentage", expected:  "" as AnyObject) as! String
            objTemp.PaymentStatus = tempDict.validatedValue("PaymentStatus", expected:  "" as AnyObject) as! String
            objTemp.PaymentDueDate = tempDict.validatedValue("PaymentDueDate", expected:  "" as AnyObject) as! String


            resultsArray.append(objTemp)
        }


        return resultsArray

    }
    
    class func JourneyEntryLines(responseArray : [[String: Any]]) -> [CreditNoteModel]
     {
         var resultsArray = [CreditNoteModel]()

         for tempDict in responseArray
         {
             let objTemp = CreditNoteModel()
             
             objTemp.Debit = tempDict.validatedValue("Debit", expected: "" as AnyObject) as! String
             objTemp.Credit = tempDict.validatedValue("Credit", expected: "" as AnyObject) as! String
             objTemp.Balance = tempDict.validatedValue("Balance", expected:  "" as AnyObject) as! String
             objTemp.DueDate = tempDict.validatedValue("DueDate", expected:  "" as AnyObject) as! String
             objTemp.Reference1 = tempDict.validatedValue("Reference1", expected:  "" as AnyObject) as! String
             objTemp.EntryType = tempDict.validatedValue("EntryType", expected:  "" as AnyObject) as! String
             objTemp.OriginalJournal = tempDict.validatedValue("OriginalJournal", expected:  "" as AnyObject) as! String
             objTemp.DocId = tempDict.validatedValue("DocId", expected:  "" as AnyObject) as! String
             objTemp.id = tempDict.validatedValue("id", expected:  "" as AnyObject) as! String
             objTemp.AccountName = tempDict.validatedValue("AccountName", expected:  "" as AnyObject) as! String
             objTemp.Original = tempDict.validatedValue("Original", expected:  "" as AnyObject) as! String

             
             
             resultsArray.append(objTemp)
         }


         return resultsArray

     }
}
