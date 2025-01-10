//
//  PartyListViewController.swift
//  BridgeB2C
//
//  Created by Ashutosh on 31/03/23.
//

import UIKit
import SafariServices
import DropDown
import CoreData
import PieCharts
import Charts
import SideMenu

class CustomerOrdersTabViewController: UIViewController, SearchItemSelection {
    private var horizontalScrollOffset: CGFloat = 0.0


    var IsAmountFilterSelected = false
    var IsQuantityFilterSelected = false

    @IBOutlet weak var DispatchView: UIView!
    @IBOutlet weak var MrqueLbl: UILabel!
    @IBOutlet weak var SearchView: UIView!
    @IBOutlet weak var OrderUnderAppBttn: UIButton!
    
    @IBOutlet weak var SearchTextView: UITextField!
    private var isAnimating = false

    @IBOutlet weak var OrderWiseUnderAppView: UIView!
    @IBOutlet weak var CategoryCollectionView: UICollectionView!
    @IBOutlet weak var BannerCollectionView: UICollectionView!
    @IBOutlet weak var CartCountlbl: UILabel!

    @IBOutlet weak var DynamicTextFieldSearch: UITextField!
    @IBOutlet weak var ItemsCollectionView: UICollectionView!
    @IBOutlet weak var PageControl: UIPageControl!
    @IBOutlet weak var OrderTableView: UITableView!
    @IBOutlet weak var DownloadView: UIView!
    @IBOutlet weak var profileBtn: UIButton!
    @IBOutlet weak var ProfileIcon: UIImageView!
    @IBOutlet weak var DispatchTableView: UITableView!
    @IBOutlet weak var TableView: UITableView!
    @IBOutlet weak var UserNameLbl: UILabel!
    var CreditNote = [CreditNoteModel]()
    let dropDown = DropDown()
    var BannerImageArray = ["Banner","Lights","Banner"]
    var SchemeData = [SchemeModelClass]()
    var ItemsData = [ItemModelClass]()
    var OrderTypeSelected = "reorder"    //      "Type": "reorder"       # reorder / usual
    var CategoryList = [ItemModelClass]()

    @IBOutlet weak var segmentHeaderTab: UISegmentedControl!
    var DispatchNowModel = [CreditNoteModel]()

    @IBOutlet weak var UsualOrderBttn: UIButton!
    @IBOutlet weak var ReorderBttn: UIButton!
    var orderByName = "a-z"
    var OrderByAmt = "asc"
    
    var businessPartnerListArray = [businessPartnerModelClass]()
    var timer: Timer?
    var currentPage = 0
    var page = 1
    var limit = 20
    var totalDataCount : Int = 0
    var searchActive : Bool = false
    var searchTextData = ""
    var SelectedZone = ""
    private var searchTimer: Timer?

 //   let marqueeLabel = UILabel()

//    private let dynamicPlaceholders = ["Leds", "Flood Lights", "Ceiling Light", "Accessories", "Track Light"]
//    private var currentIndex = 0
//    private var placeholderTimer: Timer?
//    private let staticPlaceholder = "Search For "
//
    private let staticPlaceholderAttributes: [NSAttributedString.Key: Any] = [
          .foregroundColor: UIColor.gray,
          .font: UIFont.systemFont(ofSize: 14)
      ]
      private let dynamicPlaceholderAttributes: [NSAttributedString.Key: Any] = [
          .foregroundColor: UIColor.black,
          .font: UIFont.systemFont(ofSize: 14)
      ]

    private let placeholders = ["Leds", "Flood Lights", "Ceiling Light", "Accessories", "Track Light"]
    private let texts = ["Leds", "Flood Lights", "Ceiling Light", "Accessories", "Track Light"]

    
    private var currentIndex = 0
    private var placeholderTimer: Timer?
    
    private let placeholderFont = UIFont.systemFont(ofSize: 14)
    private let placeholderColor = UIColor.black

    override func viewDidLoad() {
        super.viewDidLoad()
        DispatchTableView.isHidden = true
        DispatchView.isHidden = true
        TableView.isHidden = true
        CartCountlbl.clipsToBounds = true
        CartCountlbl.layer.cornerRadius = 10
        OrderWiseUnderAppView.isHidden = true
        TableView.register(UINib(nibName: "DispatchTableViewCell", bundle: nil), forCellReuseIdentifier: "DispatchTableViewCell")

       
        TableView.register(UINib(nibName: "DispatchHeaderTableViewCell", bundle: nil), forCellReuseIdentifier: "DispatchHeaderTableViewCell")
        TableView.register(UINib(nibName: "FooterOrderTableViewCell", bundle: nil), forCellReuseIdentifier: "FooterOrderTableViewCell")

        
        TableView.register(UINib(nibName: "PendingSaleOrderHeaderTableCell", bundle: nil), forCellReuseIdentifier: "PendingSaleOrderHeaderTableCell")
        TableView.register(UINib(nibName: "PendingSaleOrderListTableCell", bundle: nil), forCellReuseIdentifier: "PendingSaleOrderListTableCell")
        
        DispatchTableView.register(HorizontalScrollTableViewCell.self, forCellReuseIdentifier: HorizontalScrollTableViewCell.identifier)
        DispatchTableView.translatesAutoresizingMaskIntoConstraints = false

        CategoryCollectionView.dataSource = self
        CategoryCollectionView.delegate = self
        let nibCell=UINib(nibName: "MoreCollectionViewCell", bundle: nil)
        CategoryCollectionView.register(nibCell, forCellWithReuseIdentifier: "MoreCollectionViewCell")
        
        BannerCollectionView.dataSource = self
        BannerCollectionView.delegate = self
        
        ItemsCollectionView.dataSource = self
        ItemsCollectionView.delegate = self
        ItemsCollectionView.register(nibCell, forCellWithReuseIdentifier: "MoreCollectionViewCell")
        
        TableView.contentInsetAdjustmentBehavior = .never
        DispatchTableView.contentInsetAdjustmentBehavior = .automatic

        if #available(iOS 15.0, *) {
            TableView.sectionHeaderTopPadding = 0
            DispatchTableView.sectionHeaderTopPadding = 0
        } else {
            // Fallback on earlier versions
        }
        ProfileIcon.layer.cornerRadius = 17.5
        TableView.separatorStyle = .singleLine
        DispatchTableView.dataSource = self
        DispatchTableView.delegate = self
        DispatchTableView.isScrollEnabled = true
        //    setupPieChart()
        DownloadView.layer.cornerRadius = 5
     
