//
//  OffersItemsViewController.swift
//  DMSApps
//
//  Created by mac on 03/05/24.
//

import UIKit

class OffersItemsViewController: UIViewController, SearchItemSelection {
    
    

    @IBOutlet weak var TableView: UITableView!
//    @IBOutlet weak var profileBtn: UIButton!
//    @IBOutlet weak var ProfileIcon: UIImageView!
    @IBOutlet weak var UserNameLbl: UILabel!
    @IBOutlet weak var CartCountlbl: UILabel!
    var searchTextData = ""
    @IBOutlet weak var SearchTextField: UITextField!
    @IBOutlet weak var SearchView: UIView!
    private var searchTimer: Timer?

    var ItemsData = [ItemModelClass]()
    var DiscountPercent = ""
    var SelectedID = ""
    
    @IBOutlet weak var ProceedToBuyBttn: UIButton!
    override func viewDidLoad() {
        super.viewDidLoad()
       // ProfileIcon.layer.cornerRadius = 17.5
        CartCountlbl.clipsToBounds = true
        CartCountlbl.layer.cornerRadius = 10
        UserNameLbl.text = singleton().CardName
        TableView.register(UINib(nibName: "OffersItemTableViewCell", bundle: nil), forCellReuseIdentifier: "OffersItemTableViewCell")
        TableView.delegate = self
        TableView.dataSource = self
        TableView.separatorStyle = .none
        self.SearchTextField.delegate = self
        SearchView.setCorner(borderWidth: 1, borderColor: AppColor.greenThemeColor?.cgColor, cornerRadius: SearchView.frame.height/6)
        AllOrdersList()
        // Do any additional setup after loading the view.
    }
    override func viewWillAppear(_ animated: Bool) {

        // Load data from UserDefaults
        if let decodedData = UserDefaults.standard.data(forKey: "itemarr"),
            let savedItemArray = try? NSKeyedUnarchiver.unarchiveTopLevelObjectWithData(decodedData) as? [[String: Any]] {
            // Use the savedItemArray
            singleton().itemarr = savedItemArray
        }
        self.CartCountlbl.text = "\(singleton().itemarr.count)"
    }
 
    @IBAction func ProceedToButBttnAction(_ sender: UIButton) {
        if singleton().itemarr.count == 0{
            AlertController.alert(message: "Your Cart is Empty")
        }else{
//            let cart = self.storyboard?.instantiateViewController(withIdentifier: "CartViewController") as! CartViewController
//            cart.hidesBottomBarWhenPushed = true
//            self.navigationController?.pushViewController(cart, animated: true)
        }
    }
    @IBAction func CartBttnAction(_ sender: UIButton) {
        if singleton().itemarr.count == 0{
            AlertController.alert(message: "Your Cart is Empty")
        }else{
//            let cart = self.storyboard?.instantiateViewController(withIdentifier: "CartViewController") as! CartViewController
//            cart.hidesBottomBarWhenPushed = true
//            self.navigationController?.pushViewController(cart, animated: true)
        }
    }
    
    func selectedItemCat(SelectedCat: String, SelectedSubCat: String, SelectedItem: String, SelectedType: String) {
        
        if SelectedType == "Category"{
            let OrdersCategory =  OrdersSubCategoryViewController.instantiate(fromAppStoryboard: .Main)
            OrdersCategory.SelectedCategory = SelectedCat
            self.navigationController?.pushViewController(OrdersCategory, animated: true)
        }else if SelectedType == "SubCategory"{
//            let OrdersCategory = self.storyboard?.instantiateViewController(withIdentifier: "OrdersItemsViewController") as! OrdersItemsViewController
//            OrdersCategory.groupCode = SelectedCat
//            self.navigationController?.pushViewController(OrdersCategory, animated: true)
        }else{
            
//            let OrdersCategory = self.storyboard?.instantiateViewController(withIdentifier: "ItemOneViewController") as! ItemOneViewController
//            OrdersCategory.SelectedItemCode = SelectedItem
//            self.navigationController?.pushViewController(OrdersCategory, animated: true)
            
        }
    }
    @IBAction func SearchBttnAction(_ sender: UIButton) {
        
        let search = self.storyboard?.instantiateViewController(withIdentifier: "SearchPopUpViewController") as! SearchPopUpViewController
        search.modalPresentationStyle = .overFullScreen
        search.delegate = self
        self.present(search, animated: false)
        
    }
    @IBAction func BackBttnAction(_ sender: UIButton) {
        self.navigationController?.popViewController(animated: true)
    }
    
