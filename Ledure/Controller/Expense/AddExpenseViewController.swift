//
//  AddExpenseViewController.swift
//  ledure
//
//  Created by Abhay on 01/11/24.
//

import UIKit

class AddExpenseViewController: UIViewController {
    
    var localList = [["name": "Conveyance", "image": "Conveyance"]]
    var travellingList = [["name": "Conveyance", "image": "Conveyance"], ["name": "Food", "image": "ic_food"]]
    var outStationList = [["name": "Conveyance", "image": "Conveyance"], ["name": "Lodging", "image": "ic_Lodging"],["name": "Food", "image": "ic_food"]]
    var miscellenousList = [["name": "Miscellaneous", "image": "ic_walletExpense"]]
    
    var expenseTypeCategory = [ExpenseTypeCategory]()
    var SelectedIndex = 0
    var collectionViewSelectedIndex = 0
    
    @IBOutlet weak var expenseCollectionVw: UICollectionView!
    @IBOutlet weak var expenseTableVw: UITableView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        expenseTableVw.register(UINib(nibName: "ExpenseCategoryListTableViewCell", bundle: nil), forCellReuseIdentifier: "ExpenseCategoryListTableViewCell")
       
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        expenseCategoryApi()
    }
    @IBAction func crossActn(_ sender: UIButton) {
        dismiss(animated: false)
    }
    @objc func addConvenyance(_ sender: UIButton) {
        if SelectedIndex == 0 {
            
            if sender.tag == 0 {
                let vc = AddConveyanceViewController.instantiate(fromAppStoryboard: .ExpenseModule)
                vc.titleName = "Add Conveyance (Local)"
                vc.expense_name = "Conveyance"
                vc.typeExpense = "Local"
                vc.fromLoationtxt = false
                vc.toLocationTxt = true
                vc.amoutnTxt = false
                vc.unitBtnCondition = false
                vc.nav = navigationController
                vc.modalPresentationStyle = .overFullScreen
                vc.modalTransitionStyle = .coverVertical
                self.navigationController?.present(vc, animated: false)
            }
            
        } else if SelectedIndex == 1 {
            if sender.tag == 0 {
                let vc = AddConveyanceViewController.instantiate(fromAppStoryboard: .ExpenseModule)
                vc.titleName = "Add Conveyance (Travelling)"
                vc.expense_name = "Conveyance"
                vc.typeExpense = "Travelling"
                vc.fromLoationtxt = false
                vc.toLocationTxt = false
                vc.amoutnTxt = false
                vc.unitBtnCondition = false
                vc.nav = navigationController
                vc.modalPresentationStyle = .overFullScreen
                vc.modalTransitionStyle = .coverVertical
                self.navigationController?.present(vc, animated: false)
            } else if sender.tag == 1 {
                let vc = AddConveyanceViewController.instantiate(fromAppStoryboard: .ExpenseModule)
                vc.titleName = "Add Food (Travelling)"
                vc.expense_name = "Food"
                vc.typeExpense = "Travelling"
                vc.expenseMode = "Yes"
                vc.fromLoationtxt = false
                vc.toLocationTxt = true
                vc.amoutnTxt = false
                vc.unitBtnCondition = false
                vc.nav = navigationController
                vc.modalPresentationStyle = .overFullScreen
                vc.modalTransitionStyle = .coverVertical
                self.navigationController?.present(vc, animated: false)
            }
        } else if SelectedIndex == 2 {
            if sender.tag == 0 {
                let vc = AddConveyanceViewController.instantiate(fromAppStoryboard: .ExpenseModule)
                vc.titleName = "Add Conveyance (Outstation)"
                vc.expense_name = "Conveyance"
                vc.typeExpense = "Outstation"
                vc.toLocationTxt = true
                vc.amoutnTxt = false
                vc.unitBtnCondition = false
                vc.nav = navigationController
                vc.modalPresentationStyle = .overFullScreen
                vc.modalTransitionStyle = .coverVertical
                self.navigationController?.present(vc, animated: false)
            } else if sender.tag == 1 {
                let vc = AddLodgingViewController.instantiate(fromAppStoryboard: .ExpenseModule)
                vc.titleName = "Add Lodging (Outstation)"
                vc.expense_name = "Lodging"
                vc.typeExpense = "Outstation"
                vc.nav = navigationController
                vc.modalPresentationStyle = .overFullScreen
                vc.modalTransitionStyle = .coverVertical
                self.navigationController?.present(vc, animated: false)
            } else if sender.tag == 2 {
                let vc = AddConveyanceViewController.instantiate(fromAppStoryboard: .ExpenseModule)
                vc.titleName = "Add Food (Outstation)"
                vc.expense_name = "Food"
                vc.typeExpense = "Outstation"
                vc.expenseMode = "Yes"
                vc.fromLoationtxt = false
                vc.toLocationTxt = true
                vc.amoutnTxt = false
                vc.unitBtnCondition = false
                vc.nav = navigationController
                vc.modalPresentationStyle = .overFullScreen
                vc.modalTransitionStyle = .coverVertical
                self.navigationController?.present(vc, animated: false)
            }
        } else if SelectedIndex == 3  {
            if sender.tag == 0 {
                let vc = AddConveyanceViewController.instantiate(fromAppStoryboard: .ExpenseModule)
                vc.titleName = "Add Miscellaneous"
                vc.expense_name = "Miscellaneous"
                vc.typeExpense = "Miscellaneous"
                vc.fromLoationtxt = true
                vc.toLocationTxt = true
                vc.amoutnTxt = true
                vc.unitBtnCondition = true
                vc.nav = navigationController
                vc.modalPresentationStyle = .overFullScreen
                vc.modalTransitionStyle = .coverVertical
                self.navigationController?.present(vc, animated: false)
            }
        }
        
    }
    @IBAction func backBtn(_ sender: UIButton) {
        self.navigationController?.popViewController(animated: false)
    }
        func expenseCategoryApi() {
            let requestDic = [String:Any]()
            
            self.showLoader()
            Debug.log("Req is  ==\(requestDic)")
            ServiceHelper.request(requestDic, method: .get, apiName: API_expense_category, hudType: .simple) {(result, error, code) in
                self.hideLoader()
                
                if result == nil{  AlertController.alert(title: "", message: "Something went wrong.");return}
                
                let responseDict = result as! [String:Any]
                let responseMessagefromServer = responseDict.validatedValue("message", expected: "" as AnyObject) as! String
                let responseCode = responseDict.validatedValue("status", expected: "" as AnyObject) as! String
                
                if responseCode == String(200)
                {
                    
                    let resultsTempDict = responseDict.validatedValue("data", expected: [[:]] as AnyObject) as! [[String : Any]]
                    self.expenseTypeCategory.removeAll()
                    self.expenseTypeCategory = ExpenseTypeCategory.expenseCategory(responseArray: resultsTempDict)
                    
                    self.expenseCollectionVw.reloadData()
                    
                    Debug.log("Response  ==\(responseDict)")
                    
                }
                else
                {
                    AlertController.alert(message: "error")
                }
            }
        }
}
extension AddExpenseViewController: UICollectionViewDelegate, UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return expenseTypeCategory.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = expenseCollectionVw.dequeueReusableCell(withReuseIdentifier: "ExpenseListCategoryCollectionViewCell", for: indexPath) as! ExpenseListCategoryCollectionViewCell
        cell.categoryBtn.setTitle(expenseTypeCategory[indexPath.row].name, for: .normal)
        if indexPath.item == SelectedIndex{
            cell.categoryBtn.setTitleColor(.white, for: .normal)
            cell.categoryBtn.backgroundColor = AppColor.greenThemeColor
        } else {
            cell.categoryBtn.setTitleColor(.black, for: .normal)
            cell.categoryBtn.backgroundColor = AppColor.app_GrayText

        }
        return cell
    }
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        print(indexPath.row)
         
        SelectedIndex = indexPath.item
        expenseTableVw.reloadData()
        expenseCollectionVw.reloadData()
    }
    
}
extension AddExpenseViewController: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if SelectedIndex == 0 {
            return localList.count
        } else if SelectedIndex == 1 {
            return travellingList.count
        } else if SelectedIndex == 2 {
            return outStationList.count
        } else if SelectedIndex == 3 {
            return miscellenousList.count
        }
        return 10
    }
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "ExpenseCategoryListTableViewCell", for: indexPath) as! ExpenseCategoryListTableViewCell
        if SelectedIndex == 0 {
            cell.nameLbl.text = localList[indexPath.row]["name"] as! String
            cell.profileIconImg.image = UIImage(named: localList[indexPath.row]["image"] as! String)
        } else if SelectedIndex == 1 {
            cell.nameLbl.text = travellingList[indexPath.row]["name"] as! String
            cell.profileIconImg.image = UIImage(named: travellingList[indexPath.row]["image"] as! String)
        } else if SelectedIndex == 2 {
            cell.nameLbl.text = outStationList[indexPath.row]["name"] as! String
            cell.profileIconImg.image = UIImage(named: outStationList[indexPath.row]["image"] as! String)
        } else if SelectedIndex == 3 {
            cell.nameLbl.text = miscellenousList[indexPath.row]["name"] as! String
            cell.profileIconImg.image = UIImage(named: miscellenousList[indexPath.row]["image"] as! String)
        }
        cell.addBtn.tag = indexPath.row
        cell.addBtn.addTarget(self, action: #selector(addConvenyance(_:)), for: .touchUpInside)
        return cell
    }
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        print("number of row index clicked \(indexPath.row)")
        collectionViewSelectedIndex = indexPath.row
    }
    
    
}
enum ExpenseListCfCategoryData {
  case Local, Travelling, OutStation, Miscellaneous
}
