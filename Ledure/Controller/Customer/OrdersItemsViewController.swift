//
//  OrdersItemsViewController.swift
//  DMSApp
//
//  Created by mac on 10/03/24.
//

import UIKit
import Razorpay

class OrdersItemsViewController: UIViewController, RazorpayProtocol {

    @IBOutlet weak var CartCountlbl: UILabel!
    @IBOutlet weak var TableView: UITableView!
    @IBOutlet weak var SearchTextField: UITextField!
    @IBOutlet weak var TitleLbl: UILabel!
    var razorpay: RazorpayCheckout!
    var razorpayTestKey = ""
    var MerchantID = "NotXJANXa3fIV2"
    var OrderId = ""
    var page = 1
    var limit = 20
    var totalDataCount : Int = 0
    var groupCode = ""
    var CreditNote = [ItemModelClass]()
    var searchTextData = ""
    var SelectedCategory = ""
    private var searchTimer: Timer?
     
    @IBOutlet weak var PayBttn: UIButton!
    override func viewDidLoad() {
        super.viewDidLoad()
        PayBttn.isHidden = false
        CartCountlbl.clipsToBounds = true
        TableView.register(UINib(nibName: "OrderItemsTableViewCell", bundle: nil), forCellReuseIdentifier: "OrderItemsTableViewCell")
        TableView.delegate = self
        TableView.dataSource = self
        TableView.separatorStyle = .none
        razorpay = RazorpayCheckout.initWithKey(razorpayTestKey, andDelegate: self)
        SearchTextField.isHidden = true
        SearchTextField.delegate = self
        TitleLbl.text = groupCode
        SubGroupSalesListAPI()
        //Do any additional setup after loading the view.
    }
    override func viewWillAppear(_ animated: Bool) {

        // Load data from UserDefaults
        if let decodedData = UserDefaults.standard.data(forKey: "itemarr"),
            let savedItemArray = try? NSKeyedUnarchiver.unarchiveTopLevelObjectWithData(decodedData) as? [[String: Any]] {
            // Use the savedItemArray
            singleton().itemarr.removeAll()
        }
        self.CartCountlbl.text = "\(singleton().itemarr.count)"
    }

    @IBAction func BackBttnAction(_ sender: UIButton) {
        self.navigationController?.popViewController(animated: true)
    }
    
    @IBAction func PayNowBttn(_ sender: UIButton) {
        if singleton().itemarr.count == 0{
            AlertController.alert(message: "Your Cart is Empty")
        }else{
            let cart = CartViewController.instantiate(fromAppStoryboard: .Customer)
            cart.isFromUpdateOrder = false
            cart.hidesBottomBarWhenPushed = true
            self.navigationController?.pushViewController(cart, animated: true)
        }
    }
    @IBAction func SearchBttnAction(_ sender: UIButton) {
        
        SearchTextField.isHidden = false
        TitleLbl.isHidden = true
        SearchTextField.becomeFirstResponder()
       
    }
    
    @IBAction func GoToCartAction(_ sender: UIButton) {
        
        if singleton().itemarr.count == 0{
            AlertController.alert(message: "Your Cart is Empty")
        }else{
            let cart = self.storyboard?.instantiateViewController(withIdentifier: "CartViewController") as! CartViewController
            cart.hidesBottomBarWhenPushed = true
            self.navigationController?.pushViewController(cart, animated: true)
        }
    }
    