    @objc func PlusBttnAction(sender: UIButton) {
        
        let DealerDicountDouble = Double(singleton().DealerDiscount) ?? 0
        let SpecialDicountDouble = Double(singleton().SpecialDiscount) ?? 0
        let AdditionalDicountDouble = Double(singleton().AdditionalDiscount) ?? 0

        // Get the position of the button in its superview (the cell)
        let buttonPosition = sender.convert(CGPoint.zero, to: TableView)

        // Get the index path of the cell containing this button
        if let indexPath = TableView.indexPathForRow(at: buttonPosition) {
            // Access the item in the data source
            var item = ItemsData[indexPath.row]
            
            // Increment the quantity
            item.quantity += 1
            ItemsData[indexPath.row] = item
            
            var totalSumDiscount = 0.0
            let PriceTypeItem = item.PriceType
            if PriceTypeItem == "FLATRATE" {
                totalSumDiscount = AdditionalDicountDouble
            } else {
                totalSumDiscount = DealerDicountDouble + SpecialDicountDouble
            }

            // Recalculate valueTotalSpq
            let totalCreditNote = item.SalesQtyPerPackUnit
            let receiptValueDouble = Double(totalCreditNote)
            let receiptRounded = Int(receiptValueDouble!.rounded())
            let valueTotalSpq = receiptRounded * item.quantity
            
            // Convert unitPrice to Double and perform multiplication
            if let unitPriceDouble = Double(item.unitPrice) {
                let updatedUnitPrice = unitPriceDouble * Double(valueTotalSpq)

                // Update the singleton().itemarr data source
                if let existingItemIndex = singleton().itemarr.firstIndex(where: { $0["ItemCode"] as? String == item.itemCode }) {
                    singleton().itemarr[existingItemIndex]["Quantity"] = item.quantity
                    singleton().itemarr[existingItemIndex]["UnitPrice"] = item.DiscountAmount

                    //singleton().itemarr[existingItemIndex]["UnitPrice"] = updatedUnitPrice
                } else {
                    let newItem: [String: Any] = [
                        "Image": item.Image,
                        "SPQ":item.SalesQtyPerPackUnit,
                        "PriceType": item.PriceType,
                        "ItemCode": item.itemCode,
                        "ItemDescription": item.itemName,
                        "Quantity": item.quantity,
                        "Currency": "INR",
                        "U_UTL_DD": "\(singleton().DealerDiscount)",
                        "U_UTL_SD": "\(singleton().SpecialDiscount)",
                        "U_UTL_TD": "\(singleton().AdditionalDiscount)",
                        "DiscountPercent": totalSumDiscount,
                        "ProjectCode": "",
                        "UnitPrice": item.DiscountAmount,
                        "TaxCode": "IGST18",
                        "FreeText": "",
                        "UoMCode": "Manual",
                        "UnitPriceown": item.unitPrice,
                        "UomNo": item.unitPrice,
                        "UnitWeight": item.unitPrice
                    ]
                    singleton().itemarr.append(newItem)
                }

                // Save singleton().itemarr to UserDefaults
                if let encodedData = try? NSKeyedArchiver.archivedData(withRootObject: singleton().itemarr, requiringSecureCoding: false) {
                    UserDefaults.standard.set(encodedData, forKey: "itemarr")
                }

                // Refresh the table view to reflect the changes
                self.TableView.reloadRows(at: [indexPath], with: .none)

                print("data is ==\(singleton().itemarr)")
                // Update cart count label
                self.CartCountlbl.text = "\(singleton().itemarr.count)"
            } else {
                print("Error: Unable to convert unitPrice to Double")
            }
        }
    }
    
    
    @objc func MinusBttnAction(sender: UIButton) {
        // Get the position of the button in its superview (the cell)
        let buttonPosition = sender.convert(CGPoint.zero, to: TableView)
        
        // Get the index path of the cell containing this button
        if let indexPath = TableView.indexPathForRow(at: buttonPosition) {
            // Access the item in the data source
            var item = ItemsData[indexPath.row]
            
            // Decrement the quantity if it's greater than zero
            if item.quantity > 0 {
                item.quantity -= 1
                ItemsData[indexPath.row] = item
                
                // Recalculate valueTotalSpq
                let totalCreditNote = item.SalesQtyPerPackUnit
                let receiptValueDouble = Double(totalCreditNote)
                let receiptRounded = Int(receiptValueDouble!.rounded())
                let valueTotalSpq = receiptRounded * item.quantity
                
                // Convert unitPrice to Double and perform multiplication
                if let unitPriceDouble = Double(item.unitPrice) {
                    let updatedUnitPrice = unitPriceDouble * Double(valueTotalSpq)

                    // Update the singleton().itemarr data source
                    if let existingItemIndex = singleton().itemarr.firstIndex(where: { $0["ItemCode"] as? String == item.itemCode }) {
                        if item.quantity == 0 {
                            // Remove item if quantity is zero
                            singleton().itemarr.remove(at: existingItemIndex)
                        } else {
                            // Update quantity and UnitPrice if quantity is greater than zero
                            singleton().itemarr[existingItemIndex]["Quantity"] = item.quantity
                            singleton().itemarr[existingItemIndex]["UnitPrice"] = item.DiscountAmount
                        }
                    }
                    
                    // Save singleton().itemarr to UserDefaults
                    if let encodedData = try? NSKeyedArchiver.archivedData(withRootObject: singleton().itemarr, requiringSecureCoding: false) {
                        UserDefaults.standard.set(encodedData, forKey: "itemarr")
                    }
                    
                    // Refresh the table view to reflect the changes
                    self.TableView.reloadRows(at: [indexPath], with: .none)
                  //  print("data is ==\(singleton().itemarr)")

                    // Update cart count label
                    self.CartCountlbl.text = "\(singleton().itemarr.count)"
                } else {
                    print("Error: Unable to convert unitPrice to Double")
                }
            }
        }
    }
    
