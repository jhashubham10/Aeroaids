//
//  CartViewController.swift
//  DMSApps
//
//  Created by mac on 29/03/24.
//

import UIKit

class CartViewController: UIViewController {
    
    @IBOutlet weak var DiscountTotalLbl: UILabel!
    @IBOutlet weak var DiscountAmountLbl: UILabel!

    @IBOutlet weak var DeleteAllBttn: UIButton!
    @IBOutlet weak var GstAmountLbl: UILabel!
    @IBOutlet weak var PromoAmountLbl: UILabel!
    @IBOutlet weak var billingAmountLbl: UILabel!
    
    @IBOutlet weak var TradeDiscountStaticLbl: UILabel!
    @IBOutlet weak var AddressLbl: UILabel!
    @IBOutlet weak var BottomTotalAmountLbl: UILabel!
    @IBOutlet weak var PlaceOrderBttn: UIButton!
    @IBOutlet weak var TableView: UITableView!
    var AddresDetails = [String : String]()
    var totalSum: Double = 0.0
    var GSTValue = 0.0
    var discountedAmount = 0.0
    var TradeDiscount = 0.0
    var totalSumBottom = 0.0
    var SelectedOrderId = ""
    var isFromUpdateOrder = false
    var CartUpdateOne : ItemModelClass?
    var IncomingPaymentsList = [InvoiceDetails]()
    
    var OrderAddresId = ""
    var flatRateSum: Double = 0.0
    var otherSum: Double = 0.0
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Load data from UserDefaults
        
        let DealerDicountDouble = Double(singleton().DealerDiscount) ?? 0
        let SpecialDicountDouble = Double(singleton().SpecialDiscount) ?? 0
        let AdditionalDicountDouble = Double(singleton().AdditionalDiscount) ?? 0
        
