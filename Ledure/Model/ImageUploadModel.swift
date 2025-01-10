//
//  ImageUpload.swift
//  ledure
//
//  Created by Abhay on 05/11/24.
//

import Foundation
class ImageUploadModel: NSObject
{
    var id = 0
    var userid = 0
    var profileImage = ""
    var createdAt = ""
    var updatedAt = ""
               
    class func getImage(responseArray : [[String: Any]]) -> [ImageUploadModel]
     {
         var resultsArray = [ImageUploadModel]()

         for tempDict in responseArray
         {
             let objTemp = ImageUploadModel()
             
           
             objTemp.id = tempDict.validatedValue("id", expected:  0 as AnyObject) as! Int
             objTemp.userid = tempDict.validatedValue("userid", expected:  0 as AnyObject) as! Int
             objTemp.profileImage = tempDict.validatedValue("profileImage", expected: "" as AnyObject) as! String
             objTemp.createdAt = tempDict.validatedValue("createdAt", expected:  "" as AnyObject) as! String
             objTemp.updatedAt = tempDict.validatedValue("updatedAt", expected: "" as AnyObject) as! String
             resultsArray.append(objTemp)
         }


         return resultsArray

     }
   
}
