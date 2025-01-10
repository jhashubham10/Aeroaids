//
//  CustomerListViewController.swift
//  ledure
//
//  Created by Abhay on 25/11/24.
//

import UIKit

class CustomerListViewController: UIViewController {

    var nav: UINavigationController?
    var beatPlanList = [BeatListModel]()
    var filteredEmployees: [BeatListModel] = []
    var updatedText = ""
    private var searchTimer: Timer?
    @IBOutlet weak var mainVw: UIView!
    @IBOutlet weak var tableview: UITableView!
    @IBOutlet weak var searchVw: UIView!
    @IBOutlet weak var SearchTextField: UITextField!
    @IBOutlet weak var sortBtn: UIButton!
    
    
    override func viewDidLoad() {
        super.viewDidLoad()

        
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        tableview.register(UINib(nibName: "CustomerListTableViewCell", bundle: nil), forCellReuseIdentifier: "CustomerListTableViewCell")
        searchVw.setCorner(borderWidth: 1, borderColor: AppColor.greenThemeColor?.cgColor, cornerRadius: searchVw.frame.height/6)
        customerListApi()
        mainVw.roundTwoCorners(cornerRadius: 40, corners: [.layerMaxXMinYCorner,.layerMinXMinYCorner])
    }
    @IBAction func dismissActn(_ sender: Any) {
        dismiss(animated: false)
    }
    

}
extension CustomerListViewController: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if filteredEmployees.count == 0 {
            tableView.setEmptyView(image: "No_Data")
        }else{
            tableView.restore()
            return filteredEmployees.count
        }
        return 0
            }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "CustomerListTableViewCell", for: indexPath) as! CustomerListTableViewCell
        if !filteredEmployees.isEmpty {
            cell.titleLbl.text = filteredEmployees[indexPath.item].CardName
        }
        return cell
    }
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        print("the selected indexpath is\(indexPath.row)")
        dismiss(animated: false) {
            let vc = BusinessListDetailViewController.instantiate(fromAppStoryboard: .Customer)
            vc.cardCode = self.filteredEmployees[indexPath.item].CardCode
            vc.isFromOrderModule = true
            self.nav?.pushViewController(vc, animated: false)
        }
    }
}
extension CustomerListViewController {
    func customerListApi() {
        let requestDic = [
                          "SalesEmployeeCode": singleton().SalesEmployeeCode,
                          ]  as [String : Any]
        print(requestDic)
        Debug.log("Req is  ==\(requestDic)")

        ServiceHelper.request(requestDic, method: .post, apiName: API_beatPlanDropList, hudType: .simple) {(result, error, code) in

            if result == nil{  AlertController.alert(title: "", message: "Something went wrong.");return}
            
            let responseDict = result as! [String:Any]
            let responseCode = responseDict.validatedValue("status", expected: "" as AnyObject) as! String
            let responseMessagefromServer = responseDict.validatedValue("message", expected: "" as AnyObject) as! String
            if responseCode == String(200)
            {
                
                let resultsTempDict = responseDict.validatedValue("data", expected: [[:]] as AnyObject) as! [[String : Any]]
                self.beatPlanList.removeAll()
               
                self.beatPlanList = BeatListModel.beatListData(responseArray: resultsTempDict)
                self.filteredEmployees = self.beatPlanList
                self.tableview.reloadData()
                Debug.log("Response  ==\(responseDict)")
            }
            else
            {
                AlertController.alert(message: responseMessagefromServer)
            }
        }
    }
}

    extension CustomerListViewController : UITextFieldDelegate {
        
        func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
            // Update the search query
            if let text = SearchTextField.text as NSString? {
                updatedText = text.replacingCharacters(in: range, with: string)
            }
            
            // Cancel the previous timer
            searchTimer?.invalidate()
             // Set a new timer to make the API call after a brief delay (e.g., 0.5 seconds)
            searchTimer = Timer.scheduledTimer(withTimeInterval: 1, repeats: false) { [weak self] _ in
                guard let self = self else { return }
                if self.updatedText == "" {
                    self.filteredEmployees = beatPlanList
                       } else {
                           filteredEmployees = self.beatPlanList.filter { employee in
                               employee.CardName.lowercased().contains(self.updatedText.lowercased()) ||
                               employee.CardCode.lowercased().contains(self.updatedText.lowercased())
                           }
                       }
                tableview.reloadData()
              
          }
            return true
        }
        
        func textFieldShouldReturn(_ textField: UITextField) -> Bool {
            textField.resignFirstResponder()
            return true
        }
        
    }

