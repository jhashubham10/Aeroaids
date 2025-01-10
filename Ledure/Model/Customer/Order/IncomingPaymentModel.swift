//
//  IncomingPaymentModel.swift
//  BridgeB2C
//
//  Created by Ashutosh on 03/04/23.
//

import Foundation

class InvoiceDetails: NSObject{
    
    var id = ""
    var DocumentsLines = [IncomingPaymentModel]()
    var TransferSum = ""
    var CardName = ""
    var DueDate = ""
    var DocDate = ""
    var DocDueDate = ""
    var TaxDate = ""
    var DocTotal = ""
    var DocumentStatus = ""
    var VatSum = ""
    
    var InvoiceDocEntry = ""
    var SumApplied = ""
    var Quantity = ""
    var UnitPrice = ""
    var ItemDescription = ""
    var ItemCode = ""
    
    var PaymentStatus = ""
    var NetTotal = ""
    var DocType = ""
    var GSTTransactionType = ""
    var DocNum = ""
    class func IncomingPayments(responseArray : [[String: Any]]) -> [InvoiceDetails]
    {
        
        
        var resultsArray = [InvoiceDetails]()
        
        for tempDict in responseArray
        {
            let objTemp = InvoiceDetails()
            
            objTemp.TransferSum = tempDict.validatedValue("TransferSum", expected: "" as AnyObject) as! String
            objTemp.CardName = tempDict.validatedValue("CardName", expected: "" as AnyObject) as! String
            objTemp.DueDate = tempDict.validatedValue("DueDate", expected: "" as AnyObject) as! String
            objTemp.DocDate = tempDict.validatedValue("DocDate", expected: "" as AnyObject) as! String
           
            objTemp.DocDueDate = tempDict.validatedValue("DocDueDate", expected: "" as AnyObject) as! String
            objTemp.TaxDate = tempDict.validatedValue("TaxDate", expected: "" as AnyObject) as! String
            objTemp.DocTotal = tempDict.validatedValue("DocTotal", expected: "" as AnyObject) as! String
            objTemp.DocumentStatus = tempDict.validatedValue("DocumentStatus", expected: "" as AnyObject) as! String
            objTemp.VatSum = tempDict.validatedValue("VatSum", expected: "" as AnyObject) as! String
            objTemp.NetTotal = tempDict.validatedValue("NetTotal", expected: "" as AnyObject) as! String

            objTemp.InvoiceDocEntry = tempDict.validatedValue("InvoiceDocEntry", expected: "" as AnyObject) as! String
            objTemp.SumApplied = tempDict.validatedValue("SumApplied", expected: "" as AnyObject) as! String

            objTemp.ItemDescription = tempDict.validatedValue("ItemDescription", expected: "" as AnyObject) as! String
            objTemp.ItemCode = tempDict.validatedValue("ItemCode", expected: "" as AnyObject) as! String

            objTemp.Quantity = tempDict.validatedValue("Quantity", expected: "" as AnyObject) as! String
            objTemp.UnitPrice = tempDict.validatedValue("UnitPrice", expected: "" as AnyObject) as! String
            objTemp.PaymentStatus = tempDict.validatedValue("PaymentStatus", expected: "" as AnyObject) as! String
            objTemp.DocType = tempDict.validatedValue("DocType", expected: "" as AnyObject) as! String
            objTemp.GSTTransactionType = tempDict.validatedValue("GSTTransactionType", expected: "" as AnyObject) as! String
            objTemp.DocNum = tempDict.validatedValue("DocNum", expected: "" as AnyObject) as! String

            
            
            
            let incomingPayments = tempDict.validatedValue("DocumentLines", expected: [[:]] as AnyObject) as! [[String : Any]]
            objTemp.DocumentsLines = IncomingPaymentModel.IncomingPayments(responseArray: incomingPayments)
          
            resultsArray.append(objTemp)
        }
        
        return resultsArray
        
    }
}



class IncomingPaymentModel: NSObject
{
    var id = ""
    var IncomingPaymentsId = ""
    var LineNum = ""
    var InvoiceDocEntry = ""
    var SumApplied = ""
    var AppliedFC = ""
    var AppliedSys = ""
    var DiscountPercent = ""
    var TotalDiscount = ""
    var TotalDiscountFC = ""
    var TotalDiscountSC = ""
    var DocDate = ""
    var ItemDescription = ""
    var Quantity = ""
    var UnitPrice = ""
    var ItemCode = ""
    var PriceType = ""
    var SalesQtyPerPackUnit = ""
    class func IncomingPayments(responseArray : [[String: Any]]) -> [IncomingPaymentModel]
    {
        var resultsArray = [IncomingPaymentModel]()
        
        for tempDict in responseArray
        {
            let objTemp = IncomingPaymentModel()
            
            objTemp.id = tempDict.validatedValue("id", expected: "" as AnyObject) as! String
            objTemp.IncomingPaymentsId = tempDict.validatedValue("IncomingPaymentsId", expected: "" as AnyObject) as! String
            objTemp.LineNum = tempDict.validatedValue("LineNum", expected:  "" as AnyObject) as! String
            
            objTemp.InvoiceDocEntry = tempDict.validatedValue("InvoiceDocEntry", expected:  "" as AnyObject) as! String
            objTemp.SumApplied = tempDict.validatedValue("SumApplied", expected:  "" as AnyObject) as! String
            
            objTemp.AppliedFC = tempDict.validatedValue("AppliedFC", expected:  "" as AnyObject) as! String
            objTemp.AppliedSys = tempDict.validatedValue("AppliedSys", expected:  "" as AnyObject) as! String
            objTemp.DiscountPercent = tempDict.validatedValue("DiscountPercent", expected:  "" as AnyObject) as! String
            objTemp.TotalDiscount = tempDict.validatedValue("TotalDiscount", expected:  "" as AnyObject) as! String
            objTemp.TotalDiscountFC = tempDict.validatedValue("TotalDiscountFC", expected:  "" as AnyObject) as! String
            objTemp.TotalDiscountSC = tempDict.validatedValue("TotalDiscountSC", expected:  "" as AnyObject) as! String
            objTemp.DocDate = tempDict.validatedValue("DocDate", expected:  "" as AnyObject) as! String

            objTemp.ItemDescription = tempDict.validatedValue("ItemDescription", expected:  "" as AnyObject) as! String
            objTemp.Quantity = tempDict.validatedValue("Quantity", expected:  "" as AnyObject) as! String
            objTemp.UnitPrice = tempDict.validatedValue("UnitPrice", expected:  "" as AnyObject) as! String
            objTemp.SalesQtyPerPackUnit = tempDict.validatedValue("SalesQtyPerPackUnit", expected: "" as AnyObject) as! String
            
            objTemp.PriceType = tempDict.validatedValue("PriceType", expected: "" as AnyObject) as! String
            objTemp.ItemCode = tempDict.validatedValue("ItemCode", expected: "" as AnyObject) as! String
            
            resultsArray.append(objTemp)
        }
        
        return resultsArray
        
    }
}
