//
//  SecondaryModel.swift
//  ledure
//
//  Created by Abhay on 29/11/24.
//

import Foundation
class SecondaryModel: NSObject {
                var  id = 0
                var CardCode = ""
                var CardName = ""
                var CompanyName = ""
                var ContactPersonName = ""
                var Mobile = ""
                var Address = ""
                var Pincode = ""
                var SalesPersonCode = ""
                var CreateDate = ""
                var CreateTime = ""
                var UpdateDate = ""
                var UpdateTime = ""
    
    static func secondaryList(responseArray : [[String: Any]]) -> [SecondaryModel]
    {
        var resultsArray = [SecondaryModel]()
        
        for tempDict in responseArray
        {
            let objTemp = SecondaryModel()
            
            
            objTemp.id = tempDict.validatedValue("id", expected: 0 as AnyObject) as! Int
            objTemp.CardCode = tempDict.validatedValue("CardCode", expected: "" as AnyObject) as! String
            objTemp.CardName = tempDict.validatedValue("CardName", expected: "" as AnyObject) as! String
            objTemp.CompanyName = tempDict.validatedValue("CompanyName", expected: "" as AnyObject)  as! String
            objTemp.ContactPersonName = tempDict.validatedValue("ContactPersonName", expected: "" as AnyObject) as! String
            objTemp.Mobile = tempDict.validatedValue("Mobile", expected: "" as AnyObject) as! String
            objTemp.Address = tempDict.validatedValue("Address", expected: "" as AnyObject) as! String
            objTemp.Pincode = tempDict.validatedValue("Pincode", expected: "" as AnyObject) as! String
            objTemp.SalesPersonCode = tempDict.validatedValue("SalesPersonCode", expected: "" as AnyObject) as! String
            objTemp.CreateDate = tempDict.validatedValue("CreateDate", expected: "" as AnyObject) as! String
            objTemp.CreateTime = tempDict.validatedValue("CreateTime", expected: "" as AnyObject) as! String
            objTemp.UpdateDate = tempDict.validatedValue("UpdateDate", expected: "" as AnyObject) as! String
            objTemp.UpdateTime = tempDict.validatedValue("UpdateTime", expected: "" as AnyObject) as! String
           
            resultsArray.append(objTemp)
        }
        
        
        return resultsArray
        
    }
    
}
