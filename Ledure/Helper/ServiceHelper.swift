
//
//  ServiceHelper.swift
//  Template
//
//


import MobileCoreServices
import UIKit
//import SVProgressHUD

/*
 =======================================
 Webservices base URL
 =======================================
 */


let WEBSERVICES_BASE_URL = DEVELOPMENT_WEBSERVICES_BASEURL

let timeoutInterval: Double = 450.0
let APPDELEGATE = UIApplication.shared.delegate as! AppDelegate
enum loadingIndicatorType: CGFloat {
    case `default` = 0 // showing indicator & text by disable UI
    case simple = 1 // showing indicator only by disable UI
    case noProgress = 2 // without indicator by disable UI
    case smoothProgress = 3 // without indicator by enable UI i.e No hud
    case progress = 4
}

enum MethodType: CGFloat {
    case get = 0
    case post = 1
    case put = 2
    case delete = 3
    case patch = 4
   
}

// HTTP Header Fields Constant
let contentType     = "Content-Type"
let acceptLanguage  = "Accept-Language"
let authorization   = "Authorization"

class ServiceHelper: NSObject {
    
    class func request(_ parameterDict: [String: Any], method: MethodType, apiName: String, hudType: loadingIndicatorType, completionBlock: @escaping (AnyObject?, Error?, Int) -> Void) {
        
