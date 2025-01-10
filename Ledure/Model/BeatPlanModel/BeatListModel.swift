//
//  BeatListModel.swift
//  ledure
//
//  Created by Abhay on 21/11/24.
//

import Foundation
class BeatListModel: NSObject {
    var id =  0
    var CardCode =  ""
    var CardName =  ""
    static func beatListData(responseArray : [[String: Any]]) -> [BeatListModel]
    {
        var resultsArray = [BeatListModel]()
        
        for tempDict in responseArray
        {
            let objTemp = BeatListModel()
            objTemp.id = tempDict.validatedValue("id", expected: 0 as AnyObject) as! Int
            objTemp.CardCode = tempDict.validatedValue("CardCode", expected: "" as AnyObject) as! String
            objTemp.CardName = tempDict.validatedValue("CardName", expected: "" as AnyObject) as! String
            resultsArray.append(objTemp)
        }
        
        
        return resultsArray
        
    }
}