        if isFromUpdateOrder{
            
            
            let requestDic = ["id": SelectedOrderId]  as [String : Any]
            
            self.showLoader()
            
            ServiceHelper.request(requestDic, method: .post, apiName: API_OrderReq_One_Invoice, hudType: .simple) {(result, error, code) in
                self.hideLoader()
                
                if result == nil{  AlertController.alert(title: "", message: "Something went wrong.");return}
                
                let responseDict = result as! [String:Any]
                let responseCode = responseDict.validatedValue("status", expected: "" as AnyObject) as! String
                let responseMessagefromServer = responseDict.validatedValue("message", expected: "" as AnyObject) as! String
                let resultsTempDict = responseDict.validatedValue("data", expected: [[:]] as AnyObject) as! [[String : Any]]
                
                if responseCode == "200"
                {
                    
                    let IncomingPayments = resultsTempDict[0].validatedValue("DocumentLines", expected: [:] as AnyObject) as! [String : Any]
                    
                    self.IncomingPaymentsList.removeAll()
                    self.IncomingPaymentsList = InvoiceDetails.IncomingPayments(responseArray: resultsTempDict)
                    self.PlaceOrderBttn.setTitle("Update Order", for: .normal)
                    singleton().itemarr.removeAll()
                    for i in 0..<self.IncomingPaymentsList[0].DocumentsLines.count{
                        
                        let IncomingPayments = self.IncomingPaymentsList[0].DocumentsLines
                        
                        var totalSumDiscount = 0.0
//                        let PriceTypeItem = i.PriceType
//                        if PriceTypeItem == "FLATRATE"{
//                             totalSumDiscount = AdditionalDicountDouble
//                        } else {
//                             totalSumDiscount = DealerDicountDouble + SpecialDicountDouble
//                        }
                        let getItemsDetails : [String : Any] = [
                            
                            "id":IncomingPayments[i].id,
                            "Image":"",
                            "PriceType": IncomingPayments[i].PriceType,
                            "ItemCode": IncomingPayments[i].ItemCode,
                            "ItemDescription": IncomingPayments[i].ItemDescription,
                            "Quantity": IncomingPayments[i].Quantity,
                            "Currency": "INR",
                            "DiscountPercent": totalSumDiscount,
                            "ProjectCode": "",
                            "SalesQtyPerPackUnit": IncomingPayments[i].SalesQtyPerPackUnit,
                            "UnitPrice": IncomingPayments[i].UnitPrice,
                            "U_UTL_DD":"\(singleton().DealerDiscount)",
                            "U_UTL_SD":"\(singleton().SpecialDiscount)",
                            "U_UTL_TD":"\(singleton().AdditionalDiscount)",
                            "TaxCode": "IGST18",
                            "FreeText": "",
                            "UoMCode": "Manual",
                            "UnitPriceown": IncomingPayments[i].UnitPrice,
                            "UomNo": IncomingPayments[i].UnitPrice,
                            "UnitWeight": IncomingPayments[i].UnitPrice
                        ]
                        singleton().itemarr.append(getItemsDetails)
                        print(getItemsDetails)
                    }
                }
                
                print(singleton().itemarr)
                // Iterate through the array and sum up the values
                for dict in singleton().itemarr {
                    var unitPrice: Double = 0.0
                    var quantity: Double = 1.0
                    var SPQValue: Double = 0.0
                    // Extract UnitPrice
                    if let unitPriceValue = dict["UnitPrice"] {
                        if let unitPriceString = unitPriceValue as? String, let price = Double(unitPriceString) {
                            unitPrice = price
                        } else if let unitPriceInt = unitPriceValue as? Int {
                            unitPrice = Double(unitPriceInt)
                        } else if let unitPriceDouble = unitPriceValue as? Double {
                            unitPrice = unitPriceDouble
                        } else {
                            print("Error: UnitPrice is not a valid type in dictionary: \(dict)")
                        }
                    }
                    
                    if let SPQValues = dict["SalesQtyPerPackUnit"] {
                        if let SPQString = SPQValues as? String, let SPQ = Double(SPQString) {
                            SPQValue = SPQ
                        } else if let unitPriceInt = SPQValues as? Int {
                            SPQValue = Double(unitPriceInt)
                        } else if let unitPriceDouble = SPQValues as? Double {
                            SPQValue = unitPriceDouble
                        } else {
                            print("Error: UnitPrice is not a valid type in dictionary: \(dict)")
                        }
                    }
                    
                    // Extract Quantity
                    if let quantityString = dict["Quantity"] as? String, let qty = Double(quantityString) {
                        quantity = qty
                    } else if let quantityInt = dict["Quantity"] as? Int {
                        quantity = Double(quantityInt)
                    } else if let quantityDouble = dict["Quantity"] as? Double {
                        quantity = quantityDouble
                    }
                    
                    // Calculate the total price for this item
                    let totalPrice = unitPrice * quantity * SPQValue
                    
                    // Add to the total sum and categorize based on PriceType
                    self.totalSum += totalPrice
                    
                    if let PriceTypeItem = dict["PriceType"] as? String, PriceTypeItem == "FLATRATE" {
                        self.flatRateSum += totalPrice
                    } else {
                        self.otherSum += totalPrice
                    }
                }
                
                // Calculate the total discount for FLATRATE items
                let flatRateDiscount = (AdditionalDicountDouble / 100) * self.flatRateSum
                
                // Calculate the total discount for other items
                let otherDiscount = ((DealerDicountDouble + SpecialDicountDouble) / 100) * self.otherSum
                
                // Combine the discounted amounts
                self.discountedAmount = flatRateDiscount + otherDiscount
                
                // Calculate the billing amount after discounts
                let billingAmount = self.totalSum - self.discountedAmount
                //billingAmountLbl.text = String(format: "₹%.2f", billingAmount)
                let BillingAmountDouble = Double(billingAmount)
                let BillingValueRounded = Int(BillingAmountDouble.rounded() )
                self.billingAmountLbl.text = "₹ " + formatBigPriceCommaInteger(BillingValueRounded)
                
                // Calculate the trade discount
                let NewTradeDiscount = self.totalSum - self.discountedAmount
                let TradeAmountValue = Double(singleton().TradeDiscount) ?? 0
                self.TradeDiscount = NewTradeDiscount * (TradeAmountValue / 100)
              //  PromoAmountLbl.text = String(format: "₹%.2f", TradeDiscount)
                let PromoAmountDouble = Double(self.TradeDiscount)
                let PromoValueRounded = Int(PromoAmountDouble.rounded() )
                self.PromoAmountLbl.text = "₹ " + formatBigPriceCommaInteger(PromoValueRounded)
                
                
                // Calculate the GST amount
                let GstAmount = self.totalSum - self.discountedAmount - self.TradeDiscount
                self.GSTValue = 0.18 * GstAmount
               // GstAmountLbl.text = String(format: "₹%.2f", GSTValue)
                let GSTAmountDouble = Double(self.GSTValue)
                let GSTValueRounded = Int(GSTAmountDouble.rounded() )
                self.GstAmountLbl.text = "₹ " + formatBigPriceCommaInteger(GSTValueRounded)
                       
                
                // Calculate the final total amount
                self.totalSumBottom = self.GSTValue + GstAmount
              //  BottomTotalAmountLbl.text = String(format: "₹%.2f", totalSumBottom)
                let BottomAmountDouble = Double(self.totalSumBottom)
                let BottomValueRounded = Int(BottomAmountDouble.rounded() )
                self.BottomTotalAmountLbl.text = "₹ " + formatBigPriceCommaInteger(BottomValueRounded)
                 
                
                
                self.TradeDiscountStaticLbl.text = "Trade Disc (\(singleton().TradeDiscount)%)"
                }
            }
        else{
            self.PlaceOrderBttn.setTitle("Place Order", for: .normal)
            if let decodedData = UserDefaults.standard.data(forKey: "itemarr"),
               let savedItemArray = try? NSKeyedUnarchiver.unarchiveTopLevelObjectWithData(decodedData) as? [[String: Any]] {
                // Use the savedItemArray
                singleton().itemarr = savedItemArray
            }
            
            print(singleton().itemarr)
            // Iterate through the array and sum up the values
            for dict in singleton().itemarr {
                var unitPrice: Double = 0.0
                var quantity: Double = 1.0
                var SPQValue: Double = 0.0
                // Extract UnitPrice
                if let unitPriceValue = dict["UnitPrice"] {
                    if let unitPriceString = unitPriceValue as? String, let price = Double(unitPriceString) {
                        unitPrice = price
                    } else if let unitPriceInt = unitPriceValue as? Int {
                        unitPrice = Double(unitPriceInt)
                    } else if let unitPriceDouble = unitPriceValue as? Double {
                        unitPrice = unitPriceDouble
                    } else {
                        print("Error: UnitPrice is not a valid type in dictionary: \(dict)")
                    }
                }
                
                if let SPQValues = dict["SalesQtyPerPackUnit"] {
                    if let SPQString = SPQValues as? String, let SPQ = Double(SPQString) {
                        SPQValue = SPQ
                    } else if let unitPriceInt = SPQValues as? Int {
                        SPQValue = Double(unitPriceInt)
                    } else if let unitPriceDouble = SPQValues as? Double {
                        SPQValue = unitPriceDouble
                    } else {
                        print("Error: UnitPrice is not a valid type in dictionary: \(dict)")
                    }
                }
                
                // Extract Quantity
                if let quantityString = dict["Quantity"] as? String, let qty = Double(quantityString) {
                    quantity = qty
                } else if let quantityInt = dict["Quantity"] as? Int {
                    quantity = Double(quantityInt)
                } else if let quantityDouble = dict["Quantity"] as? Double {
                    quantity = quantityDouble
                }
                
                // Calculate the total price for this item
                let totalPrice = unitPrice * quantity * SPQValue
                
                // Add to the total sum and categorize based on PriceType
                totalSum += totalPrice
                
                if let PriceTypeItem = dict["PriceType"] as? String, PriceTypeItem == "FLATRATE" {
                    flatRateSum += totalPrice
                } else {
                    otherSum += totalPrice
                }
            }
            
            // Calculate the total discount for FLATRATE items
            let flatRateDiscount = (AdditionalDicountDouble / 100) * flatRateSum
            
            // Calculate the total discount for other items
            let otherDiscount = ((DealerDicountDouble + SpecialDicountDouble) / 100) * otherSum
            
            // Combine the discounted amounts
            discountedAmount = flatRateDiscount + otherDiscount
            
            // Calculate the billing amount after discounts
            let billingAmount = totalSum - discountedAmount
            //billingAmountLbl.text = String(format: "₹%.2f", billingAmount)
            let BillingAmountDouble = Double(billingAmount)
            let BillingValueRounded = Int(BillingAmountDouble.rounded() )
            self.billingAmountLbl.text = "₹ " + formatBigPriceCommaInteger(BillingValueRounded)
            
            // Calculate the trade discount
            let NewTradeDiscount = totalSum - discountedAmount
            let TradeAmountValue = Double(singleton().TradeDiscount) ?? 0
            TradeDiscount = NewTradeDiscount * (TradeAmountValue / 100)
          //  PromoAmountLbl.text = String(format: "₹%.2f", TradeDiscount)
            let PromoAmountDouble = Double(TradeDiscount)
            let PromoValueRounded = Int(PromoAmountDouble.rounded() )
            self.PromoAmountLbl.text = "₹ " + formatBigPriceCommaInteger(PromoValueRounded)
            
            
            // Calculate the GST amount
            let GstAmount = totalSum - discountedAmount - TradeDiscount
            GSTValue = 0.18 * GstAmount
           // GstAmountLbl.text = String(format: "₹%.2f", GSTValue)
            let GSTAmountDouble = Double(GSTValue)
            let GSTValueRounded = Int(GSTAmountDouble.rounded() )
            self.GstAmountLbl.text = "₹ " + formatBigPriceCommaInteger(GSTValueRounded)
                   
            
            // Calculate the final total amount
            totalSumBottom = GSTValue + GstAmount
          //  BottomTotalAmountLbl.text = String(format: "₹%.2f", totalSumBottom)
            let BottomAmountDouble = Double(totalSumBottom)
            let BottomValueRounded = Int(BottomAmountDouble.rounded() )
            self.BottomTotalAmountLbl.text = "₹ " + formatBigPriceCommaInteger(BottomValueRounded)
             
            
            
            TradeDiscountStaticLbl.text = "Trade Disc (\(singleton().TradeDiscount)%)"
            
        }
        
