//
//  OrdersSubCategoryViewController.swift
//  DMSApp
//
//  Created by mac on 10/03/24.
//


import UIKit

class OrdersSubCategoryViewController: UIViewController, SearchItemSelection{

    @IBOutlet weak var moreCollectionView: UICollectionView!
    
    @IBOutlet weak var SearchView: UIView!
    
    @IBOutlet weak var TitleHeaderLbl: UILabel!
    
    let moreImage = ["leads", "order", "order", "campaign", "cashDiscount", "ledger", "customerImg", "quotation", "invoiceImg", "inventoryImg", "delivery", "location", "calender","campaign"]
    let moreImageName = ["Order", "Report", "Documents", "Complaints", "TOD", "Enquiry", "Sales Return", "Scheme", "Media", "Notification", "Feedback", "Contact Us", "About Us","Term of Use"]
    
    var CategoryList = [ItemModelClass]()
    var SelectedCategory = ""
    
  
    override func viewDidLoad() {
        super.viewDidLoad()
       
        TitleHeaderLbl.text = SelectedCategory
        API_Sub_CategoryList()
        let nibCell=UINib(nibName: "MoreCollectionViewCell", bundle: nil)
        moreCollectionView.register(nibCell, forCellWithReuseIdentifier: "MoreCollectionViewCell")
        SearchView.setCorner(borderWidth: 1, borderColor: AppColor.greenThemeColor?.cgColor, cornerRadius: SearchView.frame.height/2)
     
    }
    override func viewWillAppear(_ animated: Bool) {

        // Load data from UserDefaults
        if let decodedData = UserDefaults.standard.data(forKey: "itemarr"),
            let savedItemArray = try? NSKeyedUnarchiver.unarchiveTopLevelObjectWithData(decodedData) as? [[String: Any]] {
            // Use the savedItemArray
            singleton().itemarr = savedItemArray
        }
 
       
    }

    @IBAction func BackBttnAction(_ sender: UIButton) {
        
        self.navigationController?.popViewController(animated: true)
        
    }
    @IBAction func SearchBttnAction(_ sender: UIButton) {
        
        let search = self.storyboard?.instantiateViewController(withIdentifier: "SearchPopUpViewController") as! SearchPopUpViewController
        search.modalPresentationStyle = .overFullScreen
        search.delegate = self
        self.present(search, animated: false)
    }
    
    func selectedItemCat(SelectedCat: String, SelectedSubCat: String, SelectedItem: String, SelectedType: String) {
        
        if SelectedType == "Category"{
            let OrdersCategory = self.storyboard?.instantiateViewController(withIdentifier: "OrdersSubCategoryViewController") as! OrdersSubCategoryViewController
            OrdersCategory.SelectedCategory = SelectedCat
            self.navigationController?.pushViewController(OrdersCategory, animated: true)
        }else if SelectedType == "SubCategory"{
//            let OrdersCategory = self.storyboard?.instantiateViewController(withIdentifier: "OrdersItemsViewController") as! OrdersItemsViewController
//            OrdersCategory.groupCode = SelectedCat
//            self.navigationController?.pushViewController(OrdersCategory, animated: true)
        }else{
            
        }
    }
    
    @IBAction func GoToCartAction(_ sender: UIButton) {
        
        if singleton().itemarr.count == 0{
            AlertController.alert(message: "Your Cart is Empty")
        }else{
//            let cart = self.storyboard?.instantiateViewController(withIdentifier: "CartViewController") as! CartViewController
//            cart.hidesBottomBarWhenPushed = true
//            self.navigationController?.pushViewController(cart, animated: true)
        }
    }
 }

