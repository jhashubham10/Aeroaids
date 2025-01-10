//
//  BusinessListDetailViewController.swift
//  ledure
//
//  Created by Abhay on 25/11/24.
//

import UIKit
import DropDown
class BannerCollectionCell1: UICollectionViewCell{
    
    @IBOutlet weak var viewWidthConstraints: NSLayoutConstraint!
    @IBOutlet weak var thumbnailImageVIew : UIImageView!
    
    @IBOutlet weak var DiscountLbl: UILabel!
}
class BusinessListDetailViewController: UIViewController {

    private var horizontalScrollOffset: CGFloat = 0.0
    var isFromOrderModule = false
    var nonSelectedImage = ["ic_notes","ic_nonCart","ic_overView","ic_secondary"]
    var selectedimage = ["ic_selectedNotes","Ic_card","ic_selectedoverview","Ic_card"]
    var collectionCategory = ["Notes","Order","Overview","Secondary"]
    var selectedIndex = 0
    var collectionList = ["OVERVIEW", "CATEGORY", "ITEM" ,"LEDGER"]
    var SelectedIndex = 0
    private let dropDown = DropDown()
    var notesImages:[UIImage] = []
    var companyProfileList = [CompanyProfileModel]()
    var notesList = [NotesModel]()
    var secondaryList = [SecondaryModel]()
    var cardCode = ""
    var beatPlanVisitStatus  = [BeatPlanOneModel()]
    var beatPlanId = 0
    var visit_status = ""
    var NotesDropDownValue = "No order Feedback"
    var isclickedNotesAttachement = false
    var isFromSalesOrPurchase = "Sales"
    var ItemsListArray = [ItemModelClass]()
   
    var headerTextLbl = ["Sales","Receipt","Receivable","Credit Note","Pending Sale Order","Purchase","Advance payment","Payable","Outgoing Payments","Credit Return"]
    var headerImageIcon = ["graphIconSelected","ItemIcon","CreditNote","","","graphIconSelected","ItemIcon","CreditNote"]
    var SelectedCardCode = ""
    var PartyDetails = [LedgerOrdersList]()
    var SoldsItemsArray = [CreditNoteModel]()
    var ReceivableItemsData = ["JE/Credit",">60 Days",">30 Days",">0 Days","No Due"]
    var isExpandHeader = false
    var ThirtyDaysFilterData = [SalesLedgerParty]()
    var SixtyDaysFilterData = [SalesLedgerParty]()
    var ZeroDaysFilterData = [SalesLedgerParty]()
    var NoDuesFilterData = [SalesLedgerParty]()
    
    var LinkedBusinessPartner = ""
    
    var ThirtyDaysFilterText = ""
    var SixtyyDaysFilterText = ""
    var ZeroDaysFilterText = ""
    var NoDuesDaysFilterText = ""
    
    var ThirtyDaysPayFilterData = [SalesLedgerParty]()
    var SixtyDaysPayFilterData = [SalesLedgerParty]()
    var ZeroDaysPayFilterData = [SalesLedgerParty]()
    var NoDuesPayFilterData = [SalesLedgerParty]()
    
    var ThirtyDaysPayFilterText = ""
    var SixtyyDaysPayFilterText = ""
    var ZeroDaysPayFilterText = ""
    var NoDuesDaysPayFilterText = ""
    
    var TotalCreditNote = ""
    var TotalPurchases = ""
    var AdvancePayment = ""
    var PurchaseCreditNote = ""
    var TotalPurchasesReceipt = ""
    var TotalPayable = 0.0
    var TotalJECreditNotepay = 0.0
    
    var titleLbl = ""
    var page = 1
    var limit = 20
    var SectionCount = 0
    var totalDataCount : Int = 0
    var fromDateFilter = "2024-04-01"
    var toDateFilter = "2025-03-31"

    
    var TotalSalesValue = ""
    var TotalReceivableValue = 0.0
    var TotalJECreditNote = 0.0
    var TotalReceiptValue = ""
    
    var SalesExpanded = false
    var ReceiptExpanded = false
    var ReceivableExpanded = false
    var PurchaseExpanded = false
    var PaybleExpanded = false
    var searchTextData = ""
    
    
    var CreditNote = [CreditNoteModel]()
    
    var BannerImageArray = ["Banner","Lights","Banner"]
    var SchemeData = [SchemeModelClass]()
    var ItemsData = [ItemModelClass]()
    var OrderTypeSelected = "reorder"    //      "Type": "reorder"       # reorder / usual
    var CategoryList = [ItemModelClass]()
    var orderByName = "a-z"
    var OrderByAmt = "asc"
    private let placeholders = ["Leds", "Flood Lights", "Ceiling Light", "Accessories", "Track Light"]
    private let texts = ["Leds", "Flood Lights", "Ceiling Light", "Accessories", "Track Light"]
    private var currentIndex = 0
    private var placeholderTimer: Timer?
    
    private let placeholderFont = UIFont.systemFont(ofSize: 14)
    private let placeholderColor = UIColor.black
    
    
    
    var businessPartnerListArray = [businessPartnerModelClass]()
    var timer: Timer?
    var currentPage = 0
//    var page = 1
//    var limit = 20
//    var totalDataCount : Int = 0
    var searchActive : Bool = false
  //  var searchTextData = ""
    var SelectedZone = ""
    private var searchTimer: Timer?
    var DispatchNowModel = [CreditNoteModel]()
    
    //MARK: --outlets-----
    @IBOutlet weak var markVisitVw: UIView!
    @IBOutlet weak var markVisitLbl: UILabel!
    @IBOutlet weak var collectionview: UICollectionView!
    @IBOutlet weak var titleNav: UILabel!
    @IBOutlet weak var maintitleLbl: UILabel!
    @IBOutlet weak var subtitleLbl: UILabel!
    @IBOutlet weak var profileImg: UIImageView!
    //MARK: --Notes Outlets
    @IBOutlet weak var notesView: UIView!
    @IBOutlet weak var dateBtn: UIButton!
    @IBOutlet weak var addNotesVw: UIView!
    @IBOutlet weak var notesHeight: NSLayoutConstraint!
    @IBOutlet weak var reasonTextView: UITextView!
    @IBOutlet weak var fromOrderNotes: UIButton!
    @IBOutlet weak var Notescollectionview: UICollectionView!
    @IBOutlet weak var notesCollectionviewHeight : NSLayoutConstraint!
    @IBOutlet weak var searchVw: UIView!
    @IBOutlet weak var notesTableView: UITableView!
    @IBOutlet weak var leaveRequestcancelBtn: UIButton!
    @IBOutlet weak var leaveRequestsaveBtn: UIButton!
    @IBOutlet weak var plusButton: UIButton!
    @IBOutlet weak var segmentHeaderTab: UISegmentedControl!
    @IBOutlet weak var UsualOrderBttn: UIButton!
    @IBOutlet weak var ReorderBttn: UIButton!
    //MARK: --OrderView Outlets
    @IBOutlet weak var orderView: UIView!
    @IBOutlet weak var TableView: UITableView!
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
    @IBOutlet weak var UserNameLbl: UILabel!
    //MARK: --OverView Outlets
    @IBOutlet weak var SearchTextField: UITextField!
    @IBOutlet weak var overviewVw: UIView!
    @IBOutlet weak var overTableView: UITableView!
    @IBOutlet weak var SoldTableView: UITableView!
    @IBOutlet weak var overCollectionView: UICollectionView!
    @IBOutlet weak var ReceiptDateLbl: UILabel!
    @IBOutlet weak var NoOfSaleInvoices: UILabel!
    @IBOutlet weak var lablelPartyDetails: UILabel!
    @IBOutlet weak var AvgSaleAmountLbl: UILabel!
    @IBOutlet weak var avgPaymentDays: UILabel!
    @IBOutlet weak var lastSaleDateLbl: UILabel!
    @IBOutlet weak var headerViewHeightConstraint: NSLayoutConstraint!
    @IBOutlet weak var ledgerTableView: UITableView!
    @IBOutlet weak var ClosingBalanceLbl: UILabel!
    @IBOutlet weak var OpeningBalanceLbl: UILabel!
    @IBOutlet weak var ledgerView: UIView!
    //MARK: --secondaryView
     @IBOutlet weak var secondaryView: UIView!
    @IBOutlet weak var secondarytableView: UITableView!
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        collectionview.register(UINib(nibName: "BusinessCategoryCollectionViewCell", bundle: nil), forCellWithReuseIdentifier: "BusinessCategoryCollectionViewCell")
        Notescollectionview.register(UINib(nibName: "NotesImagesCollectionViewCell", bundle: nil), forCellWithReuseIdentifier: "NotesImagesCollectionViewCell")
        
      //  notesTableView.register(UINib(nibName: "NotesNewListTableViewCell", bundle: nil), forCellReuseIdentifier: "NotesNewListTableViewCell")
        secondarytableView.register(UINib(nibName: "SecondaryListTableViewCell", bundle: nil), forCellReuseIdentifier: "SecondaryListTableViewCell")
        overCollectionView.register(UINib(nibName: "LeaveListCollectionViewCell", bundle: nil), forCellWithReuseIdentifier: "LeaveListCollectionViewCell")
        DispatchTableView.isHidden = true
        DispatchView.isHidden = true
        TableView.isHidden = true
      //  CartCountlbl.clipsToBounds = true
        TableView.register(UINib(nibName: "DispatchTableViewCell", bundle: nil), forCellReuseIdentifier: "DispatchTableViewCell")

       
        TableView.register(UINib(nibName: "DispatchHeaderTableViewCell", bundle: nil), forCellReuseIdentifier: "DispatchHeaderTableViewCell")
        TableView.register(UINib(nibName: "FooterOrderTableViewCell", bundle: nil), forCellReuseIdentifier: "FooterOrderTableViewCell")
        overTableView.register(UINib(nibName: "headerTableViewCell", bundle: nil), forCellReuseIdentifier: "headerTableViewCell")
        overTableView.register(UINib(nibName: "StockItemTableViewCell", bundle: nil), forCellReuseIdentifier: "StockItemTableViewCell")
        overTableView.register(UINib(nibName: "HeaderExpandTableViewCell", bundle: nil), forCellReuseIdentifier: "HeaderExpandTableViewCell")
        overTableView.separatorStyle = .singleLine
        overTableView.contentInsetAdjustmentBehavior = .never
        
        ledgerTableView.delegate = self
        ledgerTableView.dataSource = self
        ledgerTableView.register(UINib(nibName: "PartySoldsTableViewCell", bundle: nil), forCellReuseIdentifier: "PartySoldsTableViewCell")
        SalesListAPI()
        ledgerTableView.separatorStyle = .singleLine
        if #available(iOS 15.0, *) {
            overTableView.sectionHeaderTopPadding = 5
        } else {
            // Fallback on earlier versions
        }
        isExpandHeader = false
     //   headerViewHeightConstraint.constant = 45
        PartySoldItemsList()
        PartyDetailsAPI()
     //   BPWiseAllItemsLists()
        
        
        TableView.register(UINib(nibName: "PendingSaleOrderHeaderTableCell", bundle: nil), forCellReuseIdentifier: "PendingSaleOrderHeaderTableCell")
        TableView.register(UINib(nibName: "PendingSaleOrderListTableCell", bundle: nil), forCellReuseIdentifier: "PendingSaleOrderListTableCell")
        
        DispatchTableView.register(HorizontalScrollTableViewCell.self, forCellReuseIdentifier: HorizontalScrollTableViewCell.identifier)
        DispatchTableView.translatesAutoresizingMaskIntoConstraints = false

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
        TableView.separatorStyle = .singleLine
        DispatchTableView.dataSource = self
        DispatchTableView.delegate = self
        DispatchTableView.isScrollEnabled = true
        //    setupPieChart()
        DownloadView.layer.cornerRadius = 5
     
        if #available(iOS 13.0, *) {
        //    self.UsualOrderBttn.backgroundColor = UIColor.systemBackground
        } else {
            // Fallback on earlier versions
        }
        self.ReorderBttn.backgroundColor = UIColor(named: "ThemeColor")

        self.ReorderBttn.setTitle("Recent Orders", for: .normal)
        self.UsualOrderBttn.setTitle("Recent Search", for: .normal)