        if #available(iOS 13.0, *) {
            self.UsualOrderBttn.backgroundColor = UIColor.systemBackground
        } else {
            // Fallback on earlier versions
        }
        self.ReorderBttn.backgroundColor = UIColor(named: "ThemeColor")

        self.ReorderBttn.setTitle("Recent Orders", for: .normal)
        self.UsualOrderBttn.setTitle("Recent Search", for: .normal)

        APIToGetUserProfile()
        API_CategoryListNew()
        AllSchemesList()
        AllOrdersReordersList()
        timer = Timer.scheduledTimer(timeInterval: 5, target: self, selector: #selector(autoSlide), userInfo: nil, repeats: true)
        
        MrqueLbl.text = placeholders[currentIndex]
        MrqueLbl.frame = CGRect(x: 0, y: SearchView.frame.height, width: SearchView.frame.width, height: MrqueLbl.frame.height) // Initially positioned below SearchView
        SearchView.setCorner(borderWidth: 1, borderColor: AppColor.greenThemeColor?.cgColor, cornerRadius: SearchView.frame.height/6)
        NotificationCenter.default.addObserver(self, selector: #selector(self.dismissSidemenu(notification:)), name: Notification.Name("DissmissSideMenu"), object: nil)

    }
    
    @objc func dismissSidemenu(notification: Notification) {
        self.tabBarController?.selectedIndex = 0


    }
    
    func animateLabelToCenter() {
          let centerY = (SearchView.frame.height - MrqueLbl.frame.height) / 2
          UIView.animate(withDuration: 0.5, delay: 0, options: [.curveLinear], animations: {
              self.MrqueLbl.frame.origin.y = centerY
          }, completion: { finished in
              if finished {
                  self.changeTextAndHold()
              }
          })
      }

      func changeTextAndHold() {
          // Update the text and hold for 1 second
//          currentIndex = (currentIndex + 1) % texts.count
//          MrqueLbl.text = texts[currentIndex]

          DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
              self.animateLabelToTop()
          }
      }

      func animateLabelToTop() {
          UIView.animate(withDuration: 0.75, delay: 0, options: [.curveLinear], animations: {
              self.MrqueLbl.frame.origin.y = -self.MrqueLbl.frame.height+9.0
              self.MrqueLbl.alpha = 0.0  // Fade out effect

          }, completion: { finished in
              if finished {
                  self.resetLabelPosition()
              }
          })
      }
    
 
      func resetLabelPosition() {
          // Reset position and start the animation again
          self.MrqueLbl.alpha = 1.0  // Fade out effect
          currentIndex = (currentIndex + 1) % texts.count
          MrqueLbl.text = texts[currentIndex]

          self.MrqueLbl.frame.origin.y = SearchView.frame.height-16
          self.animateLabelToCenter()
      }
    
