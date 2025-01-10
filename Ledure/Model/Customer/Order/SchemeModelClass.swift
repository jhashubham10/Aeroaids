//
//  SchemeModelClass.swift
//  DMSApps
//
//  Created by mac on 02/04/24.
//

 
import Foundation

class SchemeModelClass: NSObject
{
   
   var id = ""
    var title = ""
    var descriptions = ""
   var start_date = ""
 
    var attachment = ""

    var discount_percent = ""
    
    class func ItemsList(responseArray : [[String: Any]]) -> [SchemeModelClass]
     {
         var resultsArray = [SchemeModelClass]()

         for tempDict in responseArray
         {
             let objTemp = SchemeModelClass()
             
             objTemp.id = tempDict.validatedValue("id", expected: "" as AnyObject) as! String
             objTemp.title = tempDict.validatedValue("title", expected: "" as AnyObject) as! String
             objTemp.descriptions = tempDict.validatedValue("description", expected: "" as AnyObject) as! String
             objTemp.start_date = tempDict.validatedValue("start_date", expected: "" as AnyObject) as! String
             
             objTemp.discount_percent = tempDict.validatedValue("discount_percent", expected: "" as AnyObject) as! String


             let attachments = tempDict.validatedValue("attachment", expected: [[:]] as AnyObject) as! [[String : Any]]
             if attachments.count > 0{
                 objTemp.attachment = attachments[0].validatedValue("File", expected: "" as AnyObject) as! String
             }
 
             resultsArray.append(objTemp)
         }


         return resultsArray

     }
   
}
