//
//  SearchPopUpViewController.swift
//  DMSApps
//
//  Created by mac on 07/05/24.
//

import UIKit

protocol SearchItemSelection{
    
    func selectedItemCat(SelectedCat:String,SelectedSubCat:String,SelectedItem:String,SelectedType:String)
    
}

class SearchPopUpViewController: UIViewController {
    var searchTextData = ""
    
    @IBOutlet weak var SearchTextField: UITextField!
    @IBOutlet weak var tableView: UITableView!
    var SearchModel:[String] = []
    private var searchTimer: Timer?

    @IBOutlet weak var UserNameLbl: UILabel!
    var delegate: SearchItemSelection?
    override func viewDidLoad() {
        super.viewDidLoad()

        self.SearchTextField.delegate = self
        self.SearchTextField.becomeFirstResponder()
        self.SearchTextField.placeholder = "Search For Category, Sub-Category, Item"
        tableView.register(UINib(nibName: "SearchPopUpTableViewCell", bundle: nil), forCellReuseIdentifier: "SearchPopUpTableViewCell")
        tableView.delegate = self
        tableView.dataSource = self
        UserNameLbl.text = singleton().CardName
        AllOrdersList()
        // Do any additional setup after loading the view.
    }
 
    @IBAction func CrossBttnAction(_ sender: UIButton) {
        
        self.dismiss(animated: false)
        
    }
}
 

extension SearchPopUpViewController : UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return SearchModel.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
     //   let cell = tableView.dequeueReusableCell(withIdentifier: "SearchPopUpTableViewCell", for: indexPath) as! SearchPopUpTableViewCell
       
//        cell.NameLbl.text = SearchModel[indexPath.row].Name
//        cell.TypeLbl.text = SearchModel[indexPath.row].TypeName
//        cell.OffersView.isHidden = true
        
//        if SearchModel[indexPath.row].DMS_Offer_Status == "0"{
//            cell.OffersView.isHidden = true
//            cell.DiscountAmtLbl.text = ""
//        }else{
//            cell.OffersView.isHidden = false
//            cell.DiscountAmtLbl.text = SearchModel[indexPath.row].DMS_Offer_Discount + "%Off"
//
//        }
        
        
//        let imageURLString = DEVELOPMENT_WEBSERVICES_BASEURL + SearchModel[indexPath.row].ItemImage
//        if SearchModel[indexPath.row].ItemImage.isEmpty {
//                    // Set the placeholder image if the image URL is empty
//                    cell.ImageItem.image = UIImage(named: "NoImgIcon")
//                } else if let imageURL = URL(string: imageURLString) {
//                    cell.imageURL = imageURL
//                    URLSession.shared.dataTask(with: imageURL) { [weak self, weak cell] data, response, error in
//                        guard let self = self, let cell = cell else { return }
//                        if let error = error {
//                            print("Error loading image: \(error.localizedDescription)")
//                            DispatchQueue.main.async {
//                                cell.ImageItem.image = UIImage(named: "NoImgIcon")
//                            }
//                            return
//                        }
//                        if let data = data, let image = UIImage(data: data) {
//                            // Ensure this cell has not been reused for another item
//                            if cell.imageURL == imageURL {
//                                DispatchQueue.main.async {
//                                    cell.ImageItem.image = image
//                                }
//                            }
//                        } else {
//                            DispatchQueue.main.async {
//                                cell.ImageItem.image = UIImage(named: "NoImgIcon")
//                            }
//                        }
//                    }.resume()
//                }

//        return cell
        return UITableViewCell()
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        
        self.dismiss(animated: true)
    //    self.delegate?.selectedItemCat(SelectedCat: SearchModel[indexPath.row].Name, SelectedSubCat: SearchModel[indexPath.row].Name, SelectedItem: SearchModel[indexPath.row].id, SelectedType: SearchModel[indexPath.row].TypeName)

//        let newItem: [String: Any] = [
//                "Type": SearchModel[indexPath.row].TypeName,
//                "Name": SearchModel[indexPath.row].Name,
//                "Image": SearchModel[indexPath.row].ItemImage,
//                "Code":SearchModel[indexPath.row].id
//                ]
//              
        // Check if the new item's name already exists in the array
//        if !singleton().SearchedData.contains(where: { ($0["Name"] as? String) == newItem["Name"] as? String }) {
//         //   singleton().SearchedData.append(newItem)
//            singleton().SearchedData.insert(newItem, at: 0)
//        }
        
        //   singleton().SearchedData.append(newItem)
        
        //   UserDefaults.standard.set((singleton().SearchedData), forKey: "MySearchedDataAll")        
        //   Save singleton().itemarr to UserDefaults
        
//        
//        if let encodedData = try? NSKeyedArchiver.archivedData(withRootObject: singleton().SearchedData, requiringSecureCoding: false) {
//            UserDefaults.standard.set(encodedData, forKey: "MySearchedDataAll")
//        }

        
    }
 
    func tableView(_ tableView: UITableView, willDisplay cell: UITableViewCell, forRowAt indexPath: IndexPath) {
        
        
       
    }
}


//MARK:- UITextFieldDelegate

extension SearchPopUpViewController : UITextFieldDelegate {
    
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        // Update the search query
        if let text = textField.text as NSString? {
            searchTextData = text.replacingCharacters(in: range, with: string)
        }

        // Cancel the previous timer
        searchTimer?.invalidate()
         // Set a new timer to make the API call after a brief delay (e.g., 0.5 seconds)
        searchTimer = Timer.scheduledTimer(withTimeInterval: 1, repeats: false) { [weak self] _ in
 
         self?.AllOrdersList()
          
      }
        return true
    }
    
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        textField.resignFirstResponder()
        return true
    }
    
}
extension SearchPopUpViewController {
    
    
    func AllOrdersList(){
 
        let requestDic = [
          
            "Search": searchTextData
                        
            ]  as [String : Any]
 
        self.showLoader()
        Debug.log("request  ==\(requestDic)")

        ServiceHelper.request(requestDic, method: .post, apiName: API_SEARCH_CAT_ITEMS, hudType: .simple) {(result, error, code) in
            
            self.hideLoader()
            
            if result == nil{  AlertController.alert(title: "", message: "Something went wrong.");return}
            
            let responseDict = result as! [String:Any]
            let responseCode = responseDict.validatedValue("status", expected: 0 as AnyObject) as! Int
            let responseMessagefromServer = responseDict.validatedValue("message", expected: "" as AnyObject) as! String
            if responseCode == 200
            {
                
                self.SearchModel.removeAll()
                let resultsTempDict = responseDict.validatedValue("data", expected: [[:]] as AnyObject) as! [[String : Any]]
              //  self.SearchModel.append(contentsOf: ItemModelClass.ItemsList(responseArray: resultsTempDict))
 
                self.tableView.reloadData()
                
                Debug.log("Response  ==\(responseDict)")
            }
            else
            {
                AlertController.alert(message: responseMessagefromServer)
            }
        }
    }
    
}