//        APIToGetUserProfile()
        API_CategoryListNew()
        AllSchemesList()
  //      AllOrdersReordersList()
        timer = Timer.scheduledTimer(timeInterval: 5, target: self, selector: #selector(autoSlide), userInfo: nil, repeats: true)
        
        MrqueLbl.text = placeholders[currentIndex]
        MrqueLbl.frame = CGRect(x: 0, y: SearchView.frame.height, width: SearchView.frame.width, height: MrqueLbl.frame.height) // Initially positioned below SearchView
     
     //   NotificationCenter.default.addObserver(self, selector: #selector(self.dismissSidemenu(notification:)), name: Notification.Name("DissmissSideMenu"), object: nil)
        
        
        
        
        
        
        DispatchQueue.main.asyncAfter(deadline: .now()) {
            self.notesHeight.constant = 0
            self.notesView.layoutIfNeeded()
        }
        
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        collectionview.setCorner(borderWidth: 0, borderColor: .none, cornerRadius: collectionview.frame.height/6)
        searchVw.setCorner(borderWidth: 1, borderColor: AppColor.greenThemeColor?.cgColor, cornerRadius: searchVw.frame.height/6)
        self.notesListingApi(beatPlanId: String(beatPlanId), date: "")
        
        setUI()
        setData()
        apicall(cardCode: cardCode)
        secondaryListApi()
        OverviewUI()
        NotificationCenter.default.addObserver(self, selector: #selector(reloadSecondaryList(_ :)), name: .SecondaryCustomerListReload, object: nil)
        markVisitVw.setCorner(borderWidth: 1, borderColor: AppColor.app_LightGray?.cgColor, cornerRadius: markVisitVw.frame.height/4)
        addNotes()
        SearchView.setCorner(borderWidth: 1, borderColor: AppColor.greenThemeColor?.cgColor, cornerRadius: SearchView.frame.height/6)
        animateLabelToCenter()
         if isFromOrderModule == true {
            markVisitVw.isHidden = true
         } else {
             beatPlanOneApi()
             markVisitVw.isHidden = false
             DispatchQueue.main.async {
                 self.markVisitData()
             }
             
         }
        
        
        
        CategoryCollectionView.dataSource = self
        CategoryCollectionView.delegate = self
        let nibCell=UINib(nibName: "MoreCollectionViewCell", bundle: nil)
        CategoryCollectionView.register(nibCell, forCellWithReuseIdentifier: "MoreCollectionViewCell")
    }
    func addNotes() {
        
        fromOrderNotes.setCorner(borderWidth: 1, borderColor: UIColor.gray.cgColor, cornerRadius: fromOrderNotes.frame.height/10)
        addNotesVw.setCorner(borderWidth: 1, borderColor: UIColor.gray.cgColor, cornerRadius: addNotesVw.frame.height/10)
        reasonTextView.setCorner(borderWidth: 1, borderColor: UIColor.gray.cgColor, cornerRadius: reasonTextView.frame.height/10)
        leaveRequestsaveBtn.setCorner(borderWidth: 0, borderColor: nil, cornerRadius: leaveRequestsaveBtn.frame.height/4)
        leaveRequestcancelBtn.setCorner(borderWidth: 1, borderColor: UIColor.gray.cgColor, cornerRadius: leaveRequestcancelBtn.frame.height/10)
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
    
    func markVisitData() {
        if !beatPlanVisitStatus.isEmpty {
            if beatPlanVisitStatus[0].Visit_Status == "" {
                markVisitLbl.text = "Mark Visit"
                visit_status = "Arrived"
            } else if beatPlanVisitStatus[0].Visit_Status == "Arrived" {
                markVisitLbl.text = "Mark Completed"
                visit_status = "Completed"
            } else if beatPlanVisitStatus[0].Visit_Status == "Completed" {
                markVisitLbl.text = "Completed"
                visit_status = "Completed"
            } else {
                markVisitLbl.text = "Mark Visit"
            }
        }
        
    }
    //MARK: --for refresh APi--
    @objc func reloadSecondaryList(_ notification: Notification){
        self.secondaryListApi()
    }
    @objc func btnHeaderClick(sender:UIButton!){
        
        //      let obj = headerTextLbl[sender.tag - 100]
        //      obj.ofcIsExpand = !obj.ofcIsExpand
        
        if sender.tag == 0{
             self.SalesExpanded = SalesExpanded ? false : true
        }else if sender.tag == 1{
            self.ReceiptExpanded = ReceiptExpanded ? false : true
        }else if sender.tag == 2{
            self.ReceivableExpanded = ReceivableExpanded ? false : true
        }else if sender.tag == 5{
            self.PurchaseExpanded = PurchaseExpanded ? false : true
        } else if sender.tag == 6{
            self.PaybleExpanded = PaybleExpanded ? false : true
        }
        self.overTableView.reloadData()
        
    }
    func setUI() {
        if selectedIndex == 0 {
            plusButton.isHidden = false
            
            notesView.isHidden = false
            orderView.isHidden = true
            secondaryView.isHidden = true
            overviewVw.isHidden = true
        } else if selectedIndex == 1 {
            plusButton.isHidden = true
            
            notesView.isHidden = true
            orderView.isHidden = false
            secondaryView.isHidden = true
            overviewVw.isHidden = true
        } else if selectedIndex == 2 {
            plusButton.isHidden = true
            
            notesView.isHidden = true
            orderView.isHidden = true
            secondaryView.isHidden = true
            overviewVw.isHidden = false
        } else {
            plusButton.isHidden = false
            
            notesView.isHidden = true
            orderView.isHidden = true
            secondaryView.isHidden = false
            overviewVw.isHidden = true
        }
    }
    func OverviewUI() {
        if SelectedIndex == 0{
            self.page = 1
            self.overTableView.isHidden = false
            self.SoldTableView.isHidden = true
           // self.ShareBttn.isHidden = true
            self.searchTimer?.invalidate()
            self.ledgerView.isHidden = true
            self.ledgerTableView.isHidden = true
        }else if SelectedIndex == 1{
            self.page = 1
            self.PartySoldItemsList()
            self.searchTimer?.invalidate()
            self.overTableView.isHidden = true
            self.SoldTableView.isHidden = false
         //   self.ShareBttn.isHidden = true
            self.ledgerView.isHidden = true
            self.SearchTextField.text = ""
            self.searchTextData = ""
            self.ledgerTableView.isHidden = true
        }else if SelectedIndex == 2{
            
            self.page = 1
            self.BPWiseAllItemsLists()
            self.searchTimer?.invalidate()
            self.ledgerView.isHidden = true
            self.overTableView.isHidden = true
            self.SoldTableView.isHidden = false
           // self.ShareBttn.isHidden = false
            self.SearchTextField.text = ""
            self.searchTextData = ""
            self.ledgerTableView.isHidden = true
        } else if SelectedIndex == 3 {
            self.page = 1
            self.ledgerTableView.isHidden = false
            self.ledgerView.isHidden = false
            self.searchTimer?.invalidate()
            self.overTableView.isHidden = true
            self.SoldTableView.isHidden = true
           // self.ShareBttn.isHidden = false
            self.SearchTextField.text = ""
            self.searchTextData = ""
            self.ledgerAPI()
        }
    }
    func setData() {
        titleNav.text = cardCode
        if !companyProfileList.isEmpty {
            maintitleLbl.text = companyProfileList[0].cardName
            subtitleLbl.text = companyProfileList[0].groupName
        }
        
    }
    @objc func SelectHeaderBttnAction(sender:UIButton!){
        
        //      let obj = headerTextLbl[sender.tag - 100]
        //      obj.ofcIsExpand = !obj.ofcIsExpand
        
        if sender.tag == 3{
            
//            let settings = self.storyboard?.instantiateViewController(withIdentifier: "CreditNoteSpecificViewController") as! CreditNoteSpecificViewController
//            settings.titleTextLbl = titleLbl
//            settings.SelectedCardCode = SelectedCardCode
//            settings.isFromSalesOrPurchase = isFromSalesOrPurchase
//
//            self.navigationController?.pushViewController(settings, animated: true)
            
        }else if sender.tag == 4{
            
//            let settings = self.storyboard?.instantiateViewController(withIdentifier: "PendingOrderListViewController") as! PendingOrderListViewController
//            settings.titleLbl = titleLbl
//            settings.SelectedCardCode = SelectedCardCode
//            settings.isFromSalesOrPurchase = isFromSalesOrPurchase
//            
//            self.navigationController?.pushViewController(settings, animated: true)
            
        }else if sender.tag == 7{
            
//            let settings = self.storyboard?.instantiateViewController(withIdentifier: "CreditReturnViewController") as! CreditReturnViewController
//            settings.titleTextLbl = titleLbl
//            settings.SelectedCardCode = SelectedCardCode
//            settings.isFromSalesOrPurchase = isFromSalesOrPurchase
//
//            self.navigationController?.pushViewController(settings, animated: true)
            
        }
        else{
            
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
            OrderWiseUnderAppView.isHidden = true
            SalesListAPI()

        }
    }
    @IBAction func dateSelectActn(_ sender: UIButton) {
        RPicker.selectDate(title: "Select Date", datePickerMode: .date, minDate: nil, maxDate:  nil) { [self] (selcteDate) in
            let formatter = DateFormatter()
            formatter.dateFormat = "yyyy-MM-dd"
            
        }
    }
    @IBAction func createNotesSelectedTypeActn(_ sender: UIButton) {
        dropDown.anchorView = fromOrderNotes
        dropDown.selectionAction = { [unowned self] (index: Int, item: String) in
            NotesDropDownValue = item
            fromOrderNotes.setTitle(NotesDropDownValue, for: .normal)
        }
        dropDown.direction = .bottom
        dropDown.selectionBackgroundColor = AppColor.app_Green ?? .green
        dropDown.selectedTextColor = .white
        dropDown.bottomOffset = CGPoint(x: 0, y:fromOrderNotes.frame.height)
        dropDown.dataSource = ["No Order FeedBack", "Marketing", "Other"]
        dropDown.show()
    }
    
    @IBAction func addAttachment(_ sender: UIButton) {
        
            if UIImagePickerController.isSourceTypeAvailable(.camera) {
                let imagePickerController = UIImagePickerController()
                imagePickerController.delegate = self
                imagePickerController.sourceType = .camera
                isclickedNotesAttachement = true// Choose .camera for taking a photo
                present(imagePickerController, animated: true, completion: nil)
            } else {
                AlertHelper.showAlert(message: "not camera available in this device")
                print("Camera not available")
            }
            
    }
    @IBAction func leavecancelBtnActn(_ sender: UIButton) {
        DispatchQueue.main.asyncAfter(deadline: .now()) {
            self.notesHeight.constant = 0
            self.notesCollectionviewHeight.constant = 0
            
            self.notesView.layoutIfNeeded()
        }
//        leaveMainAddBtn.isUserInteractionEnabled = true
//        leaveAddBtnClickView.isHidden = true
//        leaveViewHeight.constant = 0
//        self.leaveAddBtnClickView.layoutIfNeeded()
    }
    @IBAction func leaveSaveBtnActn(_ sender: UIButton) {
        
        guard let leaveReasonText = reasonTextView.text,!leaveReasonText.isEmpty else {
            AlertController.alert(title: "please enter some remak")
            return}
        
//        leaveMainAddBtn.isUserInteractionEnabled = true
//        self.view.endEditing(true)
       // if leaveEditId == 0 {
        createNotesApi(cardName: maintitleLbl.text ?? "", title: NotesDropDownValue, remark: leaveReasonText, file: notesImages)
           // self.leaveEditUpdateApi(id: leaveId, leavedate: leaveAddDate, type: leaveTypeItem, reason: leaveReasonText)
      //  } else {
          //  self.leaveRequestApi(reason: leaveReasonText, reasonType: leaveTypeItem, leaveDate: leaveAddDate)
       // }
        
    }
    @IBAction func createSecondary(_ sender: UIButton) {
        if selectedIndex == 0 {
            DispatchQueue.main.asyncAfter(deadline: .now()) {
                self.notesHeight.constant = 292
                self.notesView.layoutIfNeeded()
            }
        } else if selectedIndex == 3 {
            let vc = AddSecondaryCustomerViewController.instantiate(fromAppStoryboard: .Customer)
            vc.cardCode = cardCode
            vc.CardName = maintitleLbl.text ?? ""
            vc.id = "0"
            vc.nav = navigationController
            vc.modalPresentationStyle = .overFullScreen
            vc.modalTransitionStyle = .coverVertical
            self.navigationController?.present(vc, animated: false)
        }
    }
    @IBAction func markVisitActn(_ sender: UIButton) {
        if beatPlanVisitStatus[0].Visit_Status == "Completed" {
            
        } else {
            if UIImagePickerController.isSourceTypeAvailable(.camera) {
                let imagePickerController = UIImagePickerController()
                imagePickerController.delegate = self
                imagePickerController.sourceType = .camera  // Choose .camera for taking a photo
                present(imagePickerController, animated: true, completion: nil)
            } else {
                AlertHelper.showAlert(message: "not camera available in this device")
                print("Camera not available")
            }
        }

       
    }
    @IBAction func backButtonTapped(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
    }
    @IBAction func tenderButtonActn(_ sender: Any) {
        let vc = CompanyProfileViewController.instantiate(fromAppStoryboard: .Customer)
        vc.cardCode = cardCode
        self.navigationController?.pushViewController(vc, animated: false)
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
    @objc func editSecondary(_ sender: UIButton) {
        print(sender.tag)
        let vc = AddSecondaryCustomerViewController.instantiate(fromAppStoryboard: .Customer)
        vc.cardCode = cardCode
        vc.CardName = maintitleLbl.text ?? ""
        vc.customerName = secondaryList[sender.tag].CompanyName
        vc.address = secondaryList[sender.tag].Address
        vc.pincode = secondaryList[sender.tag].Pincode
        vc.mobile = secondaryList[sender.tag].Mobile
        vc.contactPersonName = secondaryList[sender.tag].ContactPersonName
        
        vc.id = String(secondaryList[sender.tag].id)
        
        vc.nav = navigationController
        vc.modalPresentationStyle = .overFullScreen
        vc.modalTransitionStyle = .coverVertical
        self.navigationController?.present(vc, animated: false)
    }
}
extension BusinessListDetailViewController: UICollectionViewDelegate, UICollectionViewDataSource,UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        if collectionView == collectionview {
            return collectionCategory.count
        } else if collectionView == Notescollectionview {
            return notesImages.count
        } else  if collectionView == CategoryCollectionView{
            return CategoryList.count
        }else if collectionView == ItemsCollectionView{
            if OrderTypeSelected == "reorder"{
                return ItemsData.count
            }else{
                return singleton().SearchedData.count
            }
        }
        else if collectionView == BannerCollectionView{
            return SchemeData.count
        } else if collectionView == overCollectionView  {
            return collectionList.count
        }
        return 0
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        if collectionView == collectionview {
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "BusinessCategoryCollectionViewCell", for: indexPath) as! BusinessCategoryCollectionViewCell
            cell.titleLbl.text = collectionCategory[indexPath.row]
            if indexPath.item == selectedIndex{
                cell.mainVw.backgroundColor = AppColor.greenThemeColor
                cell.mainVw.setCorner(borderWidth: 0, borderColor: .none, cornerRadius: cell.mainVw.frame.height/6)
                cell.titleLbl.textColor = .white
                //            cell.profileImg.tintColor = .white
                cell.profileImg.image = UIImage(named: selectedimage[indexPath.row])
            } else {
                cell.mainVw.backgroundColor = UIColor(red: 240/255, green: 240/255, blue: 240/255, alpha: 0.5)
                cell.mainVw.setCorner(borderWidth: 0, borderColor: .none, cornerRadius: 0)
                cell.titleLbl.textColor = .black
                cell.profileImg.image = UIImage(named: nonSelectedImage[indexPath.row])
            }
            return cell
        } else if collectionView ==  Notescollectionview {
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "NotesImagesCollectionViewCell", for: indexPath) as! NotesImagesCollectionViewCell
            cell.imageView.image = notesImages[indexPath.row]
            
            return cell
        }else  if collectionView == CategoryCollectionView{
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
        else if collectionView == ItemsCollectionView{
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
                                   // cell.moreImage.cornerRadius = 5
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
        
        
        else if collectionView == BannerCollectionView{
            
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
       
        } else if collectionView == overCollectionView {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "LeaveListCollectionViewCell", for: indexPath) as! LeaveListCollectionViewCell
        cell.leaveLbl.text = collectionList[indexPath.row]
            if indexPath.row == SelectedIndex {
            cell.leaveView.backgroundColor = AppColor.app_Green
        } else {
            cell.leaveView.backgroundColor = AppColor.app_GrayText
        }
        return cell
    }
        return UICollectionViewCell()
    }
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        if collectionView == collectionview {
            print("the indexpath is \(indexPath.row)")
            selectedIndex = indexPath.row
            setUI()
            notesTableView.reloadData()
            collectionView.reloadData()
        } else if collectionView == overCollectionView {
           
            SelectedIndex = indexPath.item
            overCollectionView.reloadData()
            OverviewUI()
            overTableView.reloadData()
            SoldTableView.reloadData()
            
        } else if collectionView == CategoryCollectionView{
            let OrdersCategory = OrdersSubCategoryViewController.instantiate(fromAppStoryboard: .Main)
            OrdersCategory.SelectedCategory = CategoryList[indexPath.row].U_UTL_ITMCT
            self.navigationController?.pushViewController(OrdersCategory, animated: true)
        }else if collectionView == BannerCollectionView{
            
            let Offers = OffersItemsViewController.instantiate(fromAppStoryboard: .Customer)
            Offers.SelectedID = SchemeData[indexPath.row].id
            Offers.DiscountPercent = SchemeData[indexPath.row].discount_percent
            self.navigationController?.pushViewController(Offers, animated: true)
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
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let collectionwidth = collectionView.bounds.width
        if collectionView == collectionview {
            return CGSize(width: collectionview.frame.width/4, height: collectionview.frame.height)
        } else if collectionView == CategoryCollectionView {
            return CGSize(width: collectionwidth/3.5, height: 150)
        }
        else if collectionView == BannerCollectionView{
            return CGSize(width: collectionwidth/3.5, height: 120)
        } else if collectionView == overCollectionView {
            return CGSize(width: overCollectionView.frame.width/4, height: overCollectionView.frame.height)
        }
        return CGSize(width: 0, height: 0)
    }
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumInteritemSpacingForSectionAt section: Int) -> CGFloat {
        if collectionView == CategoryCollectionView {
            return 2
        } else if collectionView == BannerCollectionView{
            return 2
        } else if collectionView == overCollectionView{
            return 2
        }
        return 0
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumLineSpacingForSectionAt section: Int) -> CGFloat {
        if collectionView == CategoryCollectionView {
            return 2
        }else if collectionView == BannerCollectionView{
            return 2
        }  else if collectionView == overCollectionView{
            return 2
        }
        return 0
        
    }
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, insetForSectionAt section: Int) -> UIEdgeInsets {
         if collectionView == CategoryCollectionView {
            return UIEdgeInsets(top: 0, left: 5, bottom: 0, right: 5)
         } else if collectionView == BannerCollectionView {
            return UIEdgeInsets(top: 0, left: 5, bottom: 0, right: 5)
         }  else if collectionView == overCollectionView {
            return UIEdgeInsets(top: 0, left: 5, bottom: 0, right: 5)
        }
        return UIEdgeInsets()
    }
}