    @objc func OpenImageTapAction(sender: UIButton){
        if ItemsData[sender.tag].Image != ""{
            let ZoneList = self.storyboard?.instantiateViewController(withIdentifier: "AddsPopUpViewController") as! AddsPopUpViewController
            ZoneList.modalPresentationStyle = .overFullScreen
            ZoneList.ImageURL = ItemsData[sender.tag].Image
            self.present(ZoneList, animated: false)
        }
    }
}

extension OffersItemsViewController : UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return ItemsData.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let cell = tableView.dequeueReusableCell(withIdentifier: "OffersItemTableViewCell", for: indexPath) as! OffersItemTableViewCell
        
        cell.ItemNameLbl.text = ItemsData[indexPath.row].itemName
        cell.ItemCodeLbl.text = ItemsData[indexPath.row].itemCode
        cell.DiscountLbl.text = DiscountPercent + "% off"
        cell.PriceLbl.text = "₹" + ItemsData[indexPath.row].DiscountAmount
        cell.oldPriceLbl.text = "₹" + ItemsData[indexPath.row].unitPrice
        
        let TotalCreditNote = ItemsData[indexPath.row].SalesQtyPerPackUnit
        let ReceiptValueDoble = Double(TotalCreditNote)
        let ReceiptRounded = Int(ReceiptValueDoble!.rounded())
        
        let item = ItemsData[indexPath.row]

        cell.QuantityLbl.text = "\(item.quantity)" // Ensure 'quantity' is a property of your item

        let totalCreditNote = item.SalesQtyPerPackUnit
        let receiptValueDouble = Double(totalCreditNote)
        let receiptRounded = Int(receiptValueDouble!.rounded())
        let valueTotalSpq = receiptRounded * item.quantity
        cell.SpqValueChngeLbl.text = "\(valueTotalSpq) U"
        
        cell.ItemPerPackageLbl.text = "SPQ: \(ReceiptRounded) U"
        cell.PlusBttn.tag = indexPath.row
        cell.MinusBttn.tag = indexPath.row
        cell.PlusBttn.addTarget(self, action: #selector(PlusBttnAction), for: .touchUpInside)
        cell.MinusBttn.addTarget(self, action: #selector(MinusBttnAction), for: .touchUpInside)
        cell.ImageTapBttn.tag = indexPath.row
        cell.ImageTapBttn.addTarget(self, action: #selector(OpenImageTapAction), for: .touchUpInside)
        cell.CrossIconBttn.isHidden = true
        let imageURLString = DEVELOPMENT_WEBSERVICES_BASEURL + ItemsData[indexPath.row].Image
        
        if ItemsData[indexPath.row].Image.isEmpty {
                    // Set the placeholder image if the image URL is empty
                    cell.ItemImageView.image = UIImage(named: "NoImgIcon")
                } else if let imageURL = URL(string: imageURLString) {
                    cell.imageURL = imageURL
                    URLSession.shared.dataTask(with: imageURL) { [weak self, weak cell] data, response, error in
                        guard let self = self, let cell = cell else { return }
                        if let error = error {
                            print("Error loading image: \(error.localizedDescription)")
                            DispatchQueue.main.async {
                                cell.ItemImageView.image = UIImage(named: "NoImgIcon")
                            }
                            return
                        }
                        if let data = data, let image = UIImage(data: data) {
                            // Ensure this cell has not been reused for another item
                            if cell.imageURL == imageURL {
                                DispatchQueue.main.async {
                                    cell.ItemImageView.image = image
                                }
                            }
                        } else {
                            DispatchQueue.main.async {
                                cell.ItemImageView.image = UIImage(named: "NoImgIcon")
                            }
                        }
                    }.resume()
                }
        return cell
        
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        
    }
 
    func tableView(_ tableView: UITableView, willDisplay cell: UITableViewCell, forRowAt indexPath: IndexPath) {
        
//        if indexPath.row == CreditNote.count - 1 {
//            if totalDataCount == 20{
//                page = page + 1
//                self.AllOrdersList()
//             }
//        }
    }
}

//MARK:- UITextFieldDelegate
extension OffersItemsViewController : UITextFieldDelegate {
    
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        if let text = textField.text as NSString? {
            searchTextData = text.replacingCharacters(in: range, with: string)
        }
        searchTimer?.invalidate()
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
extension OffersItemsViewController {
    
    func AllOrdersList(){

        let requestDic = ["id":SelectedID]  as [String : Any]

        self.showLoader()
        Debug.log("request  ==\(requestDic)")

        ServiceHelper.request(requestDic, method: .post, apiName: API_OFFERS_ITEMS, hudType: .simple) {(result, error, code) in

            self.hideLoader()

            if result == nil{  AlertController.alert(title: "", message: "Something went wrong.");return}

            let responseDict = result as! [String:Any]
            let responseCode = responseDict.validatedValue("status", expected: 0 as AnyObject) as! Int
            let responseMessagefromServer = responseDict.validatedValue("message", expected: "" as AnyObject) as! String
            if responseCode == 200
            {
               
                let resultsTempDict = responseDict.validatedValue("data", expected: [[:]] as AnyObject) as! [[String : Any]]
                self.ItemsData.append(contentsOf: ItemModelClass.ItemsList(responseArray: resultsTempDict))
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