//     UICollectionViewDelegate method to update page control when scrolling manually
//       func scrollViewDidEndDecelerating(_ scrollView: UIScrollView) {
//           let pageWidth = scrollView.frame.width
//           currentPage = Int(scrollView.contentOffset.x / pageWidth)
//           PageControl.currentPage = currentPage
//       }
    
    // or the root view controller
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidDisappear(animated)
        let refreshControl = UIRefreshControl()
        
        searchTextData = ""
        orderByName = ""
        OrderByAmt = ""
        page = 1
        
        refreshControl.addTarget(self, action: #selector(doSomething), for: .valueChanged)
        TableView.refreshControl = refreshControl
        
    }
    
    @objc func doSomething(refreshControl: UIRefreshControl) {
        
        refreshControl.endRefreshing()
        AllOrdersReordersList()
        
    }
    
    private func setupSearchTextField() {
        DynamicTextFieldSearch.borderStyle = .none
        DynamicTextFieldSearch.layer.cornerRadius = 8
           updatePlaceholder(animated: false)
       }
       
       private func startPlaceholderAnimation() {
           placeholderTimer = Timer.scheduledTimer(timeInterval: 2.0, target: self, selector: #selector(updatePlaceholderAnimated), userInfo: nil, repeats: true)
       }
       
       @objc private func updatePlaceholderAnimated() {
           currentIndex = (currentIndex + 1) % placeholders.count
//           UIView.transition(with: DynamicTextFieldSearch, duration: 0.75, options: .transitionFlipFromBottom, animations: {
//               self.updatePlaceholder(animated: true)
//           }, completion: nil)
           UIView.animate(withDuration: 0.5, animations: {
               // Move the placeholder up
               self.updatePlaceholder(animated: true)
               self.DynamicTextFieldSearch.transform = CGAffineTransform(translationX: 0, y: -10)
               
           }, completion: { _ in
               // Animate the placeholder flip from bottom
               UIView.transition(with: self.DynamicTextFieldSearch, duration: 0.75, options: .transitionFlipFromBottom, animations: {
                   self.DynamicTextFieldSearch.transform = .identity
               }, completion: nil)
           })
       }
    
        private func updatePlaceholder(animated: Bool) {
           let placeholderText = placeholders[currentIndex]
           let attributes: [NSAttributedString.Key: Any] = [
               .font: placeholderFont,
               .foregroundColor: placeholderColor
           ]
           let attributedPlaceholder = NSAttributedString(string: placeholderText, attributes: attributes)
            DynamicTextFieldSearch.attributedPlaceholder = attributedPlaceholder
            
       }
       
       deinit {
           placeholderTimer?.invalidate()
       }
   
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        // Load data from UserDefaults
        if let decodedData = UserDefaults.standard.data(forKey: "itemarr"),
            let savedItemArray = try? NSKeyedUnarchiver.unarchiveTopLevelObjectWithData(decodedData) as? [[String: Any]] {
            // Use the savedItemArray
            singleton().itemarr = savedItemArray
        }
        if (singleton().itemarr.count) == 0{
            self.CartCountlbl.isHidden = true
        }else{
            self.CartCountlbl.isHidden = false
            self.CartCountlbl.text = "\(singleton().itemarr.count)"
        }
        let refreshControl = UIRefreshControl()
        
        refreshControl.addTarget(self, action: #selector(doSomething), for: .valueChanged)
        TableView.refreshControl = refreshControl
        
      //  startAnimatingTextField()
        animateLabelToCenter()

    }
    
    override func viewWillDisappear(_ animated: Bool) {
           super.viewWillDisappear(animated)
        //   stopAnimatingTextField()
        //timer?.invalidate()

       }
     
    @IBAction func SideMenuBttnAction(_ sender: UIButton) {
        
//        let sideMenu = self.storyboard!.instantiateViewController(withIdentifier: "SideMenuNavigationController") as! SideMenuNavigationController
//        sideMenu.statusBarEndAlpha = 0
//        present(sideMenu, animated: true, completion: nil)
        
    }
    
    @IBAction func OrderWiseBttnAction(_ sender: UIButton) {
        
//        let transactions = self.storyboard?.instantiateViewController(withIdentifier: "PendingOrderListViewController") as! PendingOrderListViewController
//        transactions.titleLbl = singleton().CardName
//        transactions.SelectedCardCode = singleton().cardCode
//        transactions.SelectedItemCode = ""
//        self.navigationController?.pushViewController(transactions, animated: true)
        
    }
    @IBAction func OrdderUnderAppBttnAction(_ sender: UIButton) {
        
//        let transactions = self.storyboard?.instantiateViewController(withIdentifier: "OrderUnderAppViewController") as! OrderUnderAppViewController
//        transactions.titleLbl = singleton().CardName
//        transactions.SelectedCardCode = singleton().cardCode
//        transactions.SelectedItemCode = ""
//        self.navigationController?.pushViewController(transactions, animated: true)
                
    }
    @IBAction func NotificationdBttnAction(_ sender: UIButton) {
        let notifications = self.storyboard?.instantiateViewController(withIdentifier: "NotificationsViewController") as! NotificationsViewController
        notifications.hidesBottomBarWhenPushed = true
        self.navigationController?.pushViewController(notifications, animated: true)
    }
    @IBAction func GoToCartAction(_ sender: UIButton) {
        
//        if singleton().itemarr.count == 0{
//            AlertController.alert(message: "Your Cart is Empty")
//        }else{
//            let cart = self.storyboard?.instantiateViewController(withIdentifier: "CartViewController") as! CartViewController
//            cart.hidesBottomBarWhenPushed = true
//            self.navigationController?.pushViewController(cart, animated: true)
//        }
    }
    @IBAction func SearchBttnAction(_ sender: UIButton) {
        
        let search = self.storyboard?.instantiateViewController(withIdentifier: "SearchPopUpViewController") as! SearchPopUpViewController
        search.modalPresentationStyle = .overFullScreen
        search.delegate = self
        self.present(search, animated: false)
    }
    
    func selectedItemCat(SelectedCat: String, SelectedSubCat: String, SelectedItem: String, SelectedType: String) {
        
        if SelectedType == "Category"{
//            let OrdersCategory = self.storyboard?.instantiateViewController(withIdentifier: "OrdersSubCategoryViewController") as! OrdersSubCategoryViewController
//            OrdersCategory.SelectedCategory = SelectedCat
//            self.navigationController?.pushViewController(OrdersCategory, animated: true)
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
    
    
    func selectedItemCat() {
      
         
      
    }
    
    @objc func autoSlide() {
        
        if SchemeData.count > 1{
            currentPage = (currentPage + 1) % SchemeData.count // Update current page
            
            // Scroll to next page
            let indexPath = IndexPath(item: currentPage, section: 0)
            
            BannerCollectionView.scrollToItem(at: indexPath, at: .centeredHorizontally, animated: true)
            
            // Update page control
            PageControl.currentPage = currentPage
        }
    }
    
   
    
    @IBAction func SegmentTabAction(_ sender: UISegmentedControl) {
                
        if segmentHeaderTab.selectedSegmentIndex == 0{
            DispatchTableView.isHidden = true
            SearchView.isHidden = false
            TableView.isHidden = true
            OrderTableView.isHidden = false
            OrderWiseUnderAppView.isHidden = true
            API_CategoryListNew()

        }else if segmentHeaderTab.selectedSegmentIndex == 1{
            DispatchTableView.isHidden = false
            TableView.isHidden = true
            SearchView.isHidden = true
            OrderTableView.isHidden = true
            OrderWiseUnderAppView.isHidden = true
            DispatchLists()
        }else{
            DispatchTableView.isHidden = true
            TableView.isHidden = false
            OrderTableView.isHidden = true
            SearchView.isHidden = true
            OrderWiseUnderAppView.isHidden = false
            SalesListAPI()

        }
    }
    @IBAction func profileBtn(_ sender: UIButton) {
        
//        let settings = self.storyboard?.instantiateViewController(withIdentifier: "ProfileVC") as! ProfileVC
//        settings.hidesBottomBarWhenPushed = true
//        self.navigationController?.pushViewController(settings, animated: true)
        
    }
    @IBAction func LedgerBttnAction(_ sender: UIButton) {
        
//        let InvoiceDetails = self.storyboard?.instantiateViewController(withIdentifier: "GeneralEntryLedgerVC") as! GeneralEntryLedgerVC
//        InvoiceDetails.CardCode = singleton().cardCode
//        InvoiceDetails.CardName = singleton().CardName
////        InvoiceDetails.fromDateFilter = ""
////        InvoiceDetails.toDateFilter = ""
//        
//        self.navigationController?.pushViewController(InvoiceDetails, animated: true)
        
    }
    
    @IBAction func ReorderBttnAction(_ sender: UIButton) {
        
        self.OrderTypeSelected = "reorder"    //      "Type": "reorder"       # reorder / usual
        if #available(iOS 13.0, *) {
            self.UsualOrderBttn.backgroundColor = UIColor.systemBackground
        } else {
            // Fallback on earlier versions
        }
        self.ReorderBttn.backgroundColor = UIColor(named: "ThemeColor")
        self.UsualOrderBttn.titleLabel?.textColor = UIColor.darkGray
        self.ReorderBttn.titleLabel?.textColor = UIColor.white

        AllOrdersReordersList()
        
    }
    
    @IBAction func UsualOrderBttnAction(_ sender: UIButton) {
        
        self.OrderTypeSelected = "usual"    //      "Type": "reorder"       # reorder / usual
        self.UsualOrderBttn.backgroundColor = UIColor(named: "ThemeColor")
        if #available(iOS 13.0, *) {
            self.ReorderBttn.backgroundColor = UIColor.systemBackground
        } else {
            // Fallback on earlier versions
        }
        self.ReorderBttn.titleLabel?.textColor = UIColor.darkGray
        self.UsualOrderBttn.titleLabel?.textColor = UIColor.white
  
        
            if let decodedData = UserDefaults.standard.data(forKey: "MySearchedDataAll"),
               let savedItemArray = try? NSKeyedUnarchiver.unarchiveTopLevelObjectWithData(decodedData) as? [[String: Any]] {
                // Use the savedItemArray
                singleton().SearchedData = savedItemArray
            }
        print("response dara \(singleton().SearchedData)")
        
        self.ItemsCollectionView.reloadData()
       //AllOrdersReordersList()
        
    }
    
    @IBAction func ViewAllDispatchAction(_ sender: UIButton) {
        
//        let transactions = self.storyboard?.instantiateViewController(withIdentifier: "AllDispatchesViewController") as! AllDispatchesViewController
//        
//        self.navigationController?.pushViewController(transactions, animated: true)
        
    }
    
    
    @objc func FilterQuantityBttnAction(sender: UIButton) {
        
        if self.IsQuantityFilterSelected == false{
            self.IsQuantityFilterSelected = true
            self.OrderByAmt = "desc"
        }else{
            self.IsQuantityFilterSelected = false
            self.OrderByAmt = "asc"
        }
        self.SalesListAPI()
        
    }
    @objc func FilterAmountBttnAction(sender: UIButton) {
        
        if self.IsAmountFilterSelected == false{
            self.IsAmountFilterSelected = true
            self.OrderByAmt = "desc"
        }else{
            self.IsAmountFilterSelected = false
            self.OrderByAmt = "asc"
        }
        self.SalesListAPI()
        
    }
    @objc func FilterBttnAction(sender: UIButton) {
        
//        if self.IsFilterSelected == false{
//            self.IsFilterSelected = true
//            self.OrderByAmt = "desc"
//        }else{
//            self.IsFilterSelected = false
//            self.OrderByAmt = "asc"
//        }
//        self.SalesListAPI()
//        dropDown.dataSource = [" A to Z "," Z to A "," Amount Desc ", " Amount Asc ", "Clear All Filter"]
//        dropDown.anchorView = sender
//        dropDown.topOffset = CGPoint(x: 0, y: sender.frame.size.height)
//        dropDown.show()
//        dropDown.backgroundColor = .white
//        dropDown.separatorColor = .lightGray
//        dropDown.cellHeight = 40
//        dropDown.selectionAction = { [weak self] (index: Int, item: String) in
//            guard let _ = self else { return }
//            //     self!.TypeNameLbl.text = item
//            //     self!.typeSelected = item
//
//
//              if item == "Clear All Filter"{
//
//
//                  self!.orderByName = ""
//                  self!.OrderByAmt = ""
//                  self!.page = 1
//
//                  self!.SalesListAPI()
//
//            }
//            else if item == " A to Z "{
//
//                self!.orderByName = "a-z"
//                self!.OrderByAmt = ""
//                self!.page = 1
//                self!.SalesListAPI()
//
//
//            }
//            else if item == " Z to A "{
//
//                self!.orderByName = "z-a"
//                self!.OrderByAmt = ""
//                self!.page = 1
//                self!.SalesListAPI()
//
//
//            }
//            else if item == " Amount Desc "{
//
//                self!.OrderByAmt = "desc"
//                self!.orderByName = ""
//                self!.page = 1
//                self!.SalesListAPI()
//
//            } else if item == " Amount Asc "{
//
//                self!.OrderByAmt = "asc"
//                self!.orderByName = ""
//                self!.page = 1
//                self!.SalesListAPI()
//
//            }
            
  //      }
        
        
    }
    
}
extension CustomerOrdersTabViewController : UITableViewDelegate,UITableViewDataSource{
    
