//
//  StaticScreenViewController.swift
//  DMSApp
//
//  Created by mac on 06/02/24.
//

import UIKit

class StaticScreenViewController: UIViewController {

    @IBOutlet weak var TitleTextLabel: UILabel!
    @IBOutlet weak var HeadingtextLabel: UILabel!
    @IBOutlet weak var ValuedataText: UITextView!

    var isFromBeforeLogin = false
    var isFromTermCondtion = false
    override func viewDidLoad() {
        super.viewDidLoad()
        
        if isFromTermCondtion{
            TitleTextLabel.text = ""//Terms of Use"
            HeadingtextLabel.text = ""//"Terms of Use"
        }else{
            TitleTextLabel.text = ""//"About Us"
            HeadingtextLabel.text = ""//"About Us"
        }
       
        
        if isFromBeforeLogin == true{
            self.StaticScreenDataBeforeLogin()
        }else{
            self.StaticScreenData()

        }
        // Do any additional setup after loading the view.
    }
    

    @IBAction func back(_ sender: UIButton) {
        self.navigationController?.popViewController(animated: true)
    }

}
extension StaticScreenViewController{
    
    
    func StaticScreenDataBeforeLogin(){
        
        var requestDic = [String:Any]()
        
        self.showLoader()
        Debug.log("Req is  ==\(requestDic)")
        
        ServiceHelper.request(requestDic, method: .get, apiName: API_STATIC_TERM_USE, hudType: .simple) {(result, error, code) in
            
            self.hideLoader()
            
            if result == nil{  AlertController.alert(title: "", message: "Something went wrong.");return}
            
            let responseDict = result as! [String:Any]
            let responseCode = responseDict.validatedValue("status", expected: 0 as AnyObject) as! Int
            let responseMessagefromServer = responseDict.validatedValue("message", expected: "" as AnyObject) as! String
            if responseCode == 200
            {
                
                let resultsTempDict = responseDict.validatedValue("data", expected: [[:]] as AnyObject) as! [[String : Any]]

                let termConitionsDesc = resultsTempDict[0].validatedValue("description", expected: "" as AnyObject) as! String
                
                    self.TitleTextLabel.text = "Terms of Use"
                    self.HeadingtextLabel.text = "Terms of Use"
                    self.ValuedataText.text = termConitionsDesc
               
                    Debug.log("Response  ==\(responseDict)")
                
            }
            else
            {
              //  AlertController.alert(message: responseMessagefromServer)
            }
        }
    }
    func StaticScreenData(){
        
        var requestDic = [String:Any]()
                
        requestDic = [
            "SalesEmployeeCode": singleton().SalesEmployeeCode
        ]  as [String : Any]
        
        self.showLoader()
        Debug.log("Req is  ==\(requestDic)")
        
        ServiceHelper.request(requestDic, method: .post, apiName: API_APP_SETTINGS, hudType: .simple) {(result, error, code) in
            
            self.hideLoader()
            
            if result == nil{  AlertController.alert(title: "", message: "Something went wrong.");return}
            
            let responseDict = result as! [String:Any]
            let responseCode = responseDict.validatedValue("status", expected: 0 as AnyObject) as! Int
            let responseMessagefromServer = responseDict.validatedValue("message", expected: "" as AnyObject) as! String
            if responseCode == 200
            {
                
                let resultsTempDict = responseDict.validatedValue("data", expected: [[:]] as AnyObject) as! [[String : Any]]

                let termCondtion = resultsTempDict[0].validatedValue("term_condition", expected: [[:]] as AnyObject) as! [[String : Any]]
                let termConitionsDesc = termCondtion[0].validatedValue("description", expected: "" as AnyObject) as! String
                
                let AboutUS = resultsTempDict[0].validatedValue("about_us", expected: [[:]] as AnyObject) as! [[String : Any]]
                let AboutUsDesc = AboutUS[0].validatedValue("description", expected: "" as AnyObject) as! String
                
                if self.isFromTermCondtion{
                    self.TitleTextLabel.text = "Terms of Use"
                    self.HeadingtextLabel.text = ""//"Terms of Use"
                    self.ValuedataText.text = termConitionsDesc
                }else{
                    self.TitleTextLabel.text = "About Us"
                    self.HeadingtextLabel.text = ""//"About Us"
                    self.ValuedataText.text = AboutUsDesc

                }
                Debug.log("Response  ==\(responseDict)")
                
            }
            else
            {
              //  AlertController.alert(message: responseMessagefromServer)
            }
        }
    }
}