    @objc func OpenImageTapAction(sender: UIButton){
        if CreditNote[sender.tag].Image != ""{
            let ZoneList = self.storyboard?.instantiateViewController(withIdentifier: "AddsPopUpViewController") as! AddsPopUpViewController
            ZoneList.modalPresentationStyle = .overFullScreen
            ZoneList.ImageURL = CreditNote[sender.tag].Image
            self.present(ZoneList, animated: false)
        }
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
            var item = CreditNote[indexPath.row]
            
            // Increment the quantity
            item.quantity += 1
            CreditNote[indexPath.row] = item
            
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
            
            let formatter = NumberFormatter()
            formatter.numberStyle = .decimal
            formatter.minimumFractionDigits = 1
            formatter.maximumFractionDigits = 1
            
            // Convert unitPrice to Double and perform multiplication
            if let unitPriceDouble = Double(item.unitPrice) {
                let updatedUnitPrice = unitPriceDouble * Double(valueTotalSpq)

                // Update the singleton().itemarr data source
                if let existingItemIndex = singleton().itemarr.firstIndex(where: { $0["ItemCode"] as? String == item.itemCode }) {
                    singleton().itemarr[existingItemIndex]["Quantity"] = item.quantity
                    singleton().itemarr[existingItemIndex]["UnitPrice"] = item.unitPrice
                   // singleton().itemarr[existingItemIndex]["UnitPrice"] = updatedUnitPrice
                } else {
                    let newItem: [String: Any] = [
                        "Image": item.Image,
                        "SalesQtyPerPackUnit":String(item.SalesQtyPerPackUnit),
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
                        "UnitPrice": item.unitPrice,//updatedUnitPrice,
                        "TaxCode": "IGST18",
                        "FreeText": "",
                        "UoMCode": "Manual",
                        "UnitPriceown": item.unitPrice,
                        "UomNo": item.unitPrice,
                        "UnitWeight": item.unitPrice,
                        "OrderID": "",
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
            var item = CreditNote[indexPath.row]
            
            // Decrement the quantity if it's greater than zero
            if item.quantity > 0 {
                item.quantity -= 1
                CreditNote[indexPath.row] = item
                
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
                            singleton().itemarr[existingItemIndex]["UnitPrice"] = item.unitPrice
                        }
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
    }

 

 
}
extension OrdersItemsViewController : UITableViewDelegate, UITableViewDataSource {
 
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return  CreditNote.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let cell = tableView.dequeueReusableCell(withIdentifier: "OrderItemsTableViewCell", for: indexPath) as! OrderItemsTableViewCell
        
        cell.ItemNameLbl.text = CreditNote[indexPath.row].itemName
        cell.PriceLbl.text = "₹ \(CreditNote[indexPath.row].unitPrice)"
        cell.DateLbl.text = "Item Code: " + CreditNote[indexPath.row].itemCode
                
        let TotalCreditNote = CreditNote[indexPath.row].SalesQtyPerPackUnit
        let ReceiptValueDoble = Double(TotalCreditNote)
        let ReceiptRounded = Int(ReceiptValueDoble!.rounded())
        
        let item = CreditNote[indexPath.row]
           
        // Set cell labels based on the data source
        cell.QuantityLbl.text = "\(item.quantity)" // Ensure 'quantity' is a property of your item
        let totalCreditNote = item.SalesQtyPerPackUnit
        let receiptValueDouble = Double(totalCreditNote)
        let receiptRounded = Int(receiptValueDouble!.rounded())
        let valueTotalSpq = receiptRounded * item.quantity
        cell.SpqValueChngeLbl.text = "\(valueTotalSpq) U"
        
        cell.ItemPerPackageLbl.text = "SPQ: \(ReceiptRounded) U"
        cell.ItemImageView.layer.cornerRadius = 5
        cell.ItemImageView.contentMode = .scaleAspectFit
        cell.PlusBttn.tag = indexPath.row
        cell.MinusBttn.tag = indexPath.row
        cell.ImageTapBttn.tag = indexPath.row
        cell.PlusBttn.addTarget(self, action: #selector(PlusBttnAction), for: .touchUpInside)
        cell.MinusBttn.addTarget(self, action: #selector(MinusBttnAction), for: .touchUpInside)
        cell.ImageTapBttn.addTarget(self, action: #selector(OpenImageTapAction), for: .touchUpInside)

        let imageURLString = DEVELOPMENT_WEBSERVICES_BASEURL + CreditNote[indexPath.row].Image
        if CreditNote[indexPath.row].Image.isEmpty {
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
        
        if indexPath.row == CreditNote.count - 1 {
            if totalDataCount == 20{
                page = page + 1
                self.SubGroupSalesListAPI()
            }
        }
    }
       
    
    func SubGroupSalesListAPI(){
        
        let requestDic = [
 
                            "U_UTL_ITSBG":groupCode,
                            "Search": searchTextData,
                            "PageNo": page,
                            "MaxItem": limit

                         // "MaxSize":limit
        ]  as [String : Any]
 
        self.showLoader()
        Debug.log("request  ==\(requestDic)")

        ServiceHelper.request(requestDic, method: .post, apiName: API_galaxy_all_itemList, hudType: .simple) {(result, error, code) in
          //  API_CART_ITEMS_LIST
            self.hideLoader()
            
            if result == nil{  AlertController.alert(title: "", message: "Something went wrong.");return}
            
            let responseDict = result as! [String:Any]
            let responseCode = responseDict.validatedValue("status", expected: 0 as AnyObject) as! Int
            let responseMessagefromServer = responseDict.validatedValue("message", expected: "" as AnyObject) as! String
            if responseCode == 200
            {
                if self.page == 1 {
                   self.CreditNote.removeAll()
                }
                 
                let resultsTempDict = responseDict.validatedValue("data", expected: [[:]] as AnyObject) as! [[String : Any]]
                self.CreditNote.append(contentsOf: ItemModelClass.ItemsList(responseArray: resultsTempDict))
                let dataCountArray = ItemModelClass.ItemsList(responseArray: resultsTempDict).count
                self.totalDataCount = dataCountArray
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
 

//MARK:- UITextFieldDelegate

extension OrdersItemsViewController : UITextFieldDelegate {
    
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
          // Update the search query
          if let text = textField.text as NSString? {
              searchTextData = text.replacingCharacters(in: range, with: string)
          }
          // Cancel the previous timer
          searchTimer?.invalidate()
           // Set a new timer to make the API call after a brief delay (e.g., 0.5 seconds)
          searchTimer = Timer.scheduledTimer(withTimeInterval: 1, repeats: false) { [weak self] _ in
            self?.page = 1
            self?.SubGroupSalesListAPI()
          }
        return true
      }
     
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        textField.resignFirstResponder()
        return true
    }
}