    func tableView(_ tableView: UITableView, heightForFooterInSection section: Int) -> CGFloat {
        if tableView == DispatchTableView{
            return 0
        }else if tableView == TableView{
            return 0
        }
        else{
            return 50
        }
    }
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        if tableView == DispatchTableView{
            return 0
        }else{
            return 85
        }
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        
        if tableView == DispatchTableView{
            return 41
        }else{
            return 50
        }
    }
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        
        if tableView == DispatchTableView{
//            let cell = tableView.dequeueReusableCell(withIdentifier: "LastDispatchHeaderTableViewCell") as! LastDispatchHeaderTableViewCell
//
//            cell.DateLbl.text = "Date"
//            cell.AmountLbl.text = "Amount"
//            cell.InvoiceLbl.text = "Invoice"
//            cell.TitleLbl.text = "Last Dispatch"
//
//            return cell
            return nil
        }else{
            let cell = tableView.dequeueReusableCell(withIdentifier: "PendingSaleOrderHeaderTableCell") as! PendingSaleOrderHeaderTableCell
            
            cell.itemNameLbl.text = "Particular"
            cell.AmountLbl.text = "Amount"
            cell.QuantityLbl.text = "Quantity"
            cell.TitleLbl.text = "Pending Sale Order"
            cell.FilterBttn.isHidden = true
            cell.LeadingConstraints.constant = 220
           
            cell.FilterBttn.setImage(UIImage(named: "ep_sort"), for: .normal)
            cell.FilterBttn.addTarget(self, action: #selector(FilterBttnAction), for: .touchUpInside)

            cell.QuantityFilterBttn.setImage(UIImage(named: "sortNew"), for: .normal)
            cell.AmountFilterBttn.setImage(UIImage(named: "sortNew"), for: .normal)
            
            cell.QuantityFilterBttn.addTarget(self, action: #selector(FilterQuantityBttnAction), for: .touchUpInside)
            cell.AmountFilterBttn.addTarget(self, action: #selector(FilterAmountBttnAction), for: .touchUpInside)

            return cell
        }
    }
    func tableView(_ tableView: UITableView, viewForFooterInSection section: Int) -> UIView? {
        
        if tableView == DispatchTableView{
          return nil
        }else{
            let cell = tableView.dequeueReusableCell(withIdentifier: "FooterOrderTableViewCell") as! FooterOrderTableViewCell
            
         //   cell.AddNewOrderBttn.addTarget(self, action: #selector(AddNewOrderBttnAction), for: .touchUpInside)
            cell.OrderWiseBttn.addTarget(self, action: #selector(OrderWiseBttnAction1), for: .touchUpInside)
            cell.OrderUnderApprovalBttn.addTarget(self, action: #selector(OrderSummaryAction), for: .touchUpInside)
 
            cell.OrderUnderApprovalBttn.titleLabel?.lineBreakMode = .byWordWrapping
            cell.OrderUnderApprovalBttn.titleLabel?.numberOfLines = 1
            cell.OrderUnderApprovalBttn.setTitle("Order Under Approval", for: .normal)

            
            return cell
        }
    }
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        
        if tableView == TableView{
            
            if CreditNote.count == 0 {
                TableView.setEmptyView(image: "No_Data")
           }else{
               TableView.restore()
           }
            return CreditNote.count
            
        }else{
            return DispatchNowModel.count + 1
        }
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        if tableView == DispatchTableView{
            
//            let cell = tableView.dequeueReusableCell(withIdentifier: "LastDispatchListTableViewCell", for: indexPath) as! LastDispatchListTableViewCell
//
//             cell.DateLbl.text = DateFormater.formatDateIntoMonths(dateInString: DispatchNowModel[indexPath.row].DocDate)
//
//            let totalSales = DispatchNowModel[indexPath.row].NetTotal
//            let PendingValueDoble = Double(totalSales)
//            let PendingRounded = Int(PendingValueDoble!.rounded())
//            cell.PriceLbl.text = "₹ " + formatBigPriceCommaInteger(PendingRounded)
//            cell.InvoiceNoLbl.text = DispatchNowModel[indexPath.row].DocEntry
//            cell.PDfShareIcon.isHidden = false
//            cell.DateLbl.textAlignment = .center
//
//            return cell
            
            if indexPath.row == 0{
                
                let cell = tableView.dequeueReusableCell(withIdentifier: HorizontalScrollTableViewCell.identifier, for: indexPath) as! HorizontalScrollTableViewCell
                
                let dynamicData = ["Amount", "Invoice", "Transporter","Lr.No."]
                
           //     cell.configure(fixedColumn1Text: "Date", dynamicData: dynamicData)
                cell.collectionView.contentOffset.x = horizontalScrollOffset
             //   cell.delegate = self

                cell.fixedColumn1Label.font = .boldSystemFont(ofSize: 16) // Set bold font for the label

                cell.configure(fixedColumn1Text: "Date/PDF", dynamicData: dynamicData, dynamicFont: UIFont.boldSystemFont(ofSize: 16), IndexPath: 0)

                return cell
                
            }
            else{
                let cell = tableView.dequeueReusableCell(withIdentifier: HorizontalScrollTableViewCell.identifier, for: indexPath) as! HorizontalScrollTableViewCell
                
                let totalSales = DispatchNowModel[indexPath.row-1].NetTotal
                let PendingValueDoble = Double(totalSales)
                let PendingRounded = Int(PendingValueDoble!.rounded())
                
                let dynamicData = ["₹ " + formatBigPriceCommaInteger(PendingRounded), DispatchNowModel[indexPath.row-1].DocEntry, DispatchNowModel[indexPath.row-1].U_TransporterName,"-"]
                
               //cell.configure(fixedColumn1Text: DateFormater.formatDateIntoMonths(dateInString: DispatchNowModel[indexPath.row-1].DocDate) ?? "", dynamicData: dynamicData)
                
                cell.configure(fixedColumn1Text: DateFormater.formatDateIntoMonths(dateInString: DispatchNowModel[indexPath.row-1].DocDate) ?? "", dynamicData: dynamicData, dynamicFont: UIFont.systemFont(ofSize: 16), IndexPath: 1)

                cell.collectionView.contentOffset.x = horizontalScrollOffset
           //     cell.delegate = self
                cell.fixedColumn1Label.font = .systemFont(ofSize: 16) // Reset font to regular
 
                return cell
            }
          
            
        }else{
            
            let cell = tableView.dequeueReusableCell(withIdentifier: "PendingSaleOrderListTableCell", for: indexPath) as! PendingSaleOrderListTableCell
            
            cell.ItemCodeLbl.text = CreditNote[indexPath.row].ItemCode
            
            cell.ItemNameLbl.text = CreditNote[indexPath.row].ItemDescription

            let totalSales = CreditNote[indexPath.row].Linetotal
            let PendingValueDoble = Double(totalSales)
            let PendingRounded = Int(PendingValueDoble!.rounded())
            cell.AmountLbl.text = "₹ " + formatBigPriceCommaInteger(PendingRounded)
            cell.QuantityLbl.text = CreditNote[indexPath.row].quantity
            //cell.PDfShareIcon.isHidden = true
            cell.ItemNameLbl.textAlignment = .left
            return cell
        }
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        
        if tableView == TableView{
//            let transactions = self.storyboard?.instantiateViewController(withIdentifier: "PendingOrderListViewController") as! PendingOrderListViewController
//            transactions.titleLbl = singleton().CardName
//            transactions.SelectedCardCode = singleton().cardCode
//            transactions.SelectedItemCode = CreditNote[indexPath.row].ItemCode
//            self.navigationController?.pushViewController(transactions, animated: true)
        }else{
            
            if indexPath.row == 0{
                
            }else{
                var URlPdf = ""
                URlPdf = "http://ledure.bridgexd.com/assets/newhtml/CompanyInvoice.html?id=\(DispatchNowModel[indexPath.row-1].DocEntry)"
                guard let url = URL(string: URlPdf) else {
                    // Handle error if the URL is invalid
                    return
                }
                
                let safariViewController = SFSafariViewController(url: url)
                safariViewController.dismissButtonStyle = .close
                present(safariViewController, animated: true, completion: nil)
            }
        }
    }
    @objc func AddNewOrderBttnAction(){
        
//        let OrdersCategory = self.storyboard?.instantiateViewController(withIdentifier: "OrdersCategoryViewController") as! OrdersCategoryViewController
//        self.navigationController?.pushViewController(OrdersCategory, animated: true)
// 
    }
 
    @objc func OrderSummaryAction(){

//        let SetMPin = self.storyboard?.instantiateViewController(withIdentifier: "orderSummaryViewController") as! orderSummaryViewController
//        self.navigationController?.pushViewController(SetMPin, animated: true)

//        let transactions = self.storyboard?.instantiateViewController(withIdentifier: "OrderUnderAppViewController") as! OrderUnderAppViewController
//        transactions.titleLbl = singleton().CardName
//        transactions.SelectedCardCode = singleton().cardCode
//        transactions.SelectedItemCode = ""
//        self.navigationController?.pushViewController(transactions, animated: true)
        
    }
    
    @objc func OrderWiseBttnAction1(){
 
//        let transactions = self.storyboard?.instantiateViewController(withIdentifier: "PendingOrderListViewController") as! PendingOrderListViewController
//        transactions.titleLbl = singleton().CardName
//        transactions.SelectedCardCode = singleton().cardCode
//        transactions.SelectedItemCode = ""
//        self.navigationController?.pushViewController(transactions, animated: true)
        
    }
    
}
//MARK:- UITextFieldDelegate

extension CustomerOrdersTabViewController : UITextFieldDelegate {
    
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
        }
        
        return true
    }
    
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        textField.resignFirstResponder()
        return true
    }
    func tableView(_ tableView: UITableView, willDisplay cell: UITableViewCell, forRowAt indexPath: IndexPath) {
    
            if indexPath.row == DispatchNowModel.count - 1 {
                if totalDataCount == 20{
                    page = page + 1
                    DispatchLists()
            }
        }
    }
}


