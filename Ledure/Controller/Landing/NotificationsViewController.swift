//
//  NotificationsViewController.swift
//  DMSApp
//
//  Created by mac on 06/02/24.
//

import UIKit

class NotificationTableViewCell: UITableViewCell {
    
    @IBOutlet weak var ImageView: UIImageView!
    @IBOutlet weak var TitleLbl: UILabel!
    @IBOutlet weak var DateLbl: UILabel!
    
}

class NotificationsViewController: UIViewController {
    var SearchModel: [String] = []

    @IBOutlet weak var TableView: UITableView!
    override func viewDidLoad() {
        super.viewDidLoad()
        AllOrdersList()
        // Do any additional setup after loading the view.
    }
    

    @IBAction func BackBttnAction(_ sender: UIButton) {
        self.navigationController?.popViewController(animated: true)
    }
    

}
extension NotificationsViewController : UITableViewDelegate, UITableViewDataSource {
 
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
      
        if SearchModel.count == 0 {
            TableView.setEmptyView(image: "No_Data")
       }else{
           TableView.restore()
       }
        return SearchModel.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let cell = tableView.dequeueReusableCell(withIdentifier: "NotificationTableViewCell", for: indexPath) as! NotificationTableViewCell
        
//        cell.TitleLbl.text = SearchModel[indexPath.row].Title
//        cell.DateLbl.text = SearchModel[indexPath.row].datumDescription

        if indexPath.row == 0{
            cell.backgroundColor = UIColor(named: "ThemeLightColor")
        }
        return cell
             
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        
    
    }
}
extension NotificationsViewController {
    
    
    func AllOrdersList(){
 
        let requestDic = [
          
            "Emp": singleton().cardCode
                        
            ]  as [String : Any]
 
        self.showLoader()
        Debug.log("request  ==\(requestDic)")

        ServiceHelper.request(requestDic, method: .post, apiName: API_NOTIFICATION_ALL, hudType: .simple) {(result, error, code) in
            
            self.hideLoader()
            
            if result == nil{  AlertController.alert(title: "", message: "Something went wrong.");return}
            
            let responseDict = result as! [String:Any]
            let responseCode = responseDict.validatedValue("status", expected: 0 as AnyObject) as! Int
            let responseMessagefromServer = responseDict.validatedValue("message", expected: "" as AnyObject) as! String
            if responseCode == 200
            {
                
                self.SearchModel.removeAll()
                let resultsTempDict = responseDict.validatedValue("data", expected: [[:]] as AnyObject) as! [[String : Any]]
               // self.SearchModel.append(contentsOf: ItemModelClass.ItemsList(responseArray: resultsTempDict))
 
                self.TableView.reloadData()
                Debug.log("Response  ==\(responseDict)")
            }
            else
            {
                AlertController.alert(message: responseMessagefromServer)
            }
        }
    }
    
}