extension BusinessListDetailViewController: UITableViewDelegate, UITableViewDataSource {
    func numberOfSections(in tableView: UITableView) -> Int {
        if tableView == overTableView {
            return SectionCount
        }
        return 1
    }
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if tableView == notesTableView {
            if notesList.count == 0 {
                tableView.setEmptyView(image: "No_Data")
            }else{
                tableView.restore()
                return notesList.count
            }
            return 0
        
        } else if tableView == secondarytableView {
            if secondaryList.count == 0 {
                secondarytableView.setEmptyView(image: "No_Data")
            }else{
                secondarytableView.restore()
                return secondaryList.count
            }
            return 0
        } else  if tableView == TableView{
            
            if CreditNote.count == 0 {
                TableView.setEmptyView(image: "No_Data")
           }else{
               TableView.restore()
               return CreditNote.count
           }
            return 0
            
        }else if tableView == DispatchTableView{
            
            if DispatchNowModel.count == 0 {
                tableView.setEmptyView(image: "No_Data")
            }else{
                tableView.restore()
                return DispatchNowModel.count + 1
            }
            return 0
        } else if tableView == overTableView {
            
                if section == 0{
                    if PartyDetails.count > 0{
                        if SalesExpanded{
                            return PartyDetails[0].MonthGroupSalesList.count
                        }else{
                            return 0
                        }
                    }else{
                        return 0
                    }
                }
                else if section == 1{
                    if PartyDetails.count > 0{
                        if ReceiptExpanded{
                            return PartyDetails[0].MonthGroupReceiptList.count
                        }else{
                            return 0
                        }
                    }else{
                        return 0
                    }
                }
                else if section == 2{
                    if PartyDetails.count > 0{
                        if PartyDetails[0].OverList.count > 0{
                            if ReceivableExpanded{
                                return ReceivableItemsData.count
                            }else{
                                return 0
                            }
                        }else{
                            return 0
                        }
                        
                        //    return PartyDetails[0].MonthGroupReceivableList.count//OverList
                    }else{
                        return 0
                    }
                }
                // MonthGroupPurchaseList
                else if section == 5{
                    if PartyDetails.count > 0{
                        if PurchaseExpanded{
                            return PartyDetails[0].MonthGroupPurchaseList.count
                        }else{
                            return 0
                        }
                    }else{
                        return 0
                    }
                } else if section == 6{
                    if PartyDetails.count > 0{
                        if PartyDetails[0].OverListpay.count > 0 {
                            if PaybleExpanded{
                                return ReceivableItemsData.count
                            }else{
                                return 0
                            }
                        }
                    }else{
                        return 0
                    }
                }
                return 0
            } else if tableView == SoldTableView{
                
                if SelectedIndex == 1{
                    if SoldsItemsArray.count == 0 {
                        tableView.setEmptyView(image: "No_Data")
                    }else{
                        tableView.restore()
                        return SoldsItemsArray.count
                    }
                    return 0
                    
                }else if tableView == ledgerTableView{
                    return CreditNote.count
                } else {
                    if ItemsListArray.count == 0 {
                        tableView.setEmptyView(image: "No_Data")
                    }else{
                        tableView.restore()
                        return ItemsListArray.count
                    }
                    return 0
                    
                }
                
            }
        return 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if tableView == notesTableView {
            let cell = notesTableView.dequeueReusableCell(withIdentifier: "NotesNewListTableViewCell", for: indexPath) as! NotesNewListTableViewCell
            if !notesList.isEmpty {
                cell.titleLbl.text = notesList[indexPath.item].Title
                cell.subtitleLbl.text = notesList[indexPath.item].Create_Date + " - " + notesList[indexPath.item].Create_Time
                
                //MARK: --show attributed timing type--
                let firstPartStr =  "Remark : "
                let secPartStr = notesList[indexPath.item].Remark
                
                let firstPartAttrString = NSMutableAttributedString(attributedString: firstPartStr.strikeThrough(lineColor: AppColor.app_BlackPrimary!, lineThick: 0, textColor: AppColor.app_BlackPrimary!.withAlphaComponent(1), font: UIFont.boldSystemFont(ofSize: 14)))
                let ratioStrAttrString = NSMutableAttributedString(string:secPartStr, attributes:
                                                                    [NSAttributedString.Key.foregroundColor: AppColor.app_FontLightGray!,
                                                                     NSAttributedString.Key.font: UIFont.systemFont(ofSize: 14)])
                firstPartAttrString.append(ratioStrAttrString)
                cell.remarkLbl.attributedText  = firstPartAttrString
                if !notesList[indexPath.item].Attach.isEmpty {
                    let imageUrl =  notesList[indexPath.item].Attach
                    cell.collectionviewImages = imageUrl
                   cell.imageHeight.constant = 40
                    cell.contentView.layoutIfNeeded()
                } else {
                    cell.imageHeight.constant = 0
                    cell.contentView.layoutIfNeeded()
                }
            }
            return cell
        }
        else if tableView == secondarytableView {
            let cell = secondarytableView.dequeueReusableCell(withIdentifier: "SecondaryListTableViewCell", for: indexPath) as! SecondaryListTableViewCell
            if !secondaryList.isEmpty {
                cell.titleLbl.text = secondaryList[indexPath.row].CompanyName
                cell.subtitleLbl.text = secondaryList[indexPath.row].Address + " - " + secondaryList[indexPath.row].Pincode
                cell.mobileLbl.text = secondaryList[indexPath.row].Mobile
                cell.locationBtn.tag = indexPath.row
                cell.locationBtn.addTarget(self, action: #selector(editSecondary), for: .touchUpInside)
            }
            return cell
        } else  if tableView == DispatchTableView{
            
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
                            cell.delegate = self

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
                            cell.delegate = self
                            cell.fixedColumn1Label.font = .systemFont(ofSize: 16) // Reset font to regular
             
                            return cell
                        }
                      
                        
        } else if tableView == overTableView {
            
            
                if indexPath.section == 0{
                    
                    let cell = tableView.dequeueReusableCell(withIdentifier: "StockItemTableViewCell", for: indexPath) as! StockItemTableViewCell
                    
                    //cell.NameLbl.text = "" + PartyDetails[0].MonthGroupSalesList[indexPath.row].Month
                    
                    
                    let sortedSalesList = PartyDetails[0].MonthGroupSalesList.sorted { (item1, item2) -> Bool in
                        let formatter = DateFormatter()
                        formatter.dateFormat = "MMM yy"
                        let date1 = formatter.date(from: item1.Month)!
                        let date2 = formatter.date(from: item2.Month)!
                        return date1 < date2
                    }
                    cell.NameLbl.text = "" + sortedSalesList[indexPath.row].Month
                    //                let inputString = sortedSalesList[indexPath.row].DocTotal
                    //                if let number = Double(inputString) {
                    //                    let formattedString = String(format: "%.2f", number)
                    //                    cell.PriceLbl.text = "₹ \(formatBigPriceComma(formattedString))"
                    //                } else {
                    
                    let ReceiptValueDoble = Double(sortedSalesList[indexPath.row].DocTotal)
                    let ReceiptRounded = Int(ReceiptValueDoble.rounded())
                    cell.PriceLbl.text = "₹ " + formatBigPriceCommaInteger(ReceiptRounded)
                    
                    cell.NameLbl.lineBreakMode = .byTruncatingTail
                    cell.NameLbl.setContentHuggingPriority(.required, for: .horizontal)
                    cell.NameLbl.setContentCompressionResistancePriority(.defaultLow, for: .horizontal)
                    
                    // Set up the second label
                    cell.PriceLbl.lineBreakMode = .byClipping
                    cell.PriceLbl.setContentHuggingPriority(.defaultLow, for: .horizontal)
                    cell.PriceLbl.setContentCompressionResistancePriority(.required, for: .horizontal)
                    
                    //    cell.PriceLbl.text = "₹ " + formatBigPriceCommaDouble(sortedSalesList[indexPath.row].DocTotal)
                    //  }
                    cell.QuantityLbl.text = ""
                    
                    return cell
                    
                }else if indexPath.section == 1{
                    
                    let cell = tableView.dequeueReusableCell(withIdentifier: "StockItemTableViewCell", for: indexPath) as! StockItemTableViewCell
                    
                    //                cell.NameLbl.text = "" + PartyDetails[0].MonthGroupReceiptList[indexPath.row].Month
                    
                    let sortedSalesList = PartyDetails[0].MonthGroupReceiptList.sorted { (item1, item2) -> Bool in
                        let formatter = DateFormatter()
                        formatter.dateFormat = "MMM yy"
                        let date1 = formatter.date(from: item1.Month)!
                        let date2 = formatter.date(from: item2.Month)!
                        return date1 < date2
                    }
                    
                    cell.NameLbl.text = "" + sortedSalesList[indexPath.row].Month
                    let inputString = sortedSalesList[indexPath.row].DocTotal
                    //                if let number = Double(inputString) {
                    //                    let formattedString = String(format: "%.2f", number)
                    //                    cell.PriceLbl.text = "₹ \(formatBigPriceComma(formattedString))"
                    //                } else {
                    cell.PriceLbl.text = "₹ " + formatBigPriceCommaDouble(sortedSalesList[indexPath.row].DocTotal)
                    // }
                    cell.NameLbl.lineBreakMode = .byTruncatingTail
                    cell.NameLbl.setContentHuggingPriority(.required, for: .horizontal)
                    cell.NameLbl.setContentCompressionResistancePriority(.defaultLow, for: .horizontal)
                    
                    // Set up the second label
                    cell.PriceLbl.lineBreakMode = .byClipping
                    cell.PriceLbl.setContentHuggingPriority(.defaultLow, for: .horizontal)
                    cell.PriceLbl.setContentCompressionResistancePriority(.required, for: .horizontal)
                    
                    cell.QuantityLbl.text = ""
                    
                    return cell
                    
                }else if indexPath.section == 2{
                    
                    let cell = tableView.dequeueReusableCell(withIdentifier: "StockItemTableViewCell", for: indexPath) as! StockItemTableViewCell
                    
                    
                    cell.NameLbl.text = ReceivableItemsData[indexPath.row]
                    //+ PartyDetails[0].MonthGroupReceivableList[indexPath.row].DocTotal
                    cell.QuantityLbl.text = ""
                    if indexPath.row == 0{
                        cell.PriceLbl.text = "₹ " + formatBigPriceCommaDouble(self.TotalJECreditNote)
                        
                        cell.NameLbl.lineBreakMode = .byTruncatingTail
                        cell.NameLbl.setContentHuggingPriority(.required, for: .horizontal)
                        cell.NameLbl.setContentCompressionResistancePriority(.defaultLow, for: .horizontal)
                        
                        // Set up the second label
                        cell.PriceLbl.lineBreakMode = .byClipping
                        cell.PriceLbl.setContentHuggingPriority(.defaultLow, for: .horizontal)
                        cell.PriceLbl.setContentCompressionResistancePriority(.required, for: .horizontal)
                        
                        
                        
                        
                    }
                    if indexPath.row == 1{
                        if let number = Double(SixtyyDaysFilterText) {
                            let formattedString = String(format: "%.0f", number)
                            cell.PriceLbl.text = "₹ \(formatBigPriceComma(formattedString))"
                        } else {
                            cell.PriceLbl.text = "₹ " + formatBigPriceComma(self.SixtyyDaysFilterText)
                        }
                    }else if indexPath.row == 2{
                        if let number = Double(ThirtyDaysFilterText) {
                            let formattedString = String(format: "%.0f", number)
                            cell.PriceLbl.text = "₹ \(formatBigPriceComma(formattedString))"
                        } else {
                            cell.PriceLbl.text = "₹ " + formatBigPriceComma(self.ThirtyDaysFilterText)
                        }
                    }else if indexPath.row == 3{
                        if let number = Double(ZeroDaysFilterText) {
                            let formattedString = String(format: "%.0f", number)
                            cell.PriceLbl.text = "₹ \(formatBigPriceComma(formattedString))"
                        } else {
                            cell.PriceLbl.text = "₹ " + formatBigPriceComma(self.ZeroDaysFilterText)
                        }
                        
                    }else if indexPath.row == 4{
                        
                        cell.PriceLbl.text = "₹ " + formatBigPriceComma(NoDuesDaysFilterText)
                        
                    }
                    
    //                print("SixtyyDaysFilterText \(SixtyyDaysFilterText)")
    //                print("ThirtyDaysFilterText \(ThirtyDaysFilterText)")
    //                print("ZeroDaysFilterText \(ZeroDaysFilterText)")
    //                print("NoDuesDaysFilterText \(NoDuesDaysFilterText)")
                    
                    return cell
                }
                else if indexPath.section == 5{
                    
                    let cell = tableView.dequeueReusableCell(withIdentifier: "StockItemTableViewCell", for: indexPath) as! StockItemTableViewCell
                    
                    let sortedSalesList = PartyDetails[0].MonthGroupPurchaseList.sorted { (item1, item2) -> Bool in
                        let formatter = DateFormatter()
                        formatter.dateFormat = "MMM yy"
                        let date1 = formatter.date(from: item1.Month)!
                        let date2 = formatter.date(from: item2.Month)!
                        return date1 < date2
                    }
                    
                    cell.NameLbl.text = "" + sortedSalesList[indexPath.row].Month
                    let inputString = sortedSalesList[indexPath.row].DocTotal
                    //                if let number = Double(inputString) {
                    //                    let formattedString = String(format: "%.2f", number)
                    //                    cell.PriceLbl.text = "₹ \(formatBigPriceComma(formattedString))"
                    //                } else {
                    cell.PriceLbl.text = "₹ " + formatBigPriceCommaDouble(sortedSalesList[indexPath.row].DocTotal)
                    // }
                    cell.NameLbl.lineBreakMode = .byTruncatingTail
                    cell.NameLbl.setContentHuggingPriority(.required, for: .horizontal)
                    cell.NameLbl.setContentCompressionResistancePriority(.defaultLow, for: .horizontal)
                    
                    // Set up the second label
                    cell.PriceLbl.lineBreakMode = .byClipping
                    cell.PriceLbl.setContentHuggingPriority(.defaultLow, for: .horizontal)
                    cell.PriceLbl.setContentCompressionResistancePriority(.required, for: .horizontal)
                    
                    cell.QuantityLbl.text = ""
                    
                    return cell
                    
                } else if indexPath.section == 6 {
                    let cell = tableView.dequeueReusableCell(withIdentifier: "StockItemTableViewCell", for: indexPath) as! StockItemTableViewCell
                    
                    cell.NameLbl.text = ReceivableItemsData[indexPath.row]
                    //+ PartyDetails[0].MonthGroupReceivableList[indexPath.row].DocTotal
                    cell.NameLbl.lineBreakMode = .byTruncatingTail
                    cell.NameLbl.setContentHuggingPriority(.required, for: .horizontal)
                    cell.NameLbl.setContentCompressionResistancePriority(.defaultLow, for: .horizontal)
                    cell.QuantityLbl.text = ""
                    if indexPath.row == 0{
                        cell.PriceLbl.text = "₹ " + formatBigPriceCommaDouble(self.TotalJECreditNote)
                        
                        // Set up the second label
                        cell.PriceLbl.lineBreakMode = .byClipping
                        cell.PriceLbl.setContentHuggingPriority(.defaultLow, for: .horizontal)
                        cell.PriceLbl.setContentCompressionResistancePriority(.required, for: .horizontal)
                        
                        
                        
                        
                    }
                    if indexPath.row == 1{
                        if let number = Double(SixtyyDaysPayFilterText) {
                            let formattedString = String(format: "%.0f", number)
                            cell.PriceLbl.text = "₹ \(formatBigPriceComma(formattedString))"
                        } else {
                            cell.PriceLbl.text = "₹ " + formatBigPriceComma(self.SixtyyDaysPayFilterText)
                        }
                    }else if indexPath.row == 2{
                        if let number = Double(ThirtyDaysPayFilterText) {
                            let formattedString = String(format: "%.0f", number)
                            cell.PriceLbl.text = "₹ \(formatBigPriceComma(formattedString))"
                        } else {
                            cell.PriceLbl.text = "₹ " + formatBigPriceComma(self.ThirtyDaysPayFilterText)
                        }
                    }else if indexPath.row == 3{
                        if let number = Double(ZeroDaysPayFilterText) {
                            let formattedString = String(format: "%.0f", number)
                            cell.PriceLbl.text = "₹ \(formatBigPriceComma(formattedString))"
                        } else {
                            cell.PriceLbl.text = "₹ " + formatBigPriceComma(self.ZeroDaysPayFilterText)
                        }
                    }else if indexPath.row == 4{
                        cell.PriceLbl.text = "₹ " + formatBigPriceComma(NoDuesDaysPayFilterText)
                    }
                    return cell
                }
        } else if tableView == SoldTableView{
            
            
            if SelectedIndex == 1{
                
                let cell = tableView.dequeueReusableCell(withIdentifier: "StockGroupHeaderTableViewCell") as! StockGroupHeaderTableViewCell
                
                cell.rawMaterialStockGroupLabel.text = SoldsItemsArray[indexPath.row].GroupName
                
                let ReceiptValue = (SoldsItemsArray[indexPath.row].TotalPrice)
                let ReceiptValueDoble = Double(ReceiptValue)
                let ReceiptRounded = Int(ReceiptValueDoble!.rounded())
                cell.priceLabelStockGroup.text = "₹ " + formatBigPriceCommaInteger(ReceiptRounded)
                
                cell.amountNumberStockGroupLabel.text = "Qty: " + formatBigPriceComma(SoldsItemsArray[indexPath.row].TotalQty) //+ " nos"
                cell.dropdownStockGroupBtn.tag = indexPath.row + 100
                cell.dropdownStockGroupBtn.isHidden = true
                
                return cell
                
            }else if SelectedIndex == 2 {
                
                let cell = tableView.dequeueReusableCell(withIdentifier: "PartySoldsTableViewCell", for: indexPath) as! PartySoldsTableViewCell
                cell.ItemNameLbl.text = ItemsListArray[indexPath.row].itemCode + "- " + ItemsListArray[indexPath.row].itemName
                
                //  cell.UnitPriceLbl.text = "Std Price : " + "\(ItemsListArray[indexPath.row].unitPrice)"
                
                let StdPrice = (ItemsListArray[indexPath.row].unitPrice)
                let StdPriceValueDoble = Double(StdPrice)
             //   let StdPriceReceiptRounded = Int(StdPriceValueDoble!.rounded())
             //   cell.UnitPriceLbl.text = "Std Price : " + formatBigPriceCommaInteger(StdPriceReceiptRounded)
                
                
                let formattedTopSales = String(format: "%.2f", StdPriceValueDoble!)
                cell.UnitPriceLbl.text = "Std Price : ₹ \(formatBigPriceComma(formattedTopSales))"
                
                
                let ReceiptValue = (ItemsListArray[indexPath.row].TotalPrice)
                let ReceiptValueDoble = Double(ReceiptValue)
                let ReceiptRounded = Int(ReceiptValueDoble!.rounded())
                cell.totalQuantityLbl.text = "Total Price: ₹ " + formatBigPriceCommaInteger(ReceiptRounded)
                
                let ReceiptValueComma = (ItemsListArray[indexPath.row].TotalQty)
                let ReceiptValueDobleComma = Double(ReceiptValueComma)
                let ReceiptRoundedComa = Int(ReceiptValueDobleComma!.rounded())
                cell.DateLbl.text = "Qty: " + formatBigPriceCommaInteger(ReceiptRoundedComa)
                
                //cell.DateLbl.text =  ItemsListArray[indexPath.row].TotalQty
                //cell.totalQuantityLbl.text = "Total Price - " + formatBigPriceComma(ItemsListArray[indexPath.row].TotalPrice)
                
                cell.ItemNameLbl.lineBreakMode = .byTruncatingTail
                cell.ItemNameLbl.setContentHuggingPriority(.required, for: .horizontal)
                cell.ItemNameLbl.setContentCompressionResistancePriority(.defaultLow, for: .horizontal)
                
                // Set up the second label
                cell.DateLbl.lineBreakMode = .byClipping
                cell.DateLbl.setContentHuggingPriority(.defaultLow, for: .horizontal)
                cell.DateLbl.setContentCompressionResistancePriority(.required, for: .horizontal)
                
                return cell
                
            }
        } else if tableView == ledgerTableView {
            let cell = tableView.dequeueReusableCell(withIdentifier: "PartySoldsTableViewCell", for: indexPath) as! PartySoldsTableViewCell
          
            cell.ItemNameLbl.text = "Ref: " + CreditNote[indexPath.row].Reference1
            
            let CreditValue = Float(CreditNote[indexPath.row].Credit)
            if CreditValue! > 0.0{
                
                
                let ReceiptValue = (CreditNote[indexPath.row].Credit)
                let ReceiptValueDoble = Double(ReceiptValue)
                let ReceiptRounded = Int(ReceiptValueDoble!.rounded())
                cell.DateLbl.text = "₹ " + formatBigPriceCommaInteger(ReceiptRounded)
                
             //   cell.DateLbl.text = "₹ " + formatBigPriceComma(CreditNote[indexPath.row].Credit)
                cell.DateLbl.textColor = UIColor.red
            }else{
                
                let ReceiptValue = (CreditNote[indexPath.row].Debit)
                let ReceiptValueDoble = Double(ReceiptValue)
                let ReceiptRounded = Int(ReceiptValueDoble!.rounded())
                cell.DateLbl.text = "₹ " + formatBigPriceCommaInteger(ReceiptRounded)
                
                
               // cell.DateLbl.text =  "₹ " + formatBigPriceComma(CreditNote[indexPath.row].Debit)
                cell.DateLbl.textColor = UIColor.green
            }
            
            let ReceiptValue = (CreditNote[indexPath.row].Balance)
            let ReceiptValueDoble = Double(ReceiptValue)
            let ReceiptRounded = Int(ReceiptValueDoble!.rounded())
            cell.AmountTextLbl.text = "₹ " + formatBigPriceCommaInteger(ReceiptRounded)
            
            
          //  cell.AmountTextLbl.text = "₹ " + formatBigPriceComma(CreditNote[indexPath.row].Balance)
            
            cell.UnitPriceLbl.text = CreditNote[indexPath.row].AccountName
            cell.totalQuantityLbl.text =  DateFormater.getDateINStringwithDateOnlyYYYYMMDD(dateInString: CreditNote[indexPath.row].DueDate)

            cell.ItemNameLbl.lineBreakMode = .byTruncatingTail
            cell.ItemNameLbl.setContentHuggingPriority(.required, for: .horizontal)
            cell.ItemNameLbl.setContentCompressionResistancePriority(.defaultLow, for: .horizontal)

            // Set up the second label
            cell.DateLbl.lineBreakMode = .byClipping
            cell.DateLbl.setContentHuggingPriority(.defaultLow, for: .horizontal)
            cell.DateLbl.setContentCompressionResistancePriority(.required, for: .horizontal)
            
            
            
            return cell
        }
        else{
                        let cell = TableView.dequeueReusableCell(withIdentifier: "PendingSaleOrderListTableCell", for: indexPath) as! PendingSaleOrderListTableCell
                        if !CreditNote.isEmpty {
                            cell.ItemCodeLbl.text = CreditNote[indexPath.row].ItemCode
                            
                            cell.ItemNameLbl.text = CreditNote[indexPath.row].ItemDescription
                            
                            let totalSales = CreditNote[indexPath.row].Linetotal
                            let PendingValueDoble = Double(totalSales)
                            let PendingRounded = Int(PendingValueDoble!.rounded())
                            cell.AmountLbl.text = "₹ " + formatBigPriceCommaInteger(PendingRounded)
                            cell.QuantityLbl.text = CreditNote[indexPath.row].quantity
                            //cell.PDfShareIcon.isHidden = true
                            cell.ItemNameLbl.textAlignment = .left
                        }
                        return cell
                    }
        return UITableViewCell()
    }
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        if tableView == self.notesTableView {
            
        }
        if tableView == self.secondarytableView {
            
            let vc = AddSecondaryCustomerViewController.instantiate(fromAppStoryboard: .Customer)
            vc.cardCode = cardCode
            if !companyProfileList.isEmpty {
                vc.CardName = companyProfileList[0].cardName
            }
            vc.customerName = secondaryList[indexPath.item].CompanyName
            vc.address = secondaryList[indexPath.item].Address
            vc.pincode = secondaryList[indexPath.item].Pincode
            vc.mobile = secondaryList[indexPath.item].Mobile
            vc.contactPersonName = secondaryList[indexPath.item].ContactPersonName
            vc.id = String(secondaryList[indexPath.item].id)
            vc.nav = navigationController
            vc.modalPresentationStyle = .overFullScreen
            vc.modalTransitionStyle = .coverVertical
            self.navigationController?.present(vc, animated: false)
        }
    }
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        if tableView == overTableView{
            
            if section == 0{
                
                let cell = tableView.dequeueReusableCell(withIdentifier: "HeaderExpandTableViewCell") as! HeaderExpandTableViewCell
                
                cell.headericon.image = UIImage(named: headerImageIcon[section])
                cell.DropIconBttn.addTarget(self, action: #selector(btnHeaderClick), for: .touchUpInside)
                cell.DropIconBttn.tag = section
                
                cell.titelLbl.text = headerTextLbl[section] //sale
                cell.ImageWidthConstraints.constant = 22
                
                let TotalSalesValue = Double(TotalSalesValue)
                let ReceiptRounded = Int(TotalSalesValue?.rounded() ?? 0)
                cell.PriceLbl.text = "₹ " + formatBigPriceCommaInteger(ReceiptRounded)
                
                return cell
            }
            else if section == 1{
                
                let cell = tableView.dequeueReusableCell(withIdentifier: "HeaderExpandTableViewCell") as! HeaderExpandTableViewCell
                
                cell.titelLbl.text = headerTextLbl[section] //receipt
                cell.ImageWidthConstraints.constant = 22
                cell.DropIconBttn.addTarget(self, action: #selector(btnHeaderClick), for: .touchUpInside)
                cell.DropIconBttn.tag = section
                let TotalReceiptsValue = Double(TotalReceiptValue)
                let ReceiptRounded = Int(TotalReceiptsValue!.rounded())
                cell.PriceLbl.text = "₹ " + formatBigPriceCommaInteger(ReceiptRounded)
                
                return cell
                
                
            }else if section == 2{
                
                let cell = tableView.dequeueReusableCell(withIdentifier: "HeaderExpandTableViewCell") as! HeaderExpandTableViewCell
                cell.DropIconBttn.addTarget(self, action: #selector(btnHeaderClick), for: .touchUpInside)
                cell.DropIconBttn.tag = section
                cell.titelLbl.text = headerTextLbl[section] //receivable
                cell.PriceLbl.text = "₹ \(formatBigPriceCommaInteger(Int(TotalReceivableValue + TotalJECreditNote)))"
                cell.ImageWidthConstraints.constant = 22
                
                return cell
                
            }else if section == 3{
                
                let cell = tableView.dequeueReusableCell(withIdentifier: "headerTableViewCell") as! headerTableViewCell
                
                cell.titelLbl.text = headerTextLbl[section] //credit note
                cell.ImageWidthConstraints.constant = -3
                cell.SelectBttn.addTarget(self, action: #selector(SelectHeaderBttnAction), for: .touchUpInside)
                cell.SelectBttn.tag = section
                
                let TotalReceiptsValue = Double(TotalCreditNote)
                let ReceiptRounded = Int(TotalReceiptsValue!.rounded())
                cell.PriceLbl.text = "₹ " + formatBigPriceCommaInteger(ReceiptRounded)
                
                return cell
                
            }else if section == 4{
                
                let cell = tableView.dequeueReusableCell(withIdentifier: "headerTableViewCell") as! headerTableViewCell
                
                cell.titelLbl.text = headerTextLbl[section] //pe nding sale order
                // cell.PriceLbl.text = "₹ \(formatBigPriceComma(self.PartyDetails[0].PendingAmount))"
                cell.ImageWidthConstraints.constant = -3
                cell.SelectBttn.addTarget(self, action: #selector(SelectHeaderBttnAction), for: .touchUpInside)
                cell.SelectBttn.tag = section
                
                let TotalReceiptsValue = Double((self.PartyDetails[0].PendingAmount))
                let ReceiptRounded = Int(TotalReceiptsValue!.rounded())
                cell.PriceLbl.text = "₹ " + formatBigPriceCommaInteger(ReceiptRounded)
                
                return cell
                
            }else if section == 5{
                
                let cell = tableView.dequeueReusableCell(withIdentifier: "HeaderExpandTableViewCell") as! HeaderExpandTableViewCell
                
                cell.titelLbl.text = headerTextLbl[section] //purchase
                //cell.PriceLbl.text = "₹ \(formatBigPriceComma(TotalPurchases))"
                cell.ImageWidthConstraints.constant = 22
                
                cell.DropIconBttn.addTarget(self, action: #selector(btnHeaderClick), for: .touchUpInside)
                cell.DropIconBttn.tag = section
                
                let TotalReceiptsValue = Double(TotalPurchases)
                let ReceiptRounded = Int(TotalReceiptsValue!.rounded())
                cell.PriceLbl.text = "₹ " + formatBigPriceCommaInteger(ReceiptRounded)
                
                return cell
                
            }else if section == 6{
                
                let cell = tableView.dequeueReusableCell(withIdentifier: "HeaderExpandTableViewCell") as! HeaderExpandTableViewCell
                
                cell.titelLbl.text = headerTextLbl[section] //Advance payment
                //cell.PriceLbl.text = "₹ \(formatBigPriceComma(TotalPurchases))"
                cell.ImageWidthConstraints.constant = 22
                
                cell.DropIconBttn.addTarget(self, action: #selector(btnHeaderClick), for: .touchUpInside)
                cell.DropIconBttn.tag = section
                
                let TotalReceiptsValue = Double(AdvancePayment)
                let ReceiptRounded = Int(TotalReceiptsValue!.rounded())
                cell.PriceLbl.text = "₹ " + formatBigPriceCommaInteger(ReceiptRounded)
                
                return cell
                
            }else if section == 7{
                
                let cell = tableView.dequeueReusableCell(withIdentifier: "HeaderExpandTableViewCell") as! HeaderExpandTableViewCell
                
                cell.titelLbl.text = headerTextLbl[section] //payable
                //cell.PriceLbl.text = "₹ \(formatBigPriceComma(TotalPurchases))"
                cell.ImageWidthConstraints.constant = 22
                
                cell.DropIconBttn.addTarget(self, action: #selector(btnHeaderClick), for: .touchUpInside)
                cell.DropIconBttn.tag = section
                
                let TotalReceiptsValue = Double(TotalPayable + TotalJECreditNotepay)
                let ReceiptRounded = Int(TotalReceiptsValue.rounded())
                cell.PriceLbl.text = "₹ " + formatBigPriceCommaInteger(ReceiptRounded)
                
                return cell
                
            }
            else if section == 8{
                
                let cell = tableView.dequeueReusableCell(withIdentifier: "headerTableViewCell") as! headerTableViewCell
                
                cell.titelLbl.text = headerTextLbl[section]  //outgoing payments
                cell.PriceLbl.text = "₹ \(formatBigPriceComma(TotalPurchasesReceipt))"
                cell.ImageWidthConstraints.constant = 22
                
                let TotalReceiptsValue = Double(TotalPurchasesReceipt)
                let ReceiptRounded = Int(TotalReceiptsValue!.rounded())
                cell.PriceLbl.text = "₹ " + formatBigPriceCommaInteger(ReceiptRounded)
                
                return cell
                
            }
            else if section == 9{
                
                let cell = tableView.dequeueReusableCell(withIdentifier: "headerTableViewCell") as! headerTableViewCell
                
                cell.titelLbl.text = headerTextLbl[section]  //credit return
                //  cell.PriceLbl.text = "₹ \(formatBigPriceComma(PurchaseCreditNote))"
                cell.ImageWidthConstraints.constant = 22
                cell.SelectBttn.addTarget(self, action: #selector(SelectHeaderBttnAction), for: .touchUpInside)
                cell.SelectBttn.tag = section
                
                let TotalReceiptsValue = Double(PurchaseCreditNote)
                let ReceiptRounded = Int(TotalReceiptsValue!.rounded())
                cell.PriceLbl.text = "₹ " + formatBigPriceCommaInteger(ReceiptRounded)
                
                return cell
            }
            return UITableViewCell()
        } else if tableView == SoldTableView{
            
            return nil
            
        }
        return nil
    }
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        if tableView == overTableView {
            return 45
        }
        return 0
    }
    func tableView(_ tableView: UITableView, willDisplay cell: UITableViewCell, forRowAt indexPath: IndexPath) {
        if tableView == overTableView {
            if indexPath.row == ItemsListArray.count - 1 {
                if totalDataCount == 20{
                    page = page + 1
                    BPWiseAllItemsLists()
                    
                    
                }
            }
        } else  if tableView == SoldTableView{
            
            if SelectedIndex == 1{
                
                if indexPath.row == SoldsItemsArray.count - 1 {
                    if totalDataCount == 20{
                        page = page + 1
                        PartySoldItemsList()
                        
                        //           }
                        //         }
                    }
                }
            }
        }
    }
}
extension BusinessListDetailViewController :UIImagePickerControllerDelegate, UINavigationControllerDelegate {
    // Delegate method to handle image selection
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey: Any]) {
        
        if let selectedImage = info[.editedImage] as? UIImage ?? info[.originalImage] as? UIImage {
            print("Selected image: \(selectedImage)")
            //            ProfileIcon.image = selectedImage
            if  isclickedNotesAttachement == true  {
                notesImages.append(selectedImage)
                DispatchQueue.main.async {
                    self.notesCollectionviewHeight.constant = 47
                    self.notesView.layoutIfNeeded()
                }
                
                Notescollectionview.reloadData()
            } else {
                updateBeatPlan(file: selectedImage, visitStatus: visit_status, beatPlanId: beatPlanId)
            }
        }
        picker.dismiss(animated: true, completion: nil)
    }

    func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
        picker.dismiss(animated: true, completion: nil)
    }
     
}
extension BusinessListDetailViewController {
    func apicall(cardCode: String) {
            let requestDic = [
                "CardCode": cardCode,
                              ]  as [String : Any]
            print(requestDic)
            Debug.log("Req is  ==\(requestDic)")

            ServiceHelper.request(requestDic, method: .post, apiName: API_galaxy_one, hudType: .simple) {(result, error, code) in

                if result == nil{  AlertController.alert(title: "", message: "Something went wrong.");return}
                
                let responseDict = result as! [String:Any]
                let responseCode = responseDict.validatedValue("status", expected: 0 as AnyObject) as! Int
                let responseMessagefromServer = responseDict.validatedValue("message", expected: "" as AnyObject) as! String
                if responseCode == 200
                {
                    
                    let resultsTempDict = responseDict.validatedValue("data", expected: [[:]] as AnyObject) as! [[String : Any]]
                    self.companyProfileList.removeAll()
                    self.companyProfileList = CompanyProfileModel.companyProfile(responseArray: resultsTempDict)
                    self.setData()
                    //self.tableview.reloadData()
                    Debug.log("Response  ==\(responseDict)")
                }
                else
                {
                    AlertController.alert(message: responseMessagefromServer)
                }
            }
        }
    func notesListingApi(beatPlanId: String, date: String) {
        let requestDic = [
            "BeatPlan_id": beatPlanId,
            "CardCode": cardCode,
            "Date": date
                          ]  as [String : Any]
        

        print(requestDic)
        Debug.log("Req is  ==\(requestDic)")

        ServiceHelper.request(requestDic, method: .post, apiName: API_all_attach_notes, hudType: .simple) {(result, error, code) in

            if result == nil{  AlertController.alert(title: "", message: "Something went wrong.");return}
            
            let responseDict = result as! [String:Any]
            let responseCode = responseDict.validatedValue("status", expected: "" as AnyObject) as! String
            let responseMessagefromServer = responseDict.validatedValue("message", expected: "" as AnyObject) as! String
            if responseCode == String(200)
            {
                
                let resultsTempDict = responseDict.validatedValue("data", expected: [[:]] as AnyObject) as! [[String : Any]]
                self.notesList = NotesModel.companyProfile(responseArray: resultsTempDict)
                self.notesTableView.reloadData()
                Debug.log("Response  ==\(responseDict)")
            }
            else
            {
                AlertController.alert(message: responseMessagefromServer)
            }
        }
    }
    func secondaryListApi() {
        let requestDic = [
            "CardCode": cardCode
                          ]  as [String : Any]
        

        print(requestDic)
        Debug.log("Req is  ==\(requestDic)")

        ServiceHelper.request(requestDic, method: .post, apiName: API_secondaryOrder_List, hudType: .simple) {(result, error, code) in

            if result == nil{  AlertController.alert(title: "", message: "Something went wrong.");return}
            
            let responseDict = result as! [String:Any]
            let responseCode = responseDict.validatedValue("status", expected: 0 as AnyObject) as! Int
            let responseMessagefromServer = responseDict.validatedValue("message", expected: "" as AnyObject) as! String
            if responseCode == 200
            {
                
                let resultsTempDict = responseDict.validatedValue("data", expected: [[:]] as AnyObject) as! [[String : Any]]
                self.secondaryList = SecondaryModel.secondaryList(responseArray: resultsTempDict)
                self.secondarytableView.reloadData()
                Debug.log("Response  ==\(responseDict)")
            }
            else
            {
                AlertController.alert(message: responseMessagefromServer)
            }
        }
    }
    func beatPlanOneApi() {
        let requestDic = [
            "id": beatPlanId
                          ]  as [String : Any]
        

        print(requestDic)
        Debug.log("Req is  ==\(requestDic)")

        ServiceHelper.request(requestDic, method: .post, apiName: API_beatPlan_one, hudType: .simple) {(result, error, code) in

            if result == nil{  AlertController.alert(title: "", message: "Something went wrong.");return}
            
            let responseDict = result as! [String:Any]
            let responseCode = responseDict.validatedValue("status", expected: "" as AnyObject) as! String
            let responseMessagefromServer = responseDict.validatedValue("message", expected: "" as AnyObject) as! String
            if responseCode == String(200)
            {
                
                let resultsTempDict = responseDict.validatedValue("data", expected: [[:]] as AnyObject) as! [[String : Any]]
                self.beatPlanVisitStatus = BeatPlanOneModel.bpPlanMarkStatus(responseArray: resultsTempDict)
                self.markVisitData()
                
                Debug.log("Response  ==\(responseDict)")
            }
            else
            {
                AlertController.alert(message: responseMessagefromServer)
            }
        }
    }
    func updateBeatPlan(file: UIImage,visitStatus: String,beatPlanId: Int) {
        
        if let latitude = UserDefaults.standard.value(forKey: "lat") as? String,
           let longitude = UserDefaults.standard.value(forKey: "lon") as? String {
            singleton().lat = latitude
            singleton().long = longitude
        } else {
            print("Latitude or longitude not found in UserDefaults.")
            singleton().lat = "0.0" // Provide a default value
            singleton().long = "0.0" // Provide a default value
        }
        
//        singleton().Address = UserDefaults.standard.value(forKey: "fullAddress") as! String
//       let latitute = Double(singleton().lat) ?? 0.0
//       let longitude = Double(singleton().long) ?? 0.0
            let formatter = DateFormatter()
            formatter.dateFormat = "yyyy-MM-dd"
            let currentDate = formatter.string(from: Date())
            let formatter1 = DateFormatter()
            formatter1.dateFormat = "HH:mm:ss a"
            let currentTime = formatter1.string(from: Date())

            let createDated = DateFormatter()
            createDated.dateFormat = "yyyy-MM-dd hh:mm:ss a"
            let cratedDated = createDated.string(from: Date())
            let requestDic = ["id": beatPlanId,
                              "SalesEmployeeCode": singleton().SalesEmployeeCode,
                              "Lat": singleton().lat,
                              "Long": singleton().long,
                              "Visit_Status": visitStatus,
                              "Timestamp": cratedDated,
                              "File": file,
                              "Update_Date": currentDate,
                              "Update_Time": currentTime
                              ]  as [String : Any]
            
                
            self.showLoader()
            print(requestDic)
            Debug.log("Req is  ==\(requestDic)")
        ServiceHelper.multipartApiCall(params: requestDic, method: .post, apiName: DEVELOPMENT_WEBSERVICES_BASEURL + API_update_beatPlan, isLoader: true) { result, error, responseCode in
                self.hideLoader()

                if result == nil{  AlertController.alert(title: "", message: "Something went wrong.");return}

                let responseDict = result as! [String:Any]
            let responseCode = responseDict.validatedValue("status", expected: "" as AnyObject) as! String
                let responseMessagefromServer = responseDict.validatedValue("message", expected: "" as AnyObject) as! String
                if responseCode == String(200)
                {
                    
                    let resultsTempDict = responseDict.validatedValue("data", expected: [[:]] as AnyObject) as! [[String : Any]]
                    Debug.log("Response  ==\(responseDict)")
                    
                    DispatchQueue.main.asyncAfter(deadline: .now()) {
                        AlertController.alert(title: "Ledure galaxy", message: "your mark succesfully", acceptMessage: "Ok") {
                            self.beatPlanOneApi()
                        }
                        
                        
                    }
                  //  self.checkInOutStatus()
                }
                else
                {
                    AlertController.alert(message: responseMessagefromServer)
                }

            }
    }
    func createNotesApi(cardName: String,title: String,remark: String,file: [UIImage]) {
                let formatter = DateFormatter()
                formatter.dateFormat = "yyyy-MM-dd"
                let currentDate = formatter.string(from: Date())
                let formatter1 = DateFormatter()
                formatter1.dateFormat = "HH:mm:ss a"
                let currentTime = formatter1.string(from: Date())
        var params = Dictionary<String, Any>()
        
        params["BeatPlan_id"] = beatPlanId
        params["CardCode"] =  cardCode
        params["CardName"] = cardName
        params["Title"] = title
        params["Remark"] =  remark
        params["CreatedBy"] =  singleton().SalesEmployeeCode
        params["File"] = file
        params["Create_Date"] = currentDate
        params["Create_Time"] = currentTime
        

              
        self.showLoader()
        print(params)
                Debug.log("Req is  ==\(params)")
        ServiceHelper.multipartApiCall(params: params, method: .post, apiName: DEVELOPMENT_WEBSERVICES_BASEURL + API_createNOtes, isLoader: true) { result, error, responseCode in
                    self.hideLoader()

                    if result == nil{  AlertController.alert(title: "", message: "Something went wrong.");return}

                    let responseDict = result as! [String:Any]
                let responseCode = responseDict.validatedValue("status", expected: "" as AnyObject) as! String
                    let responseMessagefromServer = responseDict.validatedValue("message", expected: "" as AnyObject) as! String
                    if responseCode == String(200)
                    {
                        
                        let resultsTempDict = responseDict.validatedValue("data", expected: [[:]] as AnyObject) as! [[String : Any]]
                        Debug.log("Response  ==\(responseDict)")
                        
                        
                            AlertController.alert(title: "Ledure galaxy", message: "notes create succesfully", acceptMessage: "Ok") {
                                DispatchQueue.main.asyncAfter(deadline: .now()) {
                                self.notesHeight.constant = 0
                                    self.notesCollectionviewHeight.constant = 0
                                self.notesView.layoutIfNeeded()
                                    self.notesListingApi(beatPlanId: String(self.beatPlanId), date: "")
                            }
                            
                            
                        }
                      //  self.checkInOutStatus()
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
        
        ServiceHelper.request(requestDic, method: .get, apiName: API_galaxy_order_category, hudType: .simple) {(result, error, code) in
            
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
    func DispatchLists(){
        
 
        let requestDic = ["CardCode": cardCode,
                          "PageNo": 1,
                          "MaxSize": 20,
                          "FromDate": "2024-04-01",
                          "ToDate": "2025-03-31"
                             
                             
                             
        ]  as [String : Any]
        
        self.showLoader()
        Debug.log("Req is  ==\(requestDic)")
        
        ServiceHelper.request(requestDic, method: .post, apiName: API_BP_invoice, hudType: .simple) {(result, error, code) in
            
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
    func SalesListAPI(){
        
        let requestDic = [
                              "ToDate": "2025-03-31",
                              "ItemCode": "",
                              "OrderByName": orderByName,
                              "SearchText": "",
                              "CardCode": cardCode,
                              "MaxSize": "All",
                              "OrderByAmt": OrderByAmt,
                              "PageNo": "1",
                              "FromDate": "2024-04-01"
                          
                          
                          
        ]  as [String : Any]
        
        self.showLoader()
        Debug.log("Req is  ==\(requestDic)")
        
        ServiceHelper.request(requestDic, method: .post, apiName: API_galaxy_pending_order, hudType: .simple) {(result, error, code) in
            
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
    
}
extension BusinessListDetailViewController {
    
        
        func PartyDetailsAPI(){
            
            var params = [String:Any]()
            
            params["CardCode"] = cardCode
            params["FromDate"] = fromDateFilter
            params["ToDate"] = toDateFilter
            
            Debug.log("Request isss   ==\(params)")
           
            self.showLoader()
            
            ServiceHelper.request(params, method: .post, apiName: APIPartyDetails, hudType: .simple) {(result, error, code) in
                self.hideLoader()
                
                if result == nil{  AlertController.alert(title: "", message: "Something went wrong.");return}
                
                let responseDict = result as! [String:Any]
                let responseCode = responseDict.validatedValue("status", expected: 0 as AnyObject) as! Int
                let responseMessagefromServer = responseDict.validatedValue("message", expected: "" as AnyObject) as! String
                let resultsTempDict = responseDict.validatedValue("data", expected: [[:]] as AnyObject) as! [[String : Any]]
                
                Debug.log("Request isss   ==\(responseDict)")
                
                if responseCode == 200
                {
                    
                    self.PartyDetails.removeAll()
                    self.PartyDetails = LedgerOrdersList.PartyDetails(responseArray: resultsTempDict)
                    
                    self.LinkedBusinessPartner = resultsTempDict[0].validatedValue("LinkedBusinessPartner", expected: "" as AnyObject) as! String
                    if self.LinkedBusinessPartner == "None" || self.LinkedBusinessPartner == ""{
                        self.SectionCount = 5
                    }else{
                        self.SectionCount = 8
                    }
                    
                    self.lastSaleDateLbl.text = DateFormater.getDateINStringwithDateOnlyYYYYMMDD(dateInString: self.PartyDetails[0].LastSalesDate)
                    self.ReceiptDateLbl.text = DateFormater.getDateINStringwithDateOnlyYYYYMMDD(dateInString: self.PartyDetails[0].LastRecipetDate)
                    self.avgPaymentDays.text = self.PartyDetails[0].AvgPayDays
                   // let AvgInvoiceAmt = Int(self.PartyDetails[0].AvgInvoiceAmount)
                   // self.AvgSaleAmountLbl.text = "" // self.PartyDetails[0].AvgInvoiceAmount
                    let ReceiptValueDoble = Double(self.PartyDetails[0].AvgInvoiceAmount)
                    let ReceiptRounded = Int(ReceiptValueDoble!.rounded())
                    self.AvgSaleAmountLbl.text = "₹ " + formatBigPriceCommaInteger(ReceiptRounded)
     
                    self.NoOfSaleInvoices.text = self.PartyDetails[0].InvoiceCount
                    
                    self.TotalSalesValue  = self.PartyDetails[0].TotalSalesValue
                    self.TotalReceivableValue  = self.PartyDetails[0].TotalReceivableValue
                    self.TotalJECreditNote = self.PartyDetails[0].TotalJECreditNote
                    self.TotalReceiptValue  = self.PartyDetails[0].TotalReceiptValue
                //    self.TotalPayable = self.PartyDetails[0].TotalPayable
                    
                    print("Result :- \(resultsTempDict)")
                    
                    self.TotalCreditNote = resultsTempDict[0].validatedValue("TotalCreditNote", expected: "" as AnyObject) as! String
                    self.TotalPurchases = resultsTempDict[0].validatedValue("TotalPurchases", expected: "" as AnyObject) as! String
                    self.AdvancePayment = resultsTempDict[0].validatedValue("Advance", expected: "" as AnyObject) as! String
                    self.PurchaseCreditNote = resultsTempDict[0].validatedValue("PurchaseCreditNote", expected: "" as AnyObject) as! String
                    self.TotalPurchasesReceipt = resultsTempDict[0].validatedValue("TotalPurchasesReceipt", expected: "" as AnyObject) as! String
    //                self.TotalPayable = resultsTempDict[0].validatedValue("TotalPayable", expected: "" as AnyObject) as! String
                    self.TotalJECreditNotepay = resultsTempDict[0].validatedValue("TotalJECreditNotepay", expected: 0.0 as AnyObject) as! Double
                    
               
                    //OverList
                    self.ThirtyDaysFilterData = (self.PartyDetails[0].OverList.filter { Int($0.OverDueGroup) ?? 0 > 0 && Int($0.OverDueGroup) ?? 0 <= 30 })
                    self.SixtyDaysFilterData = (self.PartyDetails[0].OverList.filter { Int($0.OverDueGroup) ?? 0 > 30 && Int($0.OverDueGroup) ?? 0 <= 60 })
                    self.ZeroDaysFilterData = (self.PartyDetails[0].OverList.filter { $0.OverDueGroup == "0" })
                    self.NoDuesFilterData = (self.PartyDetails[0].UnderList) //all
                    
                    //if (list.get(i).getOverDueDays() <= 60 && list.get(i).getOverDueDays() != 0&&list.get(i).getOverDueDays()>30) {
                    
                    //OverListpay
                    self.ThirtyDaysPayFilterData = (self.PartyDetails[0].OverListpay.filter { Int($0.OverPayDueGroup) ?? 0 > 0 && Int($0.OverPayDueGroup) ?? 0 <= 30 })
                    self.SixtyDaysPayFilterData = (self.PartyDetails[0].OverListpay.filter { Int($0.OverPayDueGroup) ?? 0 > 30 && Int($0.OverPayDueGroup) ?? 0 <= 60 })
                    self.ZeroDaysPayFilterData = (self.PartyDetails[0].OverListpay.filter {$0.OverPayDueGroup == "0" })
    //
                    
                    var sumOfThirtyDocTotal: Double = 0
                    var sumOfSixtyDocTotal: Double = 0
                    var sumOfZeroDocTotal: Double = 0
                    var sumOfNoDueDocTotal: Double = 0
                    
                    for i in self.ThirtyDaysFilterData{
                        sumOfThirtyDocTotal += (i.DocTotal)
                    }
                    self.ThirtyDaysFilterText = "\(sumOfThirtyDocTotal)"
                    
                    for i in self.SixtyDaysFilterData{
                        sumOfSixtyDocTotal += Double(i.DocTotal)
                    }
                    self.SixtyyDaysFilterText = "\(sumOfSixtyDocTotal)"
                    
                    for i in self.ZeroDaysFilterData{
                        sumOfZeroDocTotal += Double(i.DocTotal)
                    }
                    self.ZeroDaysFilterText = "\(sumOfZeroDocTotal)"
                    
                    for i in self.NoDuesFilterData{
                        sumOfNoDueDocTotal += Double(i.DocTotal)
                    }
                    
                    self.NoDuesDaysFilterText = "\(sumOfNoDueDocTotal)"
                    
                    
                    sumOfThirtyDocTotal = 0
                    sumOfSixtyDocTotal = 0
                    sumOfZeroDocTotal = 0
                    sumOfNoDueDocTotal = 0
                    
                    for i in self.ThirtyDaysPayFilterData{
                        sumOfThirtyDocTotal += (i.DocTotal)
                    }
                    self.ThirtyDaysPayFilterText = "\(sumOfThirtyDocTotal)"
                    
                    for i in self.SixtyDaysPayFilterData{
                        sumOfSixtyDocTotal += Double(i.DocTotal)
                    }
                    self.SixtyyDaysPayFilterText = "\(sumOfSixtyDocTotal)"
                    
                    for i in self.ZeroDaysPayFilterData{
                        sumOfZeroDocTotal += Double(i.DocTotal)
                    }
                    self.ZeroDaysPayFilterText = "\(sumOfZeroDocTotal)"
                    
                    for i in self.NoDuesPayFilterData{
                        sumOfNoDueDocTotal += Double(i.DocTotal)
                    }
                    
                    self.NoDuesDaysPayFilterText = "\(sumOfNoDueDocTotal)"
               //     print("first NoDues days === \(self.NoDuesDaysFilterText)")
                    self.overTableView.reloadData()
                    
                }
                else
                {
                    AlertController.alert(message: responseMessagefromServer)
                }
            }
        }
        
         
        
        
        func PartySoldItemsList(){
     
            let requestDic = [
                "PageNo": page,
                "OrderByAmt":"",//asc,desc
                "OrderByName":"",//a-z,z-a
                "SearchText":searchTextData,
                "FromDate" : fromDateFilter,
                "SalesEmployeeCode":singleton().SalesEmployeeCode,
                "ToDate" : toDateFilter,
                "CardCode":cardCode,
                "MaxSize": limit ]  as [String : Any]
            
            
           
            
            
            self.showLoader()
            Debug.log("Request isss  SOld Details ==\(requestDic)")
            
            var APiName = ""
            if isFromSalesOrPurchase == "Sales" {
                APiName = API_PARTY_SOLD_CATEGORY
            }else{
                APiName = API_PARTY_PURCHASE_CATEGORY
            }
            
            ServiceHelper.request(requestDic, method: .post, apiName: APiName, hudType: .simple) {(result, error, code) in
                self.hideLoader()
                
                if result == nil{  AlertController.alert(title: "", message: "Something went wrong.");return}
                let responseDict = result as! [String:Any]
                let responseCode = responseDict.validatedValue("status", expected: 0 as AnyObject) as! Int
                let responseMessagefromServer = responseDict.validatedValue("message", expected: "" as AnyObject) as! String
                
                if responseCode == 200
                {
                    if self.page == 1 {
                        self.SoldsItemsArray.removeAll()
                    }
                    let resultsTempDict = responseDict.validatedValue("data", expected: [[:]] as AnyObject) as! [[String : Any]]
                    self.SoldsItemsArray.append(contentsOf: CreditNoteModel.CreditList(responseArray: resultsTempDict))
                    let dataCountArray = CreditNoteModel.CreditList(responseArray: resultsTempDict).count
                    self.totalDataCount = dataCountArray
                 
           //         self.SoldTableView.reloadData()
                    Debug.log("Response  ==\(responseDict)")
                }
                else
                {
                    AlertController.alert(message: responseMessagefromServer)
                }
            }
         }
        
        
//        func BPDetailsData(){
//            
//            let requestDic = ["CardCode":SelectedCardCode]  as [String : Any]
//            
//            self.showLoader()
//            
//            ServiceHelper.request(requestDic, method: .post, apiName: ENDPOINT.businesspartnerone, hudType: .simple) {(result, error, code) in
//                
//                self.hideLoader()
//                
//                if result == nil{  AlertController.alert(title: "", message: "Something went wrong.");return}
//                
//                let responseDict = result as! [String:Any]
//                let responseCode = responseDict.validatedValue("status", expected: 0 as AnyObject) as! Int
//                let responseMessagefromServer = responseDict.validatedValue("message", expected: "" as AnyObject) as! String
//                if responseCode == 200
//                {
//                    
//                    let resultsTempDict = responseDict.validatedValue("data", expected: [[:]] as AnyObject) as! [[String : Any]]
//                    
//                    self.markentingnServicesLbl.text = (resultsTempDict[0].validatedValue("CardName", expected: "" as AnyObject) as! String)
//                    self.marketingAndServicesEmailLbl.text = (resultsTempDict[0].validatedValue("EmailAddress", expected: "" as AnyObject) as! String)
//     
//                    self.ZoneLbl.text = "Zone :     " + (resultsTempDict[0].validatedValue("U_U_UTL_Zone", expected: "" as AnyObject) as! String)
//                    self.CreditLimitDays.text = "Credit Limit :     " + (resultsTempDict[0].validatedValue("CreditLimit", expected: "" as AnyObject) as! String)
//                    let PayTermsGrpCode = resultsTempDict[0].validatedValue("PayTermsGrpCode", expected: [[:]] as AnyObject) as! [[String : Any]]
//                    
//                    let creditNdats = PayTermsGrpCode[0].validatedValue("PaymentTermsGroupName", expected: "" as AnyObject) as! String
//                    
//                    self.CreditDaysLbl.text = "Credit Limit : \(creditNdats)"
//                    //self.CreditDaysLbl.text = "Credit Days :     Cash Basic"
//                    let BPAddress = resultsTempDict[0].validatedValue("BPAddresses", expected: [[:]] as AnyObject) as! [[String : Any]]
//     
//                    let ContactEmployyes = resultsTempDict[0].validatedValue("ContactEmployees", expected: [[:]] as AnyObject) as! [[String : Any]]
//                    if ContactEmployyes.count > 0{
//                        self.callingLbl.text = (ContactEmployyes[0].validatedValue("MobilePhone", expected: "" as AnyObject) as! String)
//                    }
//     
//                    if BPAddress.count > 0{
//                        let AddressValue = (BPAddress[0].validatedValue("AddressName", expected: "" as AnyObject) as! String) + ", " + (BPAddress[0].validatedValue("Street", expected: "" as AnyObject) as! String) + ", " + (BPAddress[0].validatedValue("Block", expected: "" as AnyObject) as! String) + ", "  + (BPAddress[0].validatedValue("State", expected: "" as AnyObject) as! String) + ", "  + (BPAddress[0].validatedValue("ZipCode", expected: "" as AnyObject) as! String)
//                        
//                        self.marketingAndServicesHomeLbl.text = AddressValue
//                         self.GSTnoLbl.text = "Gst No. :     " + (BPAddress[0].validatedValue("GSTIN", expected: "" as AnyObject) as! String)
//
//                    }
//                    self.SoldTableView.reloadData()
//                    
//                    Debug.log("Response  ==\(responseDict)")
//                }
//                else
//                {
//                    AlertController.alert(message: responseMessagefromServer)
//                }
//            }
//        }
        
        
        func BPWiseAllItemsLists(){

               let requestDic = ["PageNo": page,
                                 "SearchText":searchTextData,
                              "FromDate" : fromDateFilter,
                                 "CardCode":cardCode,
                                 "SalesEmployeeCode":singleton().SalesEmployeeCode,
                              "ToDate" : toDateFilter,
                              "MaxSize": limit ]  as [String : Any]
            self.showLoader()
            Debug.log("Request isss   ==\(requestDic)")

            var APiName = ""
            if isFromSalesOrPurchase == "Sales" {
                APiName = API_BP_WISE_ITEMS
            }else{
                APiName = API_BP_WISE_PUCHASE_ITEMS
            }
            
            ServiceHelper.request(requestDic, method: .post, apiName: APiName, hudType: .simple) {(result, error, code) in
                self.hideLoader()
                
                if result == nil{  AlertController.alert(title: "", message: "Something went wrong.");return}
                
                let responseDict = result as! [String:Any]
                let responseCode = responseDict.validatedValue("status", expected: 0 as AnyObject) as! Int
                let responseMessagefromServer = responseDict.validatedValue("message", expected: "" as AnyObject) as! String
              
                    if responseCode == 200
                    {
                    
                        if self.page == 1 {
                           self.ItemsListArray.removeAll()
                        }
                        let resultsTempDict = responseDict.validatedValue("data", expected: [[:]] as AnyObject) as! [[String : Any]]
                        self.ItemsListArray.append(contentsOf: ItemModelClass.ItemsList(responseArray: resultsTempDict))
                        let dataCountArray = ItemModelClass.ItemsList(responseArray: resultsTempDict).count
                        self.totalDataCount = dataCountArray
                //        self.SoldTableView.reloadData()
                        Debug.log("Response  ==\(responseDict)")
                    }
                else
                {
                    AlertController.alert(message: responseMessagefromServer)
                }
            }
        }
    func ledgerAPI() {
      
            

            let requestDic = [
                "CardCode":cardCode,//Gross//Zone
                              "FromDate":fromDateFilter,
                              "ToDate":toDateFilter]  as [String : Any]
                
            self.showLoader()
            Debug.log("Req is  ==\(requestDic)")

            var APiName = ""
            if isFromSalesOrPurchase == "Sales" {
                APiName = ENDPOINT.JourneyEntryBPWise
            }else{
                APiName = ENDPOINT.JourneyEntryBPWise
            }
            
            
            ServiceHelper.request(requestDic, method: .post, apiName: APiName, hudType: .simple) {(result, error, code) in
                
                self.hideLoader()
                
                if result == nil{  AlertController.alert(title: "", message: "Something went wrong.");return}
                
                let responseDict = result as! [String:Any]
                let responseCode = responseDict.validatedValue("status", expected: "" as AnyObject) as! String
                let responseMessagefromServer = responseDict.validatedValue("message", expected: "" as AnyObject) as! String
                if responseCode == "200"
                {
                    
                    let resultsTempDict = responseDict.validatedValue("data", expected: [[:]] as AnyObject) as! [[String : Any]]
                    
                    let JourneyEntryDict = resultsTempDict[0].validatedValue("JournalEntryLines", expected: [[:]] as AnyObject) as! [[String : Any]]
                    self.CreditNote.removeAll()
                    self.CreditNote = CreditNoteModel.JourneyEntryLines(responseArray: JourneyEntryDict)

                    
                    let OpeningBalance = resultsTempDict[0].validatedValue("OpeningBalance", expected: "" as AnyObject) as! String
                    let PendingValueDoble = Double(OpeningBalance)
                    let OpeningRounded = Int(PendingValueDoble!.rounded())
                    self.OpeningBalanceLbl.text = "₹ " + formatBigPriceCommaInteger(OpeningRounded)
                    
                    let ClosingBalance = resultsTempDict[0].validatedValue("ClosingBalance", expected: "" as AnyObject) as! String
                    let ClosingDaa = Double(ClosingBalance)
                    let ClosingROunded = Int(ClosingDaa!.rounded())
                    self.ClosingBalanceLbl.text = "₹ " + formatBigPriceCommaInteger(ClosingROunded)
      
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

extension BusinessListDetailViewController: HorizontalScrollTableViewCellDelegate {
    func horizontalScrollDidScroll(to offset: CGFloat) {
        horizontalScrollOffset = offset
        for case let cell as HorizontalScrollTableViewCell in DispatchTableView.visibleCells {
            cell.collectionView.contentOffset.x = offset
        }
    }
}