extension CustomerOrdersTabViewController: UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        
        if collectionView == CategoryCollectionView{
            return CategoryList.count
        }else if collectionView == ItemsCollectionView{
            if OrderTypeSelected == "reorder"{
                return ItemsData.count
            }else{
                return singleton().SearchedData.count
            }
        }
        else{
            return SchemeData.count
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        
        if collectionView == CategoryCollectionView{
            let cell = CategoryCollectionView.dequeueReusableCell(withReuseIdentifier: "MoreCollectionViewCell", for: indexPath) as! MoreCollectionViewCell
            
            cell.moreLabel.text = CategoryList[indexPath.row].U_UTL_ITMCT
        //    cell.moreImage.image = UIImage(named: "loghts3")//lights3
            cell.moreImageWidth.constant = (UIScreen.main.bounds.width)/5.4
            cell.moreImage.image = nil // Clear previous image
            cell.moreImage.contentMode = .scaleAspectFill//.scaleAspectFit//.scaleAspectFill
            cell.moreImage.layer.masksToBounds = true
            cell.moreImage.layer.cornerRadius = 10
          
            cell.moreImage.layoutIfNeeded()

            // Calculate the bounds for the mask layer
//            let maskBounds = CGRect(x: 0, y: 0, width: cell.moreImage.bounds.width, height: cell.moreImage.bounds.height)
//
//            // Create a mask layer with rounded corners
//            let maskLayer = CAShapeLayer()
//            maskLayer.path = UIBezierPath(roundedRect: maskBounds, cornerRadius: 10).cgPath
//            cell.moreImage.layer.mask = maskLayer
            
            let imageURLString = DEVELOPMENT_WEBSERVICES_BASEURL + CategoryList[indexPath.row].CategoryImage

            if CategoryList[indexPath.row].CategoryImage.isEmpty {
                        // Set the placeholder image if the image URL is empty
                        cell.moreImage.image = UIImage(named: "NoImgIcon")
                        cell.moreImage.contentMode = .scaleAspectFit//.scaleAspectFit//.scaleAspectFill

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
                                // Ensure this cell has not been reused for another item
                                if cell.imageURL == imageURL {
                                    DispatchQueue.main.async {
                                        cell.moreImage.image = image
                                        cell.moreImage.contentMode = .scaleAspectFill//.scaleAspectFit//.scaleAspectFill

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
        if collectionView == ItemsCollectionView{
            let cell = CategoryCollectionView.dequeueReusableCell(withReuseIdentifier: "MoreCollectionViewCell", for: indexPath) as! MoreCollectionViewCell
            if OrderTypeSelected == "reorder"{
                cell.moreLabel.text = ItemsData[indexPath.row].ItemDescription
                
                cell.moreImageWidth.constant = (UIScreen.main.bounds.width)/4.5
                cell.layer.cornerRadius = 5
                
                cell.moreImage.image = nil // Clear previous image
                cell.moreImage.contentMode = .scaleAspectFit//.scaleAspectFill
                cell.moreImage.clipsToBounds = true
                let imageURLString = DEVELOPMENT_WEBSERVICES_BASEURL + ItemsData[indexPath.row].Image
                
                if ItemsData[indexPath.row].Image.isEmpty {
                    // Set the placeholder image if the image URL is empty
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
                            // Ensure this cell has not been reused for another item
                            if cell.imageURL == imageURL {
                                DispatchQueue.main.async {
                                    cell.moreImage.image = image
                                }
                            }
                        } else {
                            DispatchQueue.main.async {
                                cell.moreImage.image = UIImage(named: "NoImgIcon")
                            }
                        }
                    }.resume()
                }
            }else{
                
                let data = singleton().SearchedData[indexPath.row]
                cell.moreLabel.text = data["Name"] as? String
 
                cell.moreImageWidth.constant = (UIScreen.main.bounds.width)/4.5
                cell.layer.cornerRadius = 5
                
                cell.moreImage.image = nil // Clear previous image
                cell.moreImage.contentMode = .scaleAspectFit//.scaleAspectFill
                cell.moreImage.clipsToBounds = true
                let imageURLString = DEVELOPMENT_WEBSERVICES_BASEURL + "\(data["Image"]!)"
                print("image is == \(imageURLString)")
                if let imageURL = URL(string: imageURLString) {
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
                            // Ensure this cell has not been reused for another item
                            if cell.imageURL == imageURL {
                                DispatchQueue.main.async {
                                    cell.moreImage.image = image
                                    cell.moreImage.contentMode = .scaleToFill
                                    cell.moreImage.layer.cornerRadius = 5
                                }
                            }
                        } else {
                            DispatchQueue.main.async {
                                cell.moreImage.image = UIImage(named: "NoImgIcon")
                            }
                        }
                    }.resume()
                }
            }
            return cell
        }
        
        
        else{
            
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "BannerCollectionCell1", for: indexPath) as! BannerCollectionCell1
            
           // cell.thumbnailImageVIew.image = UIImage(named : BannerImageArray[indexPath.item])
            cell.viewWidthConstraints.constant = (UIScreen.main.bounds.width - 5) / 1.70
            cell.thumbnailImageVIew.layer.cornerRadius = 20
            cell.thumbnailImageVIew.layer.borderWidth = 1
            cell.thumbnailImageVIew.layer.borderColor = UIColor(named: "ThemeLightColor")?.cgColor//UIColor.systemTeal.cgColor
            cell.DiscountLbl.text = SchemeData[indexPath.row].discount_percent + "% Off"
        
        
        let ImageURL = SchemeData[indexPath.row].attachment
        let imageURLString = DEVELOPMENT_WEBSERVICES_BASEURL + ImageURL
        
        if let imageURL = URL(string: imageURLString) {
            // Fetch the image data from the URL
            URLSession.shared.dataTask(with: imageURL) { [weak self] data, response, error in
                if let error = error {
                    print("Error loading image: \(error.localizedDescription)")
                } else if let data = data, let image = UIImage(data: data) {
                    // Update the UI on the main queue
                    DispatchQueue.main.async {
                        cell.thumbnailImageVIew.image = image
                     }
                }
            }.resume()
        }
            return cell
       
    }
    }
    func collectionView(_ collectionView: UICollectionView, willDisplay cell: UICollectionViewCell, forItemAt indexPath: IndexPath) {
        
        
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let collectionwidth = collectionView.bounds.width
        if collectionView == CategoryCollectionView{
            return CGSize(width: collectionwidth/3.5, height: 150)
        }else{
            return CGSize(width: collectionwidth/3.5, height: 120)
        }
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
        
        if collectionView == CategoryCollectionView{
//            let OrdersCategory = self.storyboard?.instantiateViewController(withIdentifier: "OrdersSubCategoryViewController") as! OrdersSubCategoryViewController
//            OrdersCategory.SelectedCategory = CategoryList[indexPath.row].U_UTL_ITMCT
//            self.navigationController?.pushViewController(OrdersCategory, animated: true)
        }else if collectionView == BannerCollectionView{
            
//            let Offers = self.storyboard?.instantiateViewController(withIdentifier: "OffersItemsViewController") as! OffersItemsViewController
//            Offers.SelectedID = SchemeData[indexPath.row].id
//            Offers.DiscountPercent = SchemeData[indexPath.row].discount_percent
//            self.navigationController?.pushViewController(Offers, animated: true)
//            
        }
        else{
          
            if OrderTypeSelected == "reorder"{
                
//                let OrdersCategory = self.storyboard?.instantiateViewController(withIdentifier: "ItemOneViewController") as! ItemOneViewController
//                OrdersCategory.SelectedItemCode = ItemsData[indexPath.row].id
//                
//                self.navigationController?.pushViewController(OrdersCategory, animated: true)
            }else{
                
                let data = singleton().SearchedData[indexPath.row]
               let Tyoe = data["Type"] as? String
                
                if Tyoe == "Category"{
//                    let OrdersCategory = self.storyboard?.instantiateViewController(withIdentifier: "OrdersSubCategoryViewController") as! OrdersSubCategoryViewController
//                    OrdersCategory.SelectedCategory =  (data["Name"] as? String)!
//                    self.navigationController?.pushViewController(OrdersCategory, animated: true)
                }else if Tyoe == "SubCategory"{
//                    let OrdersCategory = self.storyboard?.instantiateViewController(withIdentifier: "OrdersItemsViewController") as! OrdersItemsViewController
//                    OrdersCategory.groupCode = (data["Name"] as? String)!
//                    self.navigationController?.pushViewController(OrdersCategory, animated: true)
                }else{
                    
//                    let OrdersCategory = self.storyboard?.instantiateViewController(withIdentifier: "ItemOneViewController") as! ItemOneViewController
//                    OrdersCategory.SelectedItemCode = (data["Name"] as? String)!
//                    self.navigationController?.pushViewController(OrdersCategory, animated: true)
                    
                }
            }
        }
    }
    
}

