//
//  AlertHelper.swift
//  Talentio
//
//  Created by BizBrolly on 27/09/22.
//

import UIKit

private struct AlertData {
    static var okayCancelApp:[String] { return  ["OK","Cancel"] }
    static var okayCancel:[String] { return  ["Grant permission","Cancel"] }
    static var okay:[String] { return  ["OK"] }

}

class AlertHelper: NSObject {
    
    static var applicationName:String {
        
     return "Ledure Galaxy"
    }

    static var instagramString : String {
        return "Login with Instagram"
    }
    
    static func showActionSheet(onController controller:UIViewController? = nil, message:String, actions:[String], completion:((_ index: Int?) -> (Void))?) -> Void {
        
        let alertController = UIAlertController(title: nil,
                                                message: message,
                                                preferredStyle: .actionSheet)
        
        for (index,item) in actions.enumerated() {
            let action = UIAlertAction(title: item,
                                       style: .default,
                                       handler: { _ in
                                        completion?(index)
            })
            alertController.addAction(action)
        }
        
        let cancel = UIAlertAction(title: "Cancel",
                                   style: .cancel,
                                   handler:nil)
        alertController.addAction(cancel)
        
        AlertHelper.show(alert: alertController, onController: controller)
    }
    
    static func showAlertInstagram(onController controller:UIViewController? = nil, title alertTitle:String = AlertHelper.instagramString, message alertMessage:String, actions:[String] = ["Login"], withCancel:Bool = false, completion:((_ index: Int?) -> (Void))? = nil) -> Void {
        let alertController = UIAlertController(title: alertTitle,
                                                message: alertMessage,
                                                preferredStyle: .alert)
        
        for (index,item) in actions.enumerated() {
            
            let action = UIAlertAction(title: item,
                                       style: .default,
                                       handler: { _ in
                                        DispatchQueue.main.async { completion?(index) }
            })
            
            alertController.addAction(action)
        }
        
        if withCancel {
            
            let cancel = UIAlertAction(title: ("Not now"),
                                       style: .cancel,
                                       handler:nil)
            alertController.addAction(cancel)
        }
        
        AlertHelper.show(alert: alertController, onController: controller)
    }
    
  
    
    static func showAlert(onController controller:UIViewController? = nil, title alertTitle:String = AlertHelper.applicationName, message alertMessage:String, actions:[String] = ["OK"], withCancel:Bool = false, completion:((_ index: Int?) -> (Void))? = nil) -> Void {
        let alertController = UIAlertController(title: alertTitle,
                                                message: alertMessage,
                                                preferredStyle: .alert)
        
        for (index,item) in actions.enumerated() {
            
            let action = UIAlertAction(title: item,
                                       style: .default,
                                       handler: { _ in
                                        DispatchQueue.main.async { completion?(index) }
            })
            
            alertController.addAction(action)
        }
        
        if withCancel {
            
            let cancel = UIAlertAction(title: ("Cancel"),
                                       style: .cancel,
                                       handler:nil)
            alertController.addAction(cancel)
        }
        
        AlertHelper.show(alert: alertController, onController: controller)
    }
  
    
    class func showOkCancel(message alertMessage:String,  _ okClosure: @escaping (() -> Void)) {
    
        showAlert(message: alertMessage, actions: AlertData.okayCancel) { (index)  in
            
            if index == 0 {
                
                DispatchQueue.main.async {
                    okClosure()
                    UIApplication.shared.openURL(URL(string: UIApplication.openSettingsURLString)!)
                }
            } else if index == 1 {
                DispatchQueue.main.async {
                    okClosure()
                   
                }
                
            }
        }
    }
    
    class func showOkCancelApp(message alertMessage:String,  _ okClosure: @escaping (() -> Void)) {
    
        showAlert(message: alertMessage, actions: AlertData.okayCancelApp) { (index)  in
            
            if index == 0 {
                
                DispatchQueue.main.async {
                    okClosure()
                   
                }
            }
        }
    }
    
    class func showOkCancelWithInsta(message alertMessage:String,  _ okClosure: @escaping (() -> Void)) {
        
        showAlertInstagram(message: alertMessage, actions: AlertData.okayCancel) { (index)  in
            
            if index == 0 {
                
                DispatchQueue.main.async {
                    
                    okClosure()
                }
            }
        }
    }
    
    class func showOk(message alertMessage:String,  _ okClosure: @escaping (() -> Void)) {
        
        showAlert(message: alertMessage, actions: AlertData.okay) { (_)  in
            
            DispatchQueue.main.async {
                
                okClosure()
            }
        }
    }

    class func showAlertTextEntry(onController controller:UIViewController? = nil, title alertTitle:String = AlertHelper.applicationName, message alertMessage:String, actions:[String] = ["OK"], placeholderText placeHolder:String = "Enter Text", keyboardType type:UIKeyboardType = .default, withCancel:Bool = false, completion:((_ buttonIndex:Int?, _ textField: UITextField) ->())?) {
        
        let alertController = UIAlertController(title: alertTitle, message: alertMessage, preferredStyle: UIAlertController.Style.alert)
        
        alertController.addTextField { (textField:UITextField) in
            textField.placeholder = placeHolder
            textField.keyboardType = type
            textField.tag = 1001
            for (index,item) in actions.enumerated() {
                
                let action = UIAlertAction(title: item,
                                           style: .default,
                                           handler:
                    { _ in
                        completion?(index,textField)
                })
                
                action.isEnabled = false
                alertController.addAction(action)
            }
            
            let cancel = UIAlertAction(title: ("Cancel"),
                                       style: .cancel,
                                       handler:nil)
            alertController.addAction(cancel)
            
            
            NotificationCenter.default.addObserver(forName: UITextField.textDidChangeNotification,
                                                   object: textField,
                                                   queue: OperationQueue.main) { (notification) in
                                                    
                                                    alertController.actions.forEach {
                                                        
                                                        if $0.style == UIAlertAction.Style.default {
                                                            
                                                            $0.isEnabled = (textField.text?.isEmpty == false)
                                                        }
                                                    }
            }
        }
        
        AlertHelper.show(alert: alertController, onController: controller)
    }
    
    //PRAGMA MARK: - Private -
    
    private static func show(alert: UIAlertController, onController controller: UIViewController? = nil) -> Void
    {
        let viewC = controller ?? self.topMostController()
        
        DispatchQueue.main.async {
            
            viewC?.present(alert, animated: false, completion: nil)
        }
    }
    
    static private func topMostController() -> UIViewController? {
        
        var topController = (UIApplication.shared.delegate as! AppDelegate).window?.rootViewController ?? UIApplication.shared.keyWindow?.rootViewController
        
        while ((topController?.presentedViewController) != nil) {
            
            topController = topController?.presentedViewController;
        }
        
        if let controller = AlertHelper.checkForNavigationController(topController) {
            
            return controller
        }
        
        if let childControllers = topController?.children,let controller = self.checkForNavigationController(childControllers.first) {
            
            return controller
        }
        
        return topController
    }
    
    static private func checkForNavigationController(_ controller:UIViewController?) -> UIViewController? {
        
        if let navC = controller as? UINavigationController {
            
            return navC.topViewController
        }
        
        return nil
    }
}