        if !Reachability.isConnectedToNetwork(){
            AlertController.alert(title: _ERROR_MESSAGE_TITLE, message: _INTERNET_CONNECTION_CHECK)
            return
        }
        
        
        switch method {
            
        // ==============================================
        case .get:
            // ==============================================
            var getRequestParameter:String = ""
            
            for key in parameterDict.keys {
                let parametrValue = parameterDict[key] as! String
                getRequestParameter = getRequestParameter + "/" + parametrValue
            }
            let url =  NSURL(string : WEBSERVICES_BASE_URL + apiName + getRequestParameter)
            var request = URLRequest(url : url! as URL)
            request.httpMethod = _GET_METHOD
            request.timeoutInterval = timeoutInterval
            request.addValue(_CONTENT_TYPE, forHTTPHeaderField: contentType)
            
          //  request.addValue("Token \(defaults.value(forKey: _ACCESS_TOKEN) as! String)", forHTTPHeaderField: "Authorization")
          
//            let tokenData = UserDefaults.standard.string(forKey: "tokenData")
//             request.addValue("Bearer \(tokenData ?? "")", forHTTPHeaderField: "Authorization")

            //   SVProgressHUD.show()
            request.perform(hudType: hudType) { (responseObject: AnyObject?, error: Error?, httpResponse: HTTPURLResponse) in
                DispatchQueue.main.async(execute: {
                    
                    completionBlock(responseObject, error, httpResponse.statusCode)
                    
                    
                })
            }
            
            
        // ==============================================
        case .post:
            // ==============================================
            
            let url =  NSURL(string : WEBSERVICES_BASE_URL + apiName)
            var request = URLRequest(url : url! as URL)
            request.httpMethod = _POST_METHOD
            request.timeoutInterval = timeoutInterval
            request.addValue(_CONTENT_TYPE, forHTTPHeaderField: contentType)
            
            
//            if apiName == getToken{
//                
//            }else{
//                let tokenData = UserDefaults.standard.string(forKey: "tokenData")
//                
//               // print("auth in token header is == \(tokenData ?? "")")
//            //   request.addValue("Token \(tokenData ?? "")", forHTTPHeaderField: "Authorization")
//                request.addValue("Bearer \(tokenData ?? "")", forHTTPHeaderField: "Authorization")
//
//            }
            
            let jsonData = parameterDict.toData()
            request.httpBody = jsonData
            
            // MBProgressHUD.showAdded(to: (appdelegate.navController?.topViewController?.view!)!, animated: true)
            //    SVProgressHUD.show()
            request.perform(hudType: hudType) { (responseObject: AnyObject?, error: Error?, httpResponse: HTTPURLResponse) in
                
                DispatchQueue.main.async(execute: {
                    //MBProgressHUD.hide(for: (appdelegate.navController?.topViewController?.view!)!, animated: true)
                    //   SVProgressHUD.dismiss()
                    completionBlock(responseObject, error, httpResponse.statusCode)
                    
                })
            }
        // ==============================================
        case .put:
            // ==============================================
            
            let url =  NSURL(string : WEBSERVICES_BASE_URL + apiName )
            var request = URLRequest(url : url! as URL)
            request.httpMethod = _PUT_METHOD
            request.timeoutInterval = timeoutInterval
            request.setValue(_CONTENT_TYPE, forHTTPHeaderField: contentType)
            //            if apiName != API_LOGIN {
            //                request.addValue("\(defaults.value(forKey: kTOKENTYPE) as! String) " + " \(defaults.value(forKey: kACCESSTOKEN) as! String)", forHTTPHeaderField: authorization)
            //            }
           //36 request.addValue("\(defaults.value(forKey: _ACCESS_TOKEN) as! String)", forHTTPHeaderField: "token")
            
            request.addValue("\(defaults.value(forKey: _ACCESS_TOKEN) as! String)", forHTTPHeaderField: "token")
            let jsonData = parameterDict.toData()
            request.httpBody = jsonData
            
            //MBProgressHUD.showAdded(to: (appdelegate.navController?.topViewController?.view!)!, animated: true)
            request.perform(hudType: hudType) { (responseObject: AnyObject?, error: Error?, httpResponse: HTTPURLResponse) in
                
                DispatchQueue.main.async(execute: {
                    //MBProgressHUD.hide(for: (appdelegate.navController?.topViewController?.view!)!, animated: true)
                    completionBlock(responseObject, error, httpResponse.statusCode)
                    
                })
            }
        
        
        case .patch:
            // ==============================================
            
            let url =  NSURL(string : WEBSERVICES_BASE_URL + apiName)
            var request = URLRequest(url : url! as URL)
            request.httpMethod = _PATCH_METHOD
            request.timeoutInterval = timeoutInterval
            request.addValue(_CONTENT_TYPE, forHTTPHeaderField: contentType)
            
            if apiName == APIGetAllCampaignsList
            {
                //request.addValue("\(defaults.value(forKey: _ACCESS_TOKEN) as! String)", forHTTPHeaderField: "token")
            }
            else
            {
           //     let accesToken = UserDefaults.standard.value(forKey: _ACCESS_TOKEN) as! String
             //   request.addValue("Bearer " + accesToken, forHTTPHeaderField: "Authorization")
                
                //request.addValue("\(defaults.value(forKey: _ACCESS_TOKEN) as! String)", forHTTPHeaderField: "token")
                //request.addValue("\(UserData.getAccessToken())", forHTTPHeaderField: "token")
                
                
                    request.addValue("\(defaults.value(forKey: _ACCESS_TOKEN) as! String)", forHTTPHeaderField: "token")
              
            }
            
            
            let jsonData = parameterDict.toData()
            request.httpBody = jsonData
            
            // MBProgressHUD.showAdded(to: (appdelegate.navController?.topViewController?.view!)!, animated: true)
            //    SVProgressHUD.show()
            request.perform(hudType: hudType) { (responseObject: AnyObject?, error: Error?, httpResponse: HTTPURLResponse) in
                
                DispatchQueue.main.async(execute: {
                    //MBProgressHUD.hide(for: (appdelegate.navController?.topViewController?.view!)!, animated: true)
                    //   SVProgressHUD.dismiss()
                    completionBlock(responseObject, error, httpResponse.statusCode)
                    
                })
            }
        // ==============================================
                   
        case .delete:
            
            let url =  NSURL(string : WEBSERVICES_BASE_URL + apiName )
            var request = URLRequest(url : url! as URL)
            request.httpMethod = _DELETE_METHOD   //_PUT_METHOD
            request.timeoutInterval = timeoutInterval
            request.setValue(_CONTENT_TYPE, forHTTPHeaderField: contentType)
            //            if apiName != API_LOGIN {
            //                request.addValue("\(defaults.value(forKey: kTOKENTYPE) as! String) " + " \(defaults.value(forKey: kACCESSTOKEN) as! String)", forHTTPHeaderField: authorization)
            //            }
            
            request.addValue("\(defaults.value(forKey: _ACCESS_TOKEN) as! String)", forHTTPHeaderField: "token")
            
            let jsonData = parameterDict.toData()
            request.httpBody = jsonData
            
            //MBProgressHUD.showAdded(to: (appdelegate.navController?.topViewController?.view!)!, animated: true)
            request.perform(hudType: hudType) { (responseObject: AnyObject?, error: Error?, httpResponse: HTTPURLResponse) in
                
                DispatchQueue.main.async(execute: {
                    //MBProgressHUD.hide(for: (appdelegate.navController?.topViewController?.view!)!, animated: true)
                    completionBlock(responseObject, error, httpResponse.statusCode)
                    
                })
            }
            
        default : print("Default handlation here")
            
        }
    }
    //MARK: ---for multiple body parameter--
    class func requestMultiParameter(_ parameterDict: [[String: Any]], method: MethodType, apiName: String, hudType: loadingIndicatorType, completionBlock: @escaping (AnyObject?, Error?, Int) -> Void) {
        