extension OrdersSubCategoryViewController: UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return CategoryList.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
//        return UICollectionViewCell()
        let cell = moreCollectionView.dequeueReusableCell(withReuseIdentifier: "MoreCollectionViewCell", for: indexPath) as! MoreCollectionViewCell
        
        cell.moreLabel.text = CategoryList[indexPath.row].U_UTL_ITSBG
        cell.moreImageWidth.constant = (UIScreen.main.bounds.width)/4.1
        cell.layer.cornerRadius = 5
        cell.moreImage.contentMode = .scaleAspectFit//.scaleAspectFill
        cell.moreImage.layer.cornerRadius = 5

        let imageURLString = DEVELOPMENT_WEBSERVICES_BASEURL + CategoryList[indexPath.row].SubCategoryImage
        if CategoryList[indexPath.row].SubCategoryImage.isEmpty {
                    cell.moreImage.image = UIImage(named: "NoImgIcon")
                } else if let imageURL = URL(string: imageURLString) {
                    cell.imageURL = imageURL
                    URLSession.shared.dataTask(with: imageURL) { [weak self, weak cell] data, response, error in
                        guard let self = self, let cell = cell else { return }
                        if let error = error {
                            print("Error loading image: \(error.localizedDescription)")
                            DispatchQueue.main.async {
                                cell.moreImage.image = UIImage(named: "NoImgIcon")
                            }
                            return
                        }
                        if let data = data, let image = UIImage(data: data) {
                            if cell.imageURL == imageURL {
                                DispatchQueue.main.async {
                                    cell.moreImage.image = image
                                    cell.moreImage.layer.cornerRadius = 10
                                    cell.moreImage.contentMode = .scaleAspectFill
                                }
                            }
                        } else {
                            DispatchQueue.main.async {
                                cell.moreImage.image = UIImage(named: "NoImgIcon")
                            }
                        }
                    }.resume()
                }
        
        return cell
    }
    func collectionView(_ collectionView: UICollectionView, willDisplay cell: UICollectionViewCell, forItemAt indexPath: IndexPath) {
        
        
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let collectionwidth = collectionView.bounds.width
        
        return CGSize(width: collectionwidth/3.5, height: 135)
    }
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumInteritemSpacingForSectionAt section: Int) -> CGFloat {
        return 2
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumLineSpacingForSectionAt section: Int) -> CGFloat {
        return 2
    }
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, insetForSectionAt section: Int) -> UIEdgeInsets {
        return UIEdgeInsets(top: 0, left: 5, bottom: 0, right: 5)
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
       
        let OrdersCategory = OrdersItemsViewController.instantiate(fromAppStoryboard: .Customer)
        OrdersCategory.SelectedCategory = CategoryList[indexPath.row].U_UTL_ITMCT
        OrdersCategory.groupCode = CategoryList[indexPath.row].U_UTL_ITSBG

        self.navigationController?.pushViewController(OrdersCategory, animated: true)
    
    }
    
}
extension OrdersSubCategoryViewController{
    
    
    func API_Sub_CategoryList(){
        
        var requestDic = [String:Any]()
 
        self.showLoader()
 
        requestDic["U_UTL_ITMCT"] = SelectedCategory
        Debug.log("Req is  ==\(requestDic)")
        
        ServiceHelper.request(requestDic, method: .post, apiName: API_all_subCategory, hudType: .simple) {(result, error, code) in
            
            self.hideLoader()
            
            if result == nil{  AlertController.alert(title: "", message: "Something went wrong.");return}
            
            let responseDict = result as! [String:Any]
            let responseCode = responseDict.validatedValue("status", expected: 0 as AnyObject) as! Int
            let responseMessagefromServer = responseDict.validatedValue("message", expected: "" as AnyObject) as! String
            if responseCode == 200
            {
                
                Debug.log("Response category  ==\(responseDict)")
                
                let resultsTempDict = responseDict.validatedValue("data", expected: [[:]] as AnyObject) as! [[String : Any]]
                self.CategoryList.removeAll()
                self.CategoryList = ItemModelClass.ItemsList(responseArray: resultsTempDict)
                
                
               self.moreCollectionView.reloadData()
 
            }
            else
            {
                AlertController.alert(message: responseMessagefromServer)
            }
        }
    }
}
extension OrdersSubCategoryViewController: UITextFieldDelegate{
    
    
    
    
}
