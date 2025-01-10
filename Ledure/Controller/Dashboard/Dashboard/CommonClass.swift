//
//  CommonClass.swift
//  ledure
//
//  Created by Abhay on 05/11/24.
//

import Foundation
class CommonClass {
    static let shared = CommonClass()
        
        // Private initializer to prevent the class from being instantiated elsewhere
        private init() {}
    func getProfileApi() -> Bool{
        var requestDic = [String:Any]()
        singleton().SalesEmployeeCode = UserDefaults.standard.value(forKey: "_SalesEmployeeCode_") as! String

        requestDic = ["SalesEmployeeCode": singleton().SalesEmployeeCode,
          
        ]  as [String : Any]
        ServiceHelper.request(requestDic, method: .post, apiName: API_profile, hudType: .simple) {(result, error, code) in
             
             //self.hideLoader()
             
             if result == nil{  AlertController.alert(title: "", message: "Something went wrong.");return}
             
             let responseDict = result as! [String:Any]
             let responseCode = responseDict.validatedValue("status", expected: 0 as AnyObject) as! Int
             let responseMessagefromServer = responseDict.validatedValue("message", expected: "" as AnyObject) as! String
            Debug.log("Response  ==\(responseDict)")
             if responseCode == 200
             {
                 let resultsTempDict = responseDict.validatedValue("data", expected: [[:]] as AnyObject) as! [[String : Any]]
                 let attendanceTimeStamp = resultsTempDict[0].validatedValue("attendance_timestamp", expected: "" as AnyObject) as! String
                 let employeedetail = resultsTempDict[0].validatedValue("employee_detail", expected: [:] as AnyObject)  as! [String : Any]
                 let firstName = employeedetail.validatedValue("firstName", expected: "" as AnyObject) as! String
                 print(firstName, attendanceTimeStamp)
                 
                 singleton().firstName = firstName
                 singleton().attendanceTimeStamp = attendanceTimeStamp
                 UserDefaults.standard.set(firstName, forKey: "_firstName_")
                 UserDefaults.standard.set(attendanceTimeStamp, forKey: "_attendanceTimeStamp_")
                 
             }
             else
             {
                 AlertController.alert(message: responseMessagefromServer)
             }
         }
        return true
    }
}