        if !Reachability.isConnectedToNetwork(){
            AlertController.alert(title: _ERROR_MESSAGE_TITLE, message: _INTERNET_CONNECTION_CHECK)
            return
        }
        
        
        switch method {
            
        // ==============================================
        case .get:
            // ==============================================
            var getRequestParameter:String = ""
            for key1 in parameterDict {
                for key in key1.keys {
                    let parametrValue = key1[key] as! String
                    getRequestParameter = getRequestParameter + "/" + parametrValue
                }
            }
            let url =  NSURL(string : WEBSERVICES_BASE_URL + apiName + getRequestParameter)
            var request = URLRequest(url : url! as URL)
            request.httpMethod = _GET_METHOD
            request.timeoutInterval = timeoutInterval
            request.addValue(_CONTENT_TYPE, forHTTPHeaderField: contentType)
            
          //  request.addValue("Token \(defaults.value(forKey: _ACCESS_TOKEN) as! String)", forHTTPHeaderField: "Authorization")
          
            let tokenData = UserDefaults.standard.string(forKey: "tokenData")
             request.addValue("Bearer \(tokenData ?? "")", forHTTPHeaderField: "Authorization")

            //   SVProgressHUD.show()
            request.perform(hudType: hudType) { (responseObject: AnyObject?, error: Error?, httpResponse: HTTPURLResponse) in
                DispatchQueue.main.async(execute: {
                    
                    completionBlock(responseObject, error, httpResponse.statusCode)
                    
                    
                })
            }
            
            
        // ==============================================
        case .post:
            // ==============================================
            
            let url =  NSURL(string : WEBSERVICES_BASE_URL + apiName)
            var request = URLRequest(url : url! as URL)
            request.httpMethod = _POST_METHOD
            request.timeoutInterval = timeoutInterval
            request.addValue(_CONTENT_TYPE, forHTTPHeaderField: contentType)
            
            
            if apiName == getToken{
                
            }else{
                let tokenData = UserDefaults.standard.string(forKey: "tokenData")
                
               // print("auth in token header is == \(tokenData ?? "")")
            //   request.addValue("Token \(tokenData ?? "")", forHTTPHeaderField: "Authorization")
                request.addValue("Bearer \(tokenData ?? "")", forHTTPHeaderField: "Authorization")

            }
            do {
                let jsonData = try JSONSerialization.data(withJSONObject: parameterDict, options: [])
                // let jsonData = parameterDict.toData()
                request.httpBody = jsonData
                
                // MBProgressHUD.showAdded(to: (appdelegate.navController?.topViewController?.view!)!, animated: true)
                //    SVProgressHUD.show()
                request.perform(hudType: hudType) { (responseObject: AnyObject?, error: Error?, httpResponse: HTTPURLResponse) in
                    
                    DispatchQueue.main.async(execute: {
                        //MBProgressHUD.hide(for: (appdelegate.navController?.topViewController?.view!)!, animated: true)
                        //   SVProgressHUD.dismiss()
                        completionBlock(responseObject, error, httpResponse.statusCode)
                        
                    })
                }
            } catch {
                
            }
        // ==============================================
        case .put:
            // ==============================================
            
            let url =  NSURL(string : WEBSERVICES_BASE_URL + apiName )
            var request = URLRequest(url : url! as URL)
            request.httpMethod = _PUT_METHOD
            request.timeoutInterval = timeoutInterval
            request.setValue(_CONTENT_TYPE, forHTTPHeaderField: contentType)
            //            if apiName != API_LOGIN {
            //                request.addValue("\(defaults.value(forKey: kTOKENTYPE) as! String) " + " \(defaults.value(forKey: kACCESSTOKEN) as! String)", forHTTPHeaderField: authorization)
            //            }
           //36 request.addValue("\(defaults.value(forKey: _ACCESS_TOKEN) as! String)", forHTTPHeaderField: "token")
            
            request.addValue("\(defaults.value(forKey: _ACCESS_TOKEN) as! String)", forHTTPHeaderField: "token")
            do {
                let jsonData = try JSONSerialization.data(withJSONObject: parameterDict, options: [])
                // let jsonData = parameterDict.toData()
                request.httpBody = jsonData
                
                //MBProgressHUD.showAdded(to: (appdelegate.navController?.topViewController?.view!)!, animated: true)
                request.perform(hudType: hudType) { (responseObject: AnyObject?, error: Error?, httpResponse: HTTPURLResponse) in
                    
                    DispatchQueue.main.async(execute: {
                        //MBProgressHUD.hide(for: (appdelegate.navController?.topViewController?.view!)!, animated: true)
                        completionBlock(responseObject, error, httpResponse.statusCode)
                        
                    })
                }
            } catch {
                
            }
        
        
        case .patch:
            // ==============================================
            
            let url =  NSURL(string : WEBSERVICES_BASE_URL + apiName)
            var request = URLRequest(url : url! as URL)
            request.httpMethod = _PATCH_METHOD
            request.timeoutInterval = timeoutInterval
            request.addValue(_CONTENT_TYPE, forHTTPHeaderField: contentType)
            
            if apiName == APIGetAllCampaignsList
            {
                //request.addValue("\(defaults.value(forKey: _ACCESS_TOKEN) as! String)", forHTTPHeaderField: "token")
            }
            else
            {
           //     let accesToken = UserDefaults.standard.value(forKey: _ACCESS_TOKEN) as! String
             //   request.addValue("Bearer " + accesToken, forHTTPHeaderField: "Authorization")
                
                //request.addValue("\(defaults.value(forKey: _ACCESS_TOKEN) as! String)", forHTTPHeaderField: "token")
                //request.addValue("\(UserData.getAccessToken())", forHTTPHeaderField: "token")
                
                
                    request.addValue("\(defaults.value(forKey: _ACCESS_TOKEN) as! String)", forHTTPHeaderField: "token")
              
            }
            
            do {
                let jsonData = try JSONSerialization.data(withJSONObject: parameterDict, options: [])
                // let jsonData = parameterDict.toData()
                request.httpBody = jsonData
                
                // MBProgressHUD.showAdded(to: (appdelegate.navController?.topViewController?.view!)!, animated: true)
                //    SVProgressHUD.show()
                request.perform(hudType: hudType) { (responseObject: AnyObject?, error: Error?, httpResponse: HTTPURLResponse) in
                    
                    DispatchQueue.main.async(execute: {
                        //MBProgressHUD.hide(for: (appdelegate.navController?.topViewController?.view!)!, animated: true)
                        //   SVProgressHUD.dismiss()
                        completionBlock(responseObject, error, httpResponse.statusCode)
                        
                    })
                }
            } catch {
                
            }
        // ==============================================
                   
        case .delete:
            
            let url =  NSURL(string : WEBSERVICES_BASE_URL + apiName )
            var request = URLRequest(url : url! as URL)
            request.httpMethod = _DELETE_METHOD   //_PUT_METHOD
            request.timeoutInterval = timeoutInterval
            request.setValue(_CONTENT_TYPE, forHTTPHeaderField: contentType)
            //            if apiName != API_LOGIN {
            //                request.addValue("\(defaults.value(forKey: kTOKENTYPE) as! String) " + " \(defaults.value(forKey: kACCESSTOKEN) as! String)", forHTTPHeaderField: authorization)
            //            }
            
            request.addValue("\(defaults.value(forKey: _ACCESS_TOKEN) as! String)", forHTTPHeaderField: "token")
            do {
                let jsonData = try JSONSerialization.data(withJSONObject: parameterDict, options: [])
                //let jsonData = parameterDict.toData()
                request.httpBody = jsonData
                
                //MBProgressHUD.showAdded(to: (appdelegate.navController?.topViewController?.view!)!, animated: true)
                request.perform(hudType: hudType) { (responseObject: AnyObject?, error: Error?, httpResponse: HTTPURLResponse) in
                    
                    DispatchQueue.main.async(execute: {
                        //MBProgressHUD.hide(for: (appdelegate.navController?.topViewController?.view!)!, animated: true)
                        completionBlock(responseObject, error, httpResponse.statusCode)
                        
                    })
                }
            } catch {
                
            }
            
        default : print("Default handlation here")
            
        }
    }
    
    
    