        DiscountTotalLbl.text = ""
        DiscountAmountLbl.text = ""
        TableView.register(UINib(nibName: "CartTableViewCell", bundle: nil), forCellReuseIdentifier: "CartTableViewCell")
        TableView.delegate = self
        TableView.dataSource = self
        TableView.separatorStyle = .none
        AddressLbl.text = "Deliver to : " + singleton().Address
        DeleteAllBttn.isHidden = true
    }
    
    @IBAction func BackBttnAction(_ sender: UIButton) {
        self.navigationController?.popViewController(animated: true)
    }
    @IBAction func PlaceOrderBttnAction(_ sender: UIButton) {
        
        if isFromUpdateOrder{
            if singleton().itemarr.count == 0{
                AlertController.alert(message: "No Item")
            }else{
                self.API_UPDATE_ORDER()
            }
        }else{
            if singleton().itemarr.count == 0{
                AlertController.alert(message: "No Item")
            }else{
                self.API_CREATE_ORDER()
            }
        }
    }
    
    @objc func PlusBttnAction(sender: UIButton) {
        // Get the position of the button in its superview (the cell)
        let buttonPosition = sender.convert(CGPoint.zero, to: TableView)
        
        // Get the index path of the cell containing this button
        if let indexPath = TableView.indexPathForRow(at: buttonPosition) {
            // Access the cell using the index path
            if let cell = TableView.cellForRow(at: indexPath) as? CartTableViewCell {
                // Increment the value
                if let currentQuantity = Int(cell.QuantityLbl.text ?? "0") {
                    let newQuantity = currentQuantity + 1
                    cell.QuantityLbl.text = "\(newQuantity)"
                    
                    // Update the quantity in singleton().itemarr
                    let indexToUpdate = indexPath.row
                    if indexToUpdate < singleton().itemarr.count {
                        singleton().itemarr[indexToUpdate]["Quantity"] = "\(newQuantity)" // Store as String to maintain consistency
                        
                        // Save updated itemarr to UserDefaults
                        if let encodedData = try? NSKeyedArchiver.archivedData(withRootObject: singleton().itemarr, requiringSecureCoding: false) {
                            UserDefaults.standard.set(encodedData, forKey: "itemarr")
                        }
                        
                        // Recalculate the totals
                        self.recalculateTotals()
                        
                        // Reload the specific row to reflect changes
                        self.TableView.reloadRows(at: [indexPath], with: .none)
                    }
                }
            }
        }
    }

    func recalculateTotals() {
        var totalSum: Double = 0.0
        var flatRateSum: Double = 0.0
        var otherSum: Double = 0.0
        
        let AdditionalDicountDouble: Double = Double(singleton().AdditionalDiscount) ?? 0
        let DealerDicountDouble: Double = Double(singleton().DealerDiscount) ?? 0
        let SpecialDicountDouble: Double = Double(singleton().SpecialDiscount) ?? 0
        
        // Iterate through the array and sum up the values
        for dict in singleton().itemarr {
            var unitPrice: Double = 0.0
            var quantity: Double = 1.0
            var SPQValue: Double = 0.0

            // Extract UnitPrice
            if let unitPriceValue = dict["UnitPrice"] {
                if let unitPriceString = unitPriceValue as? String, let price = Double(unitPriceString) {
                    unitPrice = price
                } else if let unitPriceInt = unitPriceValue as? Int {
                    unitPrice = Double(unitPriceInt)
                } else if let unitPriceDouble = unitPriceValue as? Double {
                    unitPrice = unitPriceDouble
                } else {
                    print("Error: UnitPrice is not a valid type in dictionary: \(dict)")
                }
            }
            
            // Extract Quantity
            if let quantityString = dict["Quantity"] as? String, let qty = Double(quantityString) {
                quantity = qty
            } else if let quantityInt = dict["Quantity"] as? Int {
                quantity = Double(quantityInt)
            } else if let quantityDouble = dict["Quantity"] as? Double {
                quantity = quantityDouble
            }
            
            if let SPQValues = dict["SalesQtyPerPackUnit"] {
                if let SPQString = SPQValues as? String, let SPQ = Double(SPQString) {
                    SPQValue = SPQ
                } else if let unitPriceInt = SPQValues as? Int {
                    SPQValue = Double(unitPriceInt)
                } else if let unitPriceDouble = SPQValues as? Double {
                    SPQValue = unitPriceDouble
                } else {
                    print("Error: UnitPrice is not a valid type in dictionary: \(dict)")
                }
            }
            
            // Calculate the total price for this item
            let totalPrice = unitPrice * quantity * SPQValue
            totalSum += totalPrice
            
            // Categorize based on PriceType
            if let PriceTypeItem = dict["PriceType"] as? String, PriceTypeItem == "FLATRATE" {
                flatRateSum += totalPrice
            } else {
                otherSum += totalPrice
            }
        }
        
        // Calculate the total discount for FLATRATE items
        let flatRateDiscount = (AdditionalDicountDouble / 100) * flatRateSum
        
        // Calculate the total discount for other items
        let otherDiscount = ((DealerDicountDouble + SpecialDicountDouble) / 100) * otherSum
        
        // Combine the discounted amounts
        let discountedAmount = flatRateDiscount + otherDiscount
        
        // Calculate the billing amount after discounts
        let billingAmount = totalSum - discountedAmount
       // billingAmountLbl.text = String(format: "₹%.2f", billingAmount)
        let BillingAmountDouble = Double(billingAmount)
        let BillingValueRounded = Int(BillingAmountDouble.rounded() )
        self.billingAmountLbl.text = "₹ " + formatBigPriceCommaInteger(BillingValueRounded)
        
        
        // Calculate the trade discount
        let NewTradeDiscount = totalSum - discountedAmount
        let TradeAmountValue = Double(singleton().TradeDiscount) ?? 0
        let TradeDiscount = NewTradeDiscount * (TradeAmountValue / 100)
     //   PromoAmountLbl.text = String(format: "₹%.2f", TradeDiscount)
        let PromoAmountDouble = Double(TradeDiscount)
        let PromoValueRounded = Int(PromoAmountDouble.rounded() )
        self.PromoAmountLbl.text = "₹ " + formatBigPriceCommaInteger(PromoValueRounded)
        
        
        // Calculate the GST amount
        let GstAmount = totalSum - discountedAmount - TradeDiscount
        let GSTValue = 0.18 * GstAmount
        //GstAmountLbl.text = String(format: "₹%.2f", GSTValue)
        let GSTAmountDouble = Double(GSTValue)
        let GSTValueRounded = Int(GSTAmountDouble.rounded() )
        self.GstAmountLbl.text = "₹ " + formatBigPriceCommaInteger(GSTValueRounded)
       
        // Calculate the final total amount
        totalSumBottom = GSTValue + GstAmount
     //   BottomTotalAmountLbl.text = String(format: "₹%.2f", totalSumBottom)
        let BottomAmountDouble = Double(totalSumBottom)
        let BottomValueRounded = Int(BottomAmountDouble.rounded() )
        self.BottomTotalAmountLbl.text = "₹ " + formatBigPriceCommaInteger(BottomValueRounded)
        
    }


    @objc func MinusBttnAction(sender: UIButton) {
        // Get the position of the button in its superview (the cell)
        let buttonPosition = sender.convert(CGPoint.zero, to: TableView)
        
        // Get the index path of the cell containing this button
        if let indexPath = TableView.indexPathForRow(at: buttonPosition) {
            // Access the cell using the index path
            if let cell = TableView.cellForRow(at: indexPath) as? CartTableViewCell {
                // Get the current quantity and decrement it
                if let currentQuantity = Int(cell.QuantityLbl.text ?? "0") {
                    // Decrement the quantity
                    let newQuantity = currentQuantity - 1
                    
                    // Update the quantity label
                    cell.QuantityLbl.text = "\(newQuantity)"
                    
                    // Update the quantity in singleton().itemarr
                    let indexToUpdate = indexPath.row
                    if indexToUpdate < singleton().itemarr.count {
                        if newQuantity > 0 {
                            // If quantity is greater than 0, update it in itemarr
                            singleton().itemarr[indexToUpdate]["Quantity"] = newQuantity
                        } else {
                            // If quantity reaches 0, remove the item from itemarr
                            singleton().itemarr.remove(at: indexToUpdate)
                            self.TableView.reloadData()
                        }
                        
                        // Save updated itemarr to UserDefaults
                        if let encodedData = try? NSKeyedArchiver.archivedData(withRootObject: singleton().itemarr, requiringSecureCoding: false) {
                            UserDefaults.standard.set(encodedData, forKey: "itemarr")
                         }
                        
                        self.recalculateTotals()
                        // Reload the specific row to reflect changes
                        self.TableView.reloadRows(at: [indexPath], with: .none)
                    }
                }
            }
        }
    }


        @IBAction func DeleteAllBttnAction(_ sender: UIButton) {
            
            let alertController = UIAlertController(title: "", message: "Are you sure you want to Delete All?", preferredStyle: .alert)
            
            let okAction = UIAlertAction(title: "NO", style: UIAlertAction.Style.default) {
                UIAlertAction in
                
            }
            
            let Cancel = UIAlertAction(title: "YES", style: UIAlertAction.Style.destructive) {
                UIAlertAction in
                singleton().itemarr.removeAll()
                if let encodedData = try? NSKeyedArchiver.archivedData(withRootObject: singleton().itemarr, requiringSecureCoding: false) {
                    UserDefaults.standard.set(encodedData, forKey: "itemarr")
                }
                self.TableView.reloadData()
            }
            alertController.addAction(okAction)
            alertController.addAction(Cancel)
            
            self.present(alertController, animated: true, completion: nil)
            
        }
        @objc func deleteAction(sender: UIButton){
            
            let alertController = UIAlertController(title: "", message: "Are you sure you want to Remove From Cart?", preferredStyle: .alert)
            
            let okAction = UIAlertAction(title: "NO", style: UIAlertAction.Style.default) {
                UIAlertAction in
                
            }
            
            let Cancel = UIAlertAction(title: "YES", style: UIAlertAction.Style.destructive) {
                UIAlertAction in
                // Get the position of the button in its superview (the cell)
                let buttonPosition = sender.convert(CGPoint.zero, to: self.TableView)
                
                // Get the index path of the cell containing this button
                if let indexPath = self.TableView.indexPathForRow(at: buttonPosition) {
                    // Access the cell using the index path
                    if let cell = self.TableView.cellForRow(at: indexPath) as? CartTableViewCell {
                        // Get the current quantity and decrement it
                        // If the quantity becomes zero, remove the item
                        if let itemNameToRemove = cell.ItemNameLbl.text {
                            if let indexToRemove = singleton().itemarr.firstIndex(where: { ($0["ItemDescription"] as? String) == itemNameToRemove }) {
                                singleton().itemarr.remove(at: indexToRemove)
                            }
                        }
                    }
                }
                if let encodedData = try? NSKeyedArchiver.archivedData(withRootObject: singleton().itemarr, requiringSecureCoding: false) {
                    UserDefaults.standard.set(encodedData, forKey: "itemarr")
                }
                
                self.recalculateTotals()
 
                self.TableView.reloadData()
            }
            alertController.addAction(okAction)
            alertController.addAction(Cancel)
            
            self.present(alertController, animated: true, completion: nil)
            
        }
    }