extension CustomerOrdersTabViewController{
    
    func SalesListAPI(){
        
        let requestDic = ["CardCode":singleton().cardCode,
                          "PageNo": "1",
                          "MaxSize": "All",
                          "OrderByName": orderByName,
                          "OrderByAmt": OrderByAmt,//desc
                          "OrderByQty": OrderByAmt//asc
        ]  as [String : Any]
        
        self.showLoader()
        Debug.log("Req is  ==\(requestDic)")
        
        ServiceHelper.request(requestDic, method: .post, apiName: ENDPOINT.deliverynote_dms_pendingorder_items, hudType: .simple) {(result, error, code) in
            
            self.hideLoader()
            
            if result == nil{  AlertController.alert(title: "", message: "Something went wrong.");return}
            
            let responseDict = result as! [String:Any]
            let responseCode = responseDict.validatedValue("status", expected: 0 as AnyObject) as! Int
            let responseMessagefromServer = responseDict.validatedValue("message", expected: "" as AnyObject) as! String
            if responseCode == 200
            {
                
                let resultsTempDict = responseDict.validatedValue("data", expected: [[:]] as AnyObject) as! [[String : Any]]
                
                self.CreditNote.removeAll()
                self.CreditNote = CreditNoteModel.CreditList(responseArray: resultsTempDict)
                self.TableView.reloadData()
                
                 Debug.log("Response  dat os items ==\(responseDict)")
            }else if responseCode == 401 {
                    
                    MessageView.showMessage(message: "Session Expired, Please Login Again", time: 4.0, verticalAlignment: .bottom)

                    let imageDataDict:[String: Bool] = ["isForGotPIN": false]
                    let appDell =  UIApplication.shared.delegate as! AppDelegate
                    appDell.isPINVerified = false
                    self.dismiss(animated: false)
                    
                }
            else
            {
                AlertController.alert(message: responseMessagefromServer)
            }
        }
    }
    
    
    func APIToGetUserProfile() {
        
        var params = [String: Any]()
        
        params["id"] = singleton().distributorId
        params["card_code"] =  singleton().cardCode
        
        Debug.log("Request Parametres == \(params)")
        
        ServiceHelper.request(params, method: .post, apiName: API_USER_PROFILE, hudType: .simple) { [self] (result, error, code) in
            
            let responseDict = result as! [String:Any]
            
            let responseCode = responseDict.validatedValue("status", expected: 0 as AnyObject) as! Int
            let responseMessagefromServer = responseDict.validatedValue("message", expected: "" as AnyObject) as! String
            let resultsTempDict = responseDict.validatedValue("data", expected: [[:]] as AnyObject) as! [[String : Any]]
            
            Debug.log("Response BP One  ==\(responseDict)")
            
            if responseCode == 200 {
                
                let ProfilePic = resultsTempDict[0].validatedValue("profileImage", expected: "" as AnyObject) as? String
                let imageURLString = DEVELOPMENT_WEBSERVICES_BASEURL + ProfilePic!
                
                self.UserNameLbl.text = resultsTempDict[0].validatedValue("card_name", expected: "" as AnyObject) as? String

                if let imageURL = URL(string: imageURLString) {
                    // Fetch the image data from the URL
                    URLSession.shared.dataTask(with: imageURL) { [weak self] data, response, error in
                        if let error = error {
                            print("Error loading image: \(error.localizedDescription)")
                        } else if let data = data, let image = UIImage(data: data) {
                            // Update the UI on the main queue
                            DispatchQueue.main.async {
                                self?.ProfileIcon.image = image
                                
                                self?.ProfileIcon.contentMode = .scaleAspectFill
                                self?.ProfileIcon.clipsToBounds = true
                            }
                        }
                    }.resume()
                }
            }
            else if responseCode == 401 {
                
                MessageView.showMessage(message: "Session Expired, Please Login Again", time: 4.0, verticalAlignment: .bottom)

                let imageDataDict:[String: Bool] = ["isForGotPIN": false]
                let appDell =  UIApplication.shared.delegate as! AppDelegate
                appDell.isPINVerified = false
                self.dismiss(animated: false)
                
            }
            else
            {
                AlertController.alert(title: "", message: responseMessagefromServer)
            }
        }
    }
    
    
    func DispatchLists(){
        
 
        let requestDic = ["CardCode":singleton().cardCode,
                          "PageNo": page,
                          "MaxSize": limit,
                          "FromDate": "2024-04-01",
                          "ToDate": "2025-03-31"
        ]  as [String : Any]
        
        self.showLoader()
        Debug.log("Req is  ==\(requestDic)")
        
        ServiceHelper.request(requestDic, method: .post, apiName: API_DISPATCH_LIST, hudType: .simple) {(result, error, code) in
            
            self.hideLoader()
            if result == nil{  AlertController.alert(title: "", message: "Something went wrong.");return}
            
            let responseDict = result as! [String:Any]
            let responseCode = responseDict.validatedValue("status", expected: 0 as AnyObject) as! Int
            let responseMessagefromServer = responseDict.validatedValue("message", expected: "" as AnyObject) as! String
            
            Debug.log("Response of dispacthc ==\(responseDict)")
            
            if responseCode == 200
            {
            
                if self.page == 1 {
                   self.DispatchNowModel.removeAll()
                }
                let resultsTempDict = responseDict.validatedValue("data", expected: [[:]] as AnyObject) as! [[String : Any]]
                self.DispatchNowModel.append(contentsOf: CreditNoteModel.CreditList(responseArray: resultsTempDict))
                let dataCountArray = CreditNoteModel.CreditList(responseArray: resultsTempDict).count
                self.totalDataCount = dataCountArray
                self.DispatchTableView.reloadData()
                Debug.log("Response  ==\(responseDict)")
            }else if responseCode == 401 {
                
                MessageView.showMessage(message: "Session Expired, Please Login Again", time: 4.0, verticalAlignment: .bottom)

                let imageDataDict:[String: Bool] = ["isForGotPIN": false]
                let appDell =  UIApplication.shared.delegate as! AppDelegate
                appDell.isPINVerified = false
                self.dismiss(animated: false)
                
            }
           
            else
            {
                AlertController.alert(message: responseMessagefromServer)
            }
        }
    }
    
    
    func API_CategoryListNew(){
        
        var requestDic = [String:Any]()
 
        self.showLoader()
        Debug.log("Req is  ==\(requestDic)")
        
       // requestDic["CardCode"] = singleton().cardCode
        
        ServiceHelper.request(requestDic, method: .get, apiName: API_CART_CATEGORY_LIST, hudType: .simple) {(result, error, code) in
            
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
                self.CategoryCollectionView.reloadData()

            }
            else
            {
                AlertController.alert(message: responseMessagefromServer)
            }
        }
    }
    
    
    func AllSchemesList(){
        
        let requestDic = [String:Any]()
 
 
        self.showLoader()
        Debug.log("request  ==\(requestDic)")

        ServiceHelper.request(requestDic, method: .get, apiName: API_all_scheme_all_filter, hudType: .simple) {(result, error, code) in
            
        //    print(API_ITESM_LIST_ALL)
            self.hideLoader()
            
            if result == nil{  AlertController.alert(title: "", message: "Something went wrong.");return}
            
            let responseDict = result as! [String:Any]
            let responseCode = responseDict.validatedValue("status", expected: 0 as AnyObject) as! Int
            let responseMessagefromServer = responseDict.validatedValue("message", expected: "" as AnyObject) as! String
            if responseCode == 200
            {
                if self.page == 1 {
                   self.SchemeData.removeAll()
                }
 
                let resultsTempDict = responseDict.validatedValue("data", expected: [[:]] as AnyObject) as! [[String : Any]]
 
                 self.SchemeData.append(contentsOf: SchemeModelClass.ItemsList(responseArray: resultsTempDict))
                
                let dataCountArray = SchemeModelClass.ItemsList(responseArray: resultsTempDict).count
                self.totalDataCount = dataCountArray
                
                self.PageControl.numberOfPages = self.SchemeData.count
                self.TableView.reloadData()
                self.BannerCollectionView.reloadData()
                Debug.log("Response  ==\(responseDict)")
            }
            else
            {
                AlertController.alert(message: responseMessagefromServer)
            }
        }
    }
    
    
    func AllOrdersReordersList(){
 
        // Retrieve the array from UserDefaults
        if let retrievedArray = UserDefaults.standard.stringArray(forKey: "MySearchedItems") {
            print(retrievedArray)
            singleton().SearchedItemCode = retrievedArray
        } else {
            print("No array found in UserDefaults for key 'myStringArray'")
        }
        
        var requestDic : [String : Any]
        
        if OrderTypeSelected == "reorder"{
            
             requestDic =  ["CardCode":singleton().cardCode,
                            "Type": OrderTypeSelected,
                            "FromDate": "2024-04-01",
                            "ToDate": "2025-03-31",
                            "SearchItemCode": []
                          ]  as [String : Any]
            
        }else{
            
             requestDic = ["CardCode":singleton().cardCode,
                             "Type": OrderTypeSelected,
                             "FromDate": "2024-04-01",
                             "ToDate": "2025-03-31",
                             "SearchItemCode": singleton().SearchedItemCode
                           ]as [String : Any]
        }
        
        self.showLoader()
        Debug.log("Items request  ==\(requestDic)")

        ServiceHelper.request(requestDic, method: .post, apiName: API_ORDER_REORDER_LAST, hudType: .simple) {(result, error, code) in
            
            self.hideLoader()
            
            if result == nil{  AlertController.alert(title: "", message: "Something went wrong.");return}
            
            let responseDict = result as! [String:Any]
            let responseCode = responseDict.validatedValue("status", expected: 0 as AnyObject) as! Int
            let responseMessagefromServer = responseDict.validatedValue("message", expected: "" as AnyObject) as! String
            if responseCode == 200
            {
                
                let resultsTempDict = responseDict.validatedValue("data", expected: [[:]] as AnyObject) as! [[String : Any]]
                self.ItemsData.removeAll()
                self.ItemsData = ItemModelClass.ItemsList(responseArray: resultsTempDict)
                self.ItemsCollectionView.reloadData()
                
            }
            else
            {
                AlertController.alert(message: responseMessagefromServer)
            }
        }
    }
}

//extension CustomerOrdersTabViewController: HorizontalScrollTableViewCellDelegate {
//    func horizontalScrollDidScroll(to offset: CGFloat) {
//        horizontalScrollOffset = offset
//        for case let cell as HorizontalScrollTableViewCell in DispatchTableView.visibleCells {
//            cell.collectionView.contentOffset.x = offset
//        }
//    }
//}