    class func multipartApiCall(params: [String: Any],
                                method: MethodType,
                                apiName: String,isLoader : Bool?,
                                completionBlock: ((AnyObject?, Error?, Int)->())?) {
        
//        if (APPDELEGATE.checkReachablility() == false) {
//            let err  =  NSError.init(domain: "StromStreets", code: 100, userInfo: [NSLocalizedDescriptionKey:"NO_INTERNET_CONNECTION"]) as Error
//            completionBlock!(nil, err, 100)
//            return
//        }
        
        let  requestDict = params
        
        //>>>>>>>>>>> create request
        let url = requestURL(method, apiName: apiName, parameterDict: requestDict)
        
        print("Request Url:\(url.absoluteString)")
        
        print("Param :\(requestDict)")
        
        var request = URLRequest(url: url)
        request.httpMethod = methodName(method)
    
           
      //  if apiName == DEVELOPMENT_WEBSERVICES_BASEURL + "user/uploadMedia"{
      //          request.addValue("\(defaults.value(forKey: _ACCESS_TOKEN) as! String)", forHTTPHeaderField: "token")
      //  }
                
       // request.setValue("application/json", forHTTPHeaderField: "accept")
       // request.setValue("multipart/form-data", forHTTPHeaderField: "Content-Type")
     
//        let tokenData = UserDefaults.standard.string(forKey: "tokenData")
////        request.addValue("Token \(tokenData ?? "")", forHTTPHeaderField: "Authorization")
//
//        request.addValue("Bearer \(tokenData ?? "")", forHTTPHeaderField: "Authorization")

        print("Request Dict:  \( requestDict)")
        
        let boundary = "Boundary-\(UUID().uuidString)"
        request.setValue("multipart/form-data; boundary=\(boundary)", forHTTPHeaderField: "Content-Type")
        
        request.httpBody = ServiceHelper.createMultipleBodyWithArray(dictValue: params, boundary: boundary)
                
        DispatchQueue.main.async {
            
          //  showLoader()
        }
                
        request.perform(hudType: loadingIndicatorType.default) { (responseObject: AnyObject?, error: Error?, httpResponse: HTTPURLResponse?) in
            
            DispatchQueue.main.async {
         //   hideLoader()
            }
            
            
            if let responseDict = responseObject as? Dictionary<String,Any> {
                Debug.log("RESPONSE:----------->>>>> \n\n\n\n\(responseDict.toJsonString())\n\n\n\n")
            } else {
                Debug.log("RESPONSE:------------>>>>>>  Not able to print response ")
            }
            
            guard let block = completionBlock else {
                return
            }
            
            DispatchQueue.main.async(execute: {
                
                guard let httpResponse = httpResponse else {
                    block(responseObject, error, 9999)
                    return
                }
                                
                if responseObject != nil {
                    if let responseCode =  responseObject!["responseCode"]{
                        
                        guard responseCode != nil else {
                            let err  =  NSError.init(domain: "com.strom", code: 100, userInfo: nil) as Error
                            block(responseObject, err, 100)
                            return
                        }
                        
                        if responseCode as! Int == 501 {
                            if let data = responseObject!["responseMessage"]  {
                                MessageView.showMessage(message: data as! String, time: 4.0, verticalAlignment: .bottom)
                            }
                        } else if responseCode as! Int == 404 {
                            if let data = responseObject!["responseMessage"]  {
                                MessageView.showMessage(message: data as! String, time: 4.0, verticalAlignment: .bottom)
                            }
                            block(responseObject, error, responseCode as! Int)
                            ServiceHelper.perform(#selector(sessionExpired), with: nil, afterDelay: 4.0)
                            
                        } else if responseCode as! Int == 405 {
                            
                            if let data = responseObject!["responseMessage"]  {
                                MessageView.showMessage(message: data as! String, time: 4.0, verticalAlignment: .bottom)
                            }
                            block(responseObject, error, responseCode as! Int)
                            ServiceHelper.perform(#selector(sessionExpired), with: nil, afterDelay: 4.0)
                            
                        } else {
                            block(responseObject, error, responseCode as! Int)
                        }
                    } else {
                        block(responseObject, error, httpResponse.statusCode)
                    }
                } else {
                    block(responseObject, error, httpResponse.statusCode)
                }
            })
        }
        
    }
    
    
    class func multipartApiMultiImageCall(params: [String: Any],
                                          method: MethodType,images:[UIImage],
                                apiName: String,isLoader : Bool?,
                                completionBlock: ((AnyObject?, Error?, Int)->())?) {
        
//        if (APPDELEGATE.checkReachablility() == false) {
//            let err  =  NSError.init(domain: "StromStreets", code: 100, userInfo: [NSLocalizedDescriptionKey:"NO_INTERNET_CONNECTION"]) as Error
//            completionBlock!(nil, err, 100)
//            return
//        }
        
        let  requestDict = params
        
        //>>>>>>>>>>> create request
        let url = requestURL(method, apiName: apiName, parameterDict: requestDict)
        
        print("Request Url:\(url.absoluteString)")
        
        print("Param :\(requestDict)")
        
        var request = URLRequest(url: url)
        request.httpMethod = methodName(method)
    
       
      //  if apiName == DEVELOPMENT_WEBSERVICES_BASEURL + "user/uploadMedia"{
      //          request.addValue("\(defaults.value(forKey: _ACCESS_TOKEN) as! String)", forHTTPHeaderField: "token")
      //  }
                
       // request.setValue("application/json", forHTTPHeaderField: "accept")
       // request.setValue("multipart/form-data", forHTTPHeaderField: "Content-Type")
     
        let tokenData = UserDefaults.standard.string(forKey: "tokenData")
//        request.addValue("Token \(tokenData ?? "")", forHTTPHeaderField: "Authorization")

        request.addValue("Bearer \(tokenData ?? "")", forHTTPHeaderField: "Authorization")

        print("Request Dict:  \( requestDict)")
        
        let boundary = "Boundary-\(UUID().uuidString)"
        request.setValue("multipart/form-data; boundary=\(boundary)", forHTTPHeaderField: "Content-Type")
        
       // request.httpBody = ServiceHelper.createMultipleBodyWithArray(dictValue: params, boundary: boundary)
        let httpBody = ServiceHelper.createMultipartBody(images: images, boundary: boundary, parameters: params)
            request.httpBody = httpBody
        DispatchQueue.main.async {
            
          //  showLoader()
        }
                
        request.perform(hudType: loadingIndicatorType.default) { (responseObject: AnyObject?, error: Error?, httpResponse: HTTPURLResponse?) in
            
            DispatchQueue.main.async {
         //   hideLoader()
            }
            
            
            if let responseDict = responseObject as? Dictionary<String,Any> {
                Debug.log("RESPONSE:----------->>>>> \n\n\n\n\(responseDict.toJsonString())\n\n\n\n")
            } else {
                Debug.log("RESPONSE:------------>>>>>>  Not able to print response ")
            }
            
            guard let block = completionBlock else {
                return
            }
            
            DispatchQueue.main.async(execute: {
                
                guard let httpResponse = httpResponse else {
                    block(responseObject, error, 9999)
                    return
                }
                                
                if responseObject != nil {
                    if let responseCode =  responseObject!["responseCode"]{
                        
                        guard responseCode != nil else {
                            let err  =  NSError.init(domain: "com.strom", code: 100, userInfo: nil) as Error
                            block(responseObject, err, 100)
                            return
                        }
                        
                        if responseCode as! Int == 501 {
                            if let data = responseObject!["responseMessage"]  {
                                MessageView.showMessage(message: data as! String, time: 4.0, verticalAlignment: .bottom)
                            }
                        } else if responseCode as! Int == 404 {
                            if let data = responseObject!["responseMessage"]  {
                                MessageView.showMessage(message: data as! String, time: 4.0, verticalAlignment: .bottom)
                            }
                            block(responseObject, error, responseCode as! Int)
                            ServiceHelper.perform(#selector(sessionExpired), with: nil, afterDelay: 4.0)
                            
                        } else if responseCode as! Int == 405 {
                            
                            if let data = responseObject!["responseMessage"]  {
                                MessageView.showMessage(message: data as! String, time: 4.0, verticalAlignment: .bottom)
                            }
                            block(responseObject, error, responseCode as! Int)
                            ServiceHelper.perform(#selector(sessionExpired), with: nil, afterDelay: 4.0)
                            
                        } else {
                            block(responseObject, error, responseCode as! Int)
                        }
                    } else {
                        block(responseObject, error, httpResponse.statusCode)
                    }
                } else {
                    block(responseObject, error, httpResponse.statusCode)
                }
            })
        }
        
    }
    
    
    
    @objc class func sessionExpired(){
        
      //  UserDefaults.removeObject(forKey: _ACCESS_TOKEN)
    
    }
        
    class fileprivate func requestURL(_ method: MethodType, apiName: String, parameterDict: [String: Any]) -> URL {
        
        let urlString = AppConfiguration.shared.apiURL(apiName)
        
//        let urlString = webApiBaseURL + apiName
        switch method {
        case .get:
            return getURL(apiName, parameterDict: parameterDict)
            
        case .post: fallthrough
        case .put: fallthrough
        case .patch: fallthrough
        case .delete: fallthrough
        default: return URL(string: urlString)!
        }
    }
    
    //MARK:- Private Functions >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
    
    class fileprivate func methodName(_ method: MethodType)-> String {
        
        switch method {
        case .get: return "GET"
        case .post: return "POST"
        case .delete: return "DELETE"
        case .put: return "PUT"
        case .patch: return "PATCH"
            
        }
    }
    
  
    class private  func createMultipartBody(images: [UIImage], boundary: String, parameters: [String: Any]) -> Data {
        var body = Data()

        // Add parameters to the body
        for (key, value) in parameters {
            body.append("--\(boundary)\r\n".data(using: .utf8)!)
            body.append("Content-Disposition: form-data; name=\"\(key)\"\r\n\r\n".data(using: .utf8)!)
            body.append("\(value)\r\n".data(using: .utf8)!)
        }

        // Add images to the body
        for (index, image) in images.enumerated() {
            guard let imageData = image.jpegData(compressionQuality: 0.8) else { continue }
            body.append("--\(boundary)\r\n".data(using: .utf8)!)
            body.append("Content-Disposition: form-data; name=\"images[]\"; filename=\"image\(index).jpg\"\r\n".data(using: .utf8)!)
            body.append("Content-Type: image/jpeg\r\n\r\n".data(using: .utf8)!)
            body.append(imageData)
            body.append("\r\n".data(using: .utf8)!)
        }

        // Close the boundary
        body.append("--\(boundary)--\r\n".data(using: .utf8)!)

        return body
    }
    class private func createMultipleBodyWithArray(dictValue : Dictionary<String,Any>,boundary : String) -> Data{
        let body = NSMutableData()
        for (key, value) in dictValue {
            if (value is String || value is NSString) {
                body.appendString("--\(boundary)\r\n")
                body.appendString("Content-Disposition: form-data; name=\"\(key)\"\r\n\r\n")
                body.appendString("\(value)\r\n")
            } else if (value is Int || value is NSInteger){
                body.appendString("--\(boundary)\r\n")
                body.appendString("Content-Disposition: form-data; name=\"\(key)\"\r\n\r\n")
                body.appendString("\(value)\r\n")
            } else if (value is UIImage) {
                body.appendString("--\(boundary)\r\n")
                let mimetype = "image/jpg"
                let data = (value as! UIImage).jpegData(compressionQuality: 0.1) //UIImageJPEGRepresentation(value as! UIImage,0.1)
                body.appendString("Content-Disposition: form-data; name=\"\(key)\"; filename=\"\("\(NSDate().timeIntervalSince1970)image.jpg")\"\r\n")
                body.appendString("Content-Type: \(mimetype)\r\n\r\n")
                body.append(data!)
                body.appendString("\r\n")
            } else if (value is Data) {
                if value as? Data != nil {
                    body.appendString("--\(boundary)\r\n")
                    let mimetype = "video/mp4"
                    body.appendString("Content-Disposition: form-data; name=\"\(key)\"; filename=\"\(NSDate().timeIntervalSince1970)video.mp4\"\r\n")
                    body.appendString("Content-Type: \(mimetype)\r\n\r\n")
                    body.append(value as! Data)
                    body.appendString("\r\n")
                }
            } else if(value is URL) {
                let url = value as! URL
                body.appendString("--\(boundary)\r\n")
                let mimetype = url.mimeTypeForPath()
                body.appendString("Content-Disposition: form-data; name=\"\(key)\"; filename=\"\(NSDate().timeIntervalSince1970).\(url.pathExtension)\"\r\n")
                body.appendString("Content-Type: \(mimetype)\r\n\r\n")
                do {
                    let data = try Data.init(contentsOf: url)
                    body.append(data)
                } catch {
                }
                body.appendString("\r\n")
            } else if (value is Bool){
                body.appendString("--\(boundary)\r\n")
                body.appendString("Content-Disposition: form-data; name=\"\(key)\"\r\n\r\n")
                body.appendString("\(value)\r\n")
            } else if (value is Array<String>) {
                let arr = value as? Array<String>
                var indexNumber = 0
                for index in arr! {
                    body.appendString("--\(boundary)\r\n")
                    body.appendString("Content-Disposition: form-data; name=\"\(key)[\(indexNumber)]\"\r\n\r\n")
                    //body.appendString("\(index)\r\n")
                    body.appendString(index)
                    body.appendString("\r\n")
                    indexNumber += 1
                }
            } else if (value is Array<Data>){
                let arr = value as? Array<Data>
                var indexNumber = 0
                for index in arr! {
                    body.appendString("--\(boundary)\r\n")
                    let mimetype = "image/jpg"
                    body.appendString("Content-Disposition: form-data; name=\"\(key)[\(indexNumber)]\"; filename=\"\("\(NSDate().timeIntervalSince1970)image.jpg")\"\r\n")
                    body.appendString("Content-Type: \(mimetype)\r\n\r\n")
                    body.append(index)
                    body.appendString("\r\n")
                    indexNumber += 1
                }
            } else if (value is Array<UIImage>){
                let arr = value as? Array<UIImage>
                var indexNumber = 0
                for index in arr! {
                    body.appendString("--\(boundary)\r\n")
                    let mimetype = "image/jpg"
                    body.appendString("Content-Disposition: form-data; name=\"\(key)[\(indexNumber)]\"; filename=\"\("\(NSDate().timeIntervalSince1970)image.jpg")\"\r\n")
                    body.appendString("Content-Type: \(mimetype)\r\n\r\n")
                    //let data = (value as! UIImage).jpegData(compressionQuality: 0.1)
                    body.append((index as! UIImage).jpegData(compressionQuality: 0.1)!)
                    body.appendString("\r\n")
                    indexNumber += 1
                }
            } else if (value is Array<Dictionary<String, Any>>){
                let arr = value as? Array<Dictionary<String, Any>>
                var indexNumber = 0
                for index in arr! {
                    for (newKey, newValue) in index {
                        if (newValue is String || newValue is NSString){
                            body.appendString("--\(boundary)\r\n")
                            body.appendString("Content-Disposition: form-data; name=\"\(key)[\(indexNumber)]\(newKey)\"\r\n\r\n")
                            body.appendString("\(newValue)\r\n")
                        } else if (newValue is Bool){
                            body.appendString("--\(boundary)\r\n")
                            body.appendString("Content-Disposition: form-data; name=\"\(key)[\(indexNumber)]\(newKey)\"\r\n\r\n")
                            body.appendString("\(newValue)\r\n")
                        } else if (newValue is UIImage) {
                            body.appendString("--\(boundary)\r\n")
                            let mimetype = "image/jpg"
                           // let data = UIImageJPEGRepresentation(newValue as! UIImage,0.1)
                            let data = (newValue as! UIImage).jpegData(compressionQuality: 0.1)
                            body.appendString("Content-Disposition: form-data; name=\"\(key)[\(indexNumber)]\(newKey)\"; filename=\"\("\(NSDate().timeIntervalSince1970)image.jpg")\"\r\n")
                            body.appendString("Content-Type: \(mimetype)\r\n\r\n")
                            body.append(data!)
                            body.appendString("\r\n")
                        } else if (newValue is Data){
                            
                            if newValue as? Data != nil {
                                body.appendString("--\(boundary)\r\n")
                                let mimetype = "video/mp4"
                                body.appendString("Content-Disposition: form-data; name=\"\(key)[\(indexNumber)]\(newKey)\"; filename=\"\("\(NSDate().timeIntervalSince1970)video.mp4")\"\r\n")
                                body.appendString("Content-Type: \(mimetype)\r\n\r\n")
                                body.append(newValue as! Data)
                                body.appendString("\r\n")
                            }
                            
                        } else if(value is URL){
                            
                            let url = value as! URL
                            body.appendString("--\(boundary)\r\n")
                            let mimetype = url.mimeTypeForPath()
                            body.appendString("Content-Disposition: form-data; name=\"\(key)[\(indexNumber)]\(newKey)\"; filename=\"\(NSDate().timeIntervalSince1970).\(url.pathExtension)\"\r\n")
                            body.appendString("Content-Type: \(mimetype)\r\n\r\n")
                            do {
                                let data = try Data.init(contentsOf: url)
                                body.append(data)
                            } catch {
                                
                            }
                            body.appendString("\r\n")
                        }
                        
                        else if (newValue is Dictionary<String, Any>){
                            let dict = newValue as! Dictionary<String, Any>
                            for (newkey1, newValue1) in dict {
                                if (newValue1 is String || newValue1 is NSString){
                                    body.appendString("--\(boundary)\r\n")
                                    body.appendString("Content-Disposition: form-data; name=\"\(key)[\(indexNumber)][\(newKey)]\(newkey1)\"\r\n\r\n")
                                    body.appendString("\(newValue1)\r\n")
                                }else if (newValue1 is Bool){
                                    body.appendString("--\(boundary)\r\n")
                                    body.appendString("Content-Disposition: form-data; name=\"\(key)[\(indexNumber)][\(newKey)]\(newkey1)\"\r\n\r\n")
                                    body.appendString("\(newValue1)\r\n")
                                }else if (newValue1 is UIImage) {
                                    body.appendString("--\(boundary)\r\n")
                                    let mimetype = "image/jpg"
                                    let data = (newValue1 as! UIImage).jpegData(compressionQuality: 0.1)
                                    //let data = UIImageJPEGRepresentation(newValue1 as! UIImage,0.1)
                                    body.appendString("Content-Disposition: form-data; name=\"\(key)[\(indexNumber)][\(newKey)]\(newkey1)\"; filename=\"\("\(NSDate().timeIntervalSince1970)image.jpg")\"\r\n")
                                    body.appendString("Content-Type: \(mimetype)\r\n\r\n")
                                    body.append(data!)
                                    body.appendString("\r\n")
                                }
                            }
                        }
                    }
                    indexNumber += 1
                }
            }else if (value is Dictionary<String, Any>){
                
                let dataDict = value as! Dictionary<String, Any>
                
                for (newKey, newValue) in dataDict {
                    if (newValue is String || newValue is NSString){
                        body.appendString("--\(boundary)\r\n")
                        body.appendString("Content-Disposition: form-data; name=\"[\(key)][\(newKey)]\"\r\n\r\n")
                        body.appendString("\(newValue)\r\n")
                    }else if (newValue is Bool){
                        body.appendString("--\(boundary)\r\n")
                        body.appendString("Content-Disposition: form-data; name=\"[\(key)][\(newKey)]\"\r\n\r\n")
                        body.appendString("\(newValue)\r\n")
                    }else if (newValue is UIImage) {
                        body.appendString("--\(boundary)\r\n")
                        let mimetype = "image/jpg"
                      //  let data = UIImageJPEGRepresentation(newValue as! UIImage,0.1)
                         let data = (newValue as! UIImage).jpegData(compressionQuality: 0.1)
                        body.appendString("Content-Disposition: form-data; name=\"[\(key)][\(newKey)]\"; filename=\"\("\(NSDate().timeIntervalSince1970)image.jpg")\"\r\n")
                        body.appendString("Content-Type: \(mimetype)\r\n\r\n")
                        body.append(data!)
                        body.appendString("\r\n")
                    }
                }
            }
        }
        body.appendString("--\(boundary)--\r\n")
        return body as Data
    }
    
    class fileprivate func getURL(_ apiName: String, parameterDict: [String: Any]) -> URL {
        
        var urlString = AppConfiguration.shared.apiURL(apiName)

//        var urlString = webApiBaseURL + apiName
        var isFirst = true
        
        for key in parameterDict.keys {
            
            let object = parameterDict[key]
            
            if object is NSArray {
                
                let array = object as! NSArray
                for eachObject in array {
                    var appendedStr = "&"
                    if (isFirst == true) {
                        appendedStr = "?"
                    }
                    urlString += appendedStr + (key) + "=" + (eachObject as! String)
                    isFirst = false
                }
                
            } else {
                var appendedStr = "&"
                if (isFirst == true) {
                    appendedStr = "?"
                }
                let parameterStr = parameterDict[key] as! String
                urlString += appendedStr + (key) + "=" + parameterStr
            }
            
            isFirst = false
        }
        
        let strUrl = urlString.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed)
        
        //let strUrl = urlString.addingPercentEscapes(using: String.Encoding.utf8)
        
        return URL(string:strUrl!)!
    }
}


extension URLRequest {
    
    func perform(hudType: loadingIndicatorType, completionBlock: @escaping (AnyObject?, Error?, HTTPURLResponse) -> Void) {
        
        let config = URLSessionConfiguration.default // Session Configuration
        let session = URLSession(configuration: config) // Load configuration into Session
        
        let task = session.dataTask(with: self, completionHandler: {
            data, response, error in
            
            do {
                if data != nil {
                    let result = try JSONSerialization.jsonObject(with: data!, options: .mutableContainers)
                    // print ("response json ==\(result)")
                    
                    let responseString = NSString(data: data!, encoding: String.Encoding.utf8.rawValue)
                    Debug.log("responseString = \(responseString!)")
                    
                    
                    completionBlock(result as AnyObject?, error, response as! HTTPURLResponse)
                    
                } else {
                    if response != nil{
                        completionBlock(nil, error, response as! HTTPURLResponse)
                    }
                    
                }
            } catch {
                completionBlock(nil, error, response as! HTTPURLResponse)
            }
            
        })
        task.resume()
    }
}

extension Dictionary {
    func toData() -> Data {
        return try! JSONSerialization.data(withJSONObject: self, options: [])
    }
    
    func toJsonString() -> String {
        let jsonData = try! JSONSerialization.data(withJSONObject: self, options: JSONSerialization.WritingOptions.prettyPrinted)
        let jsonString = NSString(data: jsonData, encoding: String.Encoding.utf8.rawValue)! as String
        return jsonString
    }
}



/// - returns:                Returns the mime type if successful. Returns application/octet-stream if unable to determine mime type.
extension URL {
    func mimeTypeForPath() -> String {
        let pathExtension = self.pathExtension
        
        print(" path extention  :\(pathExtension)")
        if let uti = UTTypeCreatePreferredIdentifierForTag(kUTTagClassFilenameExtension, pathExtension as NSString, nil)?.takeRetainedValue() {
            if let mimetype = UTTypeCopyPreferredTagWithClass(uti, kUTTagClassMIMEType)?.takeRetainedValue() {
                return mimetype as String
            }
        }
        return "application/octet-stream"
    }
}