extension CartViewController : UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return  singleton().itemarr.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let cell = tableView.dequeueReusableCell(withIdentifier: "CartTableViewCell", for: indexPath) as! CartTableViewCell
        
        let data = singleton().itemarr[indexPath.row]
        cell.ItemNameLbl.text = data["ItemDescription"] as? String
        cell.discountLbl.text = ""// "\(data["DiscountPercent"] ?? "0")%"//"\(data["DiscountPercent"] as? String)%"
        cell.PlusMinusView.isHidden = false
     // cell.billingAmtLbl.text = "₹\(data["UnitPrice"] ?? "")"
        cell.QuantityLbl.text = "\(data["Quantity"] ?? "")"
        cell.DeleteIcon.tag = indexPath.row
        
        cell.DealerDiscountStaticLbl.text = "Dlr Disc(\(singleton().DealerDiscount)%)"
        cell.SpecialDiscountStaticLbl.text = "Spl Disc(\(singleton().SpecialDiscount)%)"
        cell.AdditionalDiscountStaticLbl.text = "Adl Disc(\(singleton().AdditionalDiscount)%)"
        cell.DeleteIcon.addTarget(self, action: #selector(deleteAction), for: .touchUpInside)
     
        cell.PlusBttn.tag = indexPath.row
        cell.MinusBttn.tag = indexPath.row
        cell.PlusBttn.addTarget(self, action: #selector(PlusBttnAction), for: .touchUpInside)
        cell.MinusBttn.addTarget(self, action: #selector(MinusBttnAction), for: .touchUpInside)
        
        
        // Fetch the unit price and quantity
        var unitPrice: Double = 0.0
        if let unitPriceValue = data["UnitPrice"] {
            if let unitPriceString = unitPriceValue as? String, let price = Double(unitPriceString) {
                unitPrice = price
            } else if let unitPriceInt = unitPriceValue as? Int {
                unitPrice = Double(unitPriceInt)
            } else if let unitPriceDouble = unitPriceValue as? Double {
                unitPrice = unitPriceDouble
            }
        }

        var quantity: Double = 1.0
        if let quantityString = data["Quantity"] as? String, let qty = Double(quantityString) {
            quantity = qty
        } else if let quantityInt = data["Quantity"] as? Int {
            quantity = Double(quantityInt)
        } else if let quantityDouble = data["Quantity"] as? Double {
            quantity = quantityDouble
        }

        var SPQValue: Double = 0.0

        if let SPQValues = data["SalesQtyPerPackUnit"] {
            if let SPQString = SPQValues as? String, let SPQ = Double(SPQString) {
                SPQValue = SPQ
            } else if let unitPriceInt = SPQValues as? Int {
                SPQValue = Double(unitPriceInt)
            } else if let unitPriceDouble = SPQValues as? Double {
                SPQValue = unitPriceDouble
            } else {
                print("Error: UnitPrice is not a valid type in dictionary: \(data)")
            }
        }
        // Calculate the total price
        let totalPrice = unitPrice * quantity * SPQValue

       // Update billing amount label with the calculated total price
       // cell.billingAmtLbl.text = "₹\(totalPrice)"
        
        let DealerDicountDouble = Double(singleton().DealerDiscount) ?? 0
        let DealerDiscount = totalPrice * (DealerDicountDouble/100)
        
        let SpecialDicountDouble = Double(singleton().SpecialDiscount) ?? 0
        let SpecialDiscount = totalPrice * (SpecialDicountDouble/100)
        
        let AdditionalDicountDouble = Double(singleton().AdditionalDiscount) ?? 0
        let AddiotnalDiscount = totalPrice * (AdditionalDicountDouble/100)

        cell.DealerDicountLbl.text = String(format: "₹%.2f", DealerDiscount)
        cell.SpecialDiscountLbl.text = String(format: "₹%.2f", SpecialDiscount)
        cell.AdditionalDiscountLbl.text = String(format: "₹%.2f", AddiotnalDiscount)
        
        cell.billingAmtLbl.text =  "₹ " + formatBigPriceCommaDouble(totalPrice)

        
        if let PriceTypeItem = data["PriceType"] {
            
            if PriceTypeItem as! String == "FLATRATE"{
                
                cell.DealerDicountLbl.text = ""
                cell.SpecialDiscountLbl.text = ""
                cell.AdditionalDiscountLbl.text = String(format: "₹%.2f", AddiotnalDiscount)
                
                cell.DealerDiscountStaticLbl.text = ""
                cell.SpecialDiscountStaticLbl.text = ""
                cell.AdditionalDiscountStaticLbl.text = "Adl Disc(\(singleton().AdditionalDiscount)%)"

            }else{
                
                cell.DealerDicountLbl.text = String(format: "₹%.2f", DealerDiscount)
                cell.SpecialDiscountLbl.text = String(format: "₹%.2f", SpecialDiscount)
                cell.AdditionalDiscountLbl.text = ""
                
                cell.DealerDiscountStaticLbl.text = "Dlr Disc(\(singleton().DealerDiscount)%)"
                cell.SpecialDiscountStaticLbl.text = "Spl Disc(\(singleton().SpecialDiscount)%)"
                cell.AdditionalDiscountStaticLbl.text = ""
            }
        }
        
        let imageURLString = DEVELOPMENT_WEBSERVICES_BASEURL + "\(data["Image"] ?? "")"
        if data["Image"] as! String == "" {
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
}
extension CartViewController {
    
     func API_CREATE_ORDER(){
        
         let formatter = DateFormatter()
         formatter.dateFormat = "yyyy-MM-dd"
         let currentDate = formatter.string(from: Date())
         let formatter1 = DateFormatter()
         formatter1.dateFormat = "HH:mm:ss"
         let currentTime = formatter1.string(from: Date())
                  
         let tenDayDate = Calendar.current.date(byAdding: .day, value: 10, to: Date())

         var requestDic = [String:Any]()
 
         self.showLoader()
 
                    AddresDetails = [
                        
                        "BillToBuilding":"",
                        "ShipToState":"RJ",
                        "BillToCity":"Alwar",
                        "ShipToCountry":"IN",
                        "BillToZipCode":"301001",
                        "ShipToStreet":"Old Station Road",
                        "BillToState":"RJ",
                        "ShipToZipCode":"301001",
                        "BillToStreet":"Old Station Road",
                        "ShipToBuilding":"",
                        "ShipToCity":"Alwar",
                        "BillToCountry":"IN",
                        "PlaceOfSupply":"RJ",
                        "U_SCOUNTRY":"",
                        "U_SSTATE":"",
                        "U_SHPTYPB":"",
                        "U_BSTATE":"",
                        "U_BCOUNTRY":"",
                        "U_SHPTYPS":"",
                        "ShipToDistrict":"",
                        "BillToDistrict":""
                         
                    ]
         
         var AddressjsonDataConverted = ""
         let encoder = JSONEncoder()
         
         if let jsonData = try? encoder.encode(AddresDetails) {
             if let jsonString = String(data: jsonData, encoding: .utf8) {
                 AddressjsonDataConverted = jsonString
             }
         }
 
         requestDic["CardCode"] = singleton().cardCode
         requestDic["TaxDate"] = currentDate
         requestDic["DocDueDate"] = currentDate
         requestDic["DocDate"] = currentDate
         requestDic["ContactPersonCode"] = singleton().ContactPersonCode
         requestDic["DiscountPercent"] = "\(singleton().TradeDiscount)"
         requestDic["CardName"] = singleton().CardName
         requestDic["Comments"] = ""
         requestDic["SalesPersonCode"] = singleton().SalesEmployeeCode
         requestDic["Unit"] = 1
         requestDic["PayTermsGrpCode"] = 2
         requestDic["Series"] = 90
         requestDic["DocumentStatus"] = "bost_Open"
         requestDic["CancelStatus"] = "csNo"
         requestDic["CreationDate"] = currentDate
         requestDic["CreateDate"] = currentDate
         requestDic["CreateTime"] = currentTime
         requestDic["U_OPPID"] = ""
         requestDic["U_OPPRNM"] = ""
         requestDic["U_QUOTID"] = ""
         requestDic["U_QUOTNM"] = ""
         requestDic["DocCurrency"] = "INR"
         requestDic["Link"] = ""
         requestDic["DocTotal"] = "\(totalSumBottom)"

         requestDic["ApprovalStatus"] = "Pending"
         requestDic["CreatedBy"] = singleton().SalesEmployeeCode
         requestDic["FreeDelivery"] = ""
         requestDic["PaymentType"] = ""
         requestDic["DeliveryMode"] = ""
         requestDic["DeliveryTerm"] = ""
         requestDic["AdditionalCharges"] = ""
         requestDic["TermCondition"] = ""
         requestDic["DeliveryCharge"] = "0"
         requestDic["U_LAT"] = ""
         requestDic["U_LONG"] = ""
         requestDic["AddressExtension"] = AddresDetails// AddressjsonDataConverted
         requestDic["DocumentLines"] = singleton().itemarr
 
         Debug.log("Req is  ==\(requestDic)")
         
        ServiceHelper.request(requestDic, method: .post, apiName: API_CREATE_SALE_ORDER_REQ, hudType: .simple) {(result, error, code) in
            
            self.hideLoader()
            
            if result == nil{  AlertController.alert(title: "", message: "Something went wrong.");return}
            
            let responseDict = result as! [String:Any]
            let responseCode = responseDict.validatedValue("status", expected: 0 as AnyObject) as! Int
            let responseMessagefromServer = responseDict.validatedValue("message", expected: "" as AnyObject) as! String
            if responseCode == 200
            {
                Debug.log("Place Order Response == \(String(describing: result))")
                singleton().itemarr.removeAll()
                if let encodedData = try? NSKeyedArchiver.archivedData(withRootObject: singleton().itemarr, requiringSecureCoding: false) {
                    UserDefaults.standard.set(encodedData, forKey: "itemarr")
                }

                let alertController = UIAlertController(title: "", message: "Order Request Created", preferredStyle: .alert)
                let OkAction = UIAlertAction(title: "Ok", style: UIAlertAction.Style.default) {
                    UIAlertAction in
                     for controller in self.navigationController!.viewControllers as Array {
                        if controller.isKind(of: OrdersTabViewController.self) {
                            self.navigationController!.popToViewController(controller, animated: true)
                            break
                        }
                    }
                }
            alertController.addAction(OkAction)
            self.present(alertController, animated: true, completion: nil)
              
            }
            else
            {
                AlertController.alert(message: responseMessagefromServer)
            }
        }
    }
    
     func API_UPDATE_ORDER(){
        
         let formatter = DateFormatter()
         formatter.dateFormat = "yyyy-MM-dd"
         let currentDate = formatter.string(from: Date())
         let formatter1 = DateFormatter()
         formatter1.dateFormat = "HH:mm:ss"
         let currentTime = formatter1.string(from: Date())
                  
         let tenDayDate = Calendar.current.date(byAdding: .day, value: 10, to: Date())

         var requestDic = [String:Any]()
 
         self.showLoader()
 
         
        
                    AddresDetails = [
                        "id":OrderAddresId,
                        "BillToBuilding":singleton().block,
                        "ShipToState":singleton().state,
                        "BillToCity":singleton().city,
                        "ShipToCountry":"IN",
                        "BillToZipCode":"301001",
                        "ShipToStreet":"Old Station Road",
                        "BillToState":"RJ",
                        "ShipToZipCode":"301001",
                        "BillToStreet":"Old Station Road",
                        "ShipToBuilding":singleton().block,
                        "ShipToCity":singleton().city,
                        "BillToCountry":"IN",
                        "PlaceOfSupply":singleton().state,
                        "U_SCOUNTRY":"",
                        "U_SSTATE":"",
                        "U_SHPTYPB":"",
                        "U_BSTATE":"",
                        "U_BCOUNTRY":"",
                        "U_SHPTYPS":"",
                        "ShipToDistrict":"",
                        "BillToDistrict":""
                         
                    ]
         
         var AddressjsonDataConverted = ""
         let encoder = JSONEncoder()
         
         if let jsonData = try? encoder.encode(AddresDetails) {
             if let jsonString = String(data: jsonData, encoding: .utf8) {
                 AddressjsonDataConverted = jsonString
             }
         }
 
         requestDic["id"] = self.SelectedOrderId
         requestDic["CardCode"] = singleton().cardCode
         requestDic["TaxDate"] = currentDate
         requestDic["DocDueDate"] = currentDate
         requestDic["DocDate"] = currentDate
         requestDic["ContactPersonCode"] = singleton().ContactPersonCode
         requestDic["DiscountPercent"] = "\(singleton().TradeDiscount)"
         requestDic["CardName"] = singleton().CardName
         requestDic["Comments"] = ""
         requestDic["SalesPersonCode"] = singleton().SalesEmployeeCode
         requestDic["Unit"] = 1
         requestDic["PayTermsGrpCode"] = 2
         requestDic["Series"] = 90
         requestDic["DocumentStatus"] = "bost_Open"
         requestDic["CancelStatus"] = "csNo"
         requestDic["CreationDate"] = currentDate
         requestDic["UpdateDate"] = currentDate
         requestDic["UpdateTime"] = currentTime
         requestDic["U_OPPID"] = ""
         requestDic["U_OPPRNM"] = ""
         requestDic["U_QUOTID"] = ""
         requestDic["U_QUOTNM"] = ""
         requestDic["DocCurrency"] = "INR"
         requestDic["Link"] = ""
         requestDic["DocTotal"] = "\(totalSumBottom)"

         requestDic["ApprovalStatus"] = "Pending"
         requestDic["CreatedBy"] = singleton().SalesEmployeeCode
         requestDic["FreeDelivery"] = ""
         requestDic["PaymentType"] = ""
         requestDic["DeliveryMode"] = ""
         requestDic["DeliveryTerm"] = ""
         requestDic["AdditionalCharges"] = ""
         requestDic["TermCondition"] = ""
         requestDic["DeliveryCharge"] = "0"
         requestDic["U_LAT"] = ""
         requestDic["U_LONG"] = ""
         requestDic["AddressExtension"] = AddresDetails// AddressjsonDataConverted
         requestDic["DocumentLines"] = singleton().itemarr
 
         Debug.log("Req is  ==\(requestDic)")
         
        ServiceHelper.request(requestDic, method: .post, apiName: API_UPDATE_SALE_ORDER_REQ, hudType: .simple) {(result, error, code) in
            
            self.hideLoader()
            
            if result == nil{  AlertController.alert(title: "", message: "Something went wrong.");return}
            
            let responseDict = result as! [String:Any]
            let responseCode = responseDict.validatedValue("status", expected: 0 as AnyObject) as! Int
            let responseMessagefromServer = responseDict.validatedValue("message", expected: "" as AnyObject) as! String
            if responseCode == 200
            {
                
                singleton().itemarr.removeAll()
                if let encodedData = try? NSKeyedArchiver.archivedData(withRootObject: singleton().itemarr, requiringSecureCoding: false) {
                    UserDefaults.standard.set(encodedData, forKey: "itemarr")
                }

                let alertController = UIAlertController(title: "", message: "Order Request Updated", preferredStyle: .alert)
                let OkAction = UIAlertAction(title: "Ok", style: UIAlertAction.Style.default) {
                    UIAlertAction in
                     for controller in self.navigationController!.viewControllers as Array {
                        if controller.isKind(of: OrdersTabViewController.self) {
                            self.navigationController!.popToViewController(controller, animated: true)
                            break
                        }
                    }
                }
            alertController.addAction(OkAction)
            self.present(alertController, animated: true, completion: nil)
              
            }
            else
            {
                AlertController.alert(message: responseMessagefromServer)
            }
        }
    }
    
    func AllPArtyLists(){
        
        
        let requestDic = ["id": SelectedOrderId]  as [String : Any]
        self.showLoader()
        
        ServiceHelper.request(requestDic, method: .post, apiName: API_OrderReq_One_Invoice, hudType: .simple) {(result, error, code) in
            self.hideLoader()
            
            if result == nil{  AlertController.alert(title: "", message: "Something went wrong.");return}
            
            let responseDict = result as! [String:Any]
            let responseCode = responseDict.validatedValue("status", expected: "" as AnyObject) as! String
            let responseMessagefromServer = responseDict.validatedValue("message", expected: "" as AnyObject) as! String
            let resultsTempDict = responseDict.validatedValue("data", expected: [[:]] as AnyObject) as! [[String : Any]]
            
            if responseCode == "200"
            {
                
                let IncomingPayments = resultsTempDict[0].validatedValue("DocumentLines", expected: [[:]] as AnyObject) as! [[String : Any]]
                
                self.IncomingPaymentsList.removeAll()
                self.IncomingPaymentsList = InvoiceDetails.IncomingPayments(responseArray: IncomingPayments)
            }
        }
    }
}
