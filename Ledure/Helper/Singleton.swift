//
//  Singleton.swift
//  BridgeSales
//
//  Created by Vijay on 12/08/21.
//
import UIKit
import Foundation
import SystemConfiguration

class Singleton: NSObject {
    static let sharedInstance = Singleton()

    var HBRectView: HBView!
    var Session:HBURLRequestSession!
 
    var isComingFromWhichScreen = String()
    var discountValue = ""
    var BPAvaliableCreditLimit = ""
    var UnitName = ""
    var paymentType = String()
    var paymentGroupCode = String()
    var deliveryModes = String()
    var unitType = String()
    var unitPrice = String()
    var guestuser = String()
    var UserName : String? = ""
    var Password : String? = ""
    var SessionID : String? = ""
    var Version : String? = ""
    var SessiontimeOut : String? = ""
    var CompanyDB : String = ""
    //var Contactemployee = [ContactEmployee]()
    var OwnerName : String = ""
    var ownerID : String = ""
    var SalesEmployeeCode : String = ""
    var EmployeeDetail : [String: Any] = [:]
    
    
    var firstName : String = ""
    var lastName : String = ""
    var attendanceTimeStamp : String = ""
    var phone : String = ""
    var EmailAddress : String = ""
    var employeeID : String = ""
    var position: String = ""
    var role: String = ""
    
    
    // var salesEmployeCode = String()
    var cardCode : String = ""
    var SelectedZone : String = ""
    var UserphoneNumber : String = ""
    var SeqNoforUpdateOpportunity : Int = 0
    var itemarr : [[String : Any]] = []
    var BranchName = String()
    var BranchID = String()
    var distributorId = String()
    var sequeneNoForUpdateQuotation = String()
    var sequeneNoForUpdateOrder = String()
    var sequeneNoForUpdatecustomer = String()
    var orderORquotation = String()
    var eventArr : [[String : Any]] = []
    var taskArr : [[String : Any]] = []
    var eventArropportunity : [[String : Any]] = []
    var taskArropportunity : [[String : Any]] = []
    var AllEventArr : [[String : Any]] = []
    var selectedIndexforTaskUpdate = Int()
    var fromdate = String()
    var datefilter : [[String : Any]] = []
    
    var DealerDiscount = ""
    var SpecialDiscount = ""
    var AdditionalDiscount = ""
    var TradeDiscount = ""
    
    var itemNAmeforInventory = String()
    var itemCodeForInventry = String()
    var priceforinventory = String()
    var inStockforInventory = String()
    
    var SearchedItemCode = [String]()
    var SearchedData : [[String : Any]] = []
   /// var QuotationFilterData = [QuotationListMC]()
    var searchActiveonQuoation = Bool()
  //  var CustomerFilterData = [CustomerList]()
    var searchActiveonCustomer = Bool()
   // var SalesFilterData = [orderListMC]()
    var searchActiveonSales = Bool()
   // var InvoiceFilterData = [InvoiceList]()
    var searchActiveonInvoice = Bool()
    var UpdateFavQuotation = String()
    var EmpRole = String()
    var increaseListCount = Int()
    
    
    // ADD QUOTATION FIRST SCREEN
    var OpportunityName = String()
    var BusinessPartner = String()
    var ConatctPerson = String()
    var SalesEmployee = String()
    var PostingDate = String()
    var ValidDate = String()
    var DocumentDate = String()
    var Description = String()
    var ImageforDoc = UIImage()
    var selectedforDoc = String()
    var oppidForQuotation = String()
    var QuotationName = String()
    
    var StageName = String()
    var previousStageID = Double()
    
    
    //----- NEW KEYS FOR LATEST API -----
    var sequenceNoOpp = String()
    var OpportunityID = Int()
    var isbackToOpp = String()
    var EmpId = String()
    var EmpName = String()
    var commentforCurrentStage =  String()
   // var logindtasunil : DataClass?
  
    var isSharingLocationOnOF = String()
    var Email = String()
    //var Mobile = String()
    var Address = String()
    //var Zones = String()
    var SalesEmployeeName = String()
    var ContactemployeeID = String()
    var ContactPersonCode = "0"

    var block = ""
    var city = ""
    var state = ""
    var CardName = String()
    var profileImage = ""
    var switchscreenOnCustomer =  String()
  //  var LeadsFilterData = [LeadData]()
    var searchActiveonLeads = Bool()
    var leadCoompanyName = String()
    var salesEmpName = String()
    var BpID = String()
    var categoryID = String()
    var EmpEmail = String()
    var lat = String()
    var long = String()
    var id = String()
  //  var branchlist : branch?
    var leadID = String()
    var leadname = String()
    var DeviceToken = String()
    var CardCodeforFilter = String()
   // var Bpaddrss = [addressModelClass]()
    var selectLeadOrOpp = String()
    
    override init() {
        super.init()
        HBRectView = HBView()
        Session = HBURLRequestSession()
        UserName = ""
        Password = ""
    }
    
    func isConnectedToNetwork() -> Bool {
        var zeroAddress = sockaddr_in(sin_len: 0, sin_family: 0, sin_port: 0, sin_addr: in_addr(s_addr: 0), sin_zero: (0, 0, 0, 0, 0, 0, 0, 0))
        zeroAddress.sin_len = UInt8(MemoryLayout.size(ofValue: zeroAddress))
        zeroAddress.sin_family = sa_family_t(AF_INET)
        
        let defaultRouteReachability = withUnsafePointer(to: &zeroAddress) {
            $0.withMemoryRebound(to: sockaddr.self, capacity: 1) {zeroSockAddress in
                SCNetworkReachabilityCreateWithAddress(nil, zeroSockAddress)
            }
        }
        var flags: SCNetworkReachabilityFlags = SCNetworkReachabilityFlags(rawValue: 0)
        if SCNetworkReachabilityGetFlags(defaultRouteReachability!, &flags) == false {
            return false
        }
        let isReachable = (flags.rawValue & UInt32(kSCNetworkFlagsReachable)) != 0
        let needsConnection = (flags.rawValue & UInt32(kSCNetworkFlagsConnectionRequired)) != 0
        let ret = (isReachable && !needsConnection)
        return ret
    }
    
    func getCurrentTimeStamp() -> Int64! {
        let date = Date()
        return Int64(date.timeIntervalSince1970 * 1000)
    }
 
    
    func imageIsNullOrNot(imageName : UIImage)-> Bool{
        let size = CGSize(width: 0, height: 0)
        if (imageName.size.width == size.width){
            return false
        }
        else{
            return true
        }
    }
    
    func calculateTextheight(withConstrainedWidth width: CGFloat, font: UIFont, text:String) -> CGFloat {
        let constraintRect = CGSize(width: width, height: .greatestFiniteMagnitude)
        let boundingBox = text.boundingRect(with: constraintRect, options: .usesLineFragmentOrigin, attributes: [NSAttributedString.Key.font: font], context: nil)
        return ceil(boundingBox.height)
    }
    
    func saveToUserDefaults(withKeyValue value:Any,key:String){
        UserDefaults.standard.set(value,forKey: key)
    }
    
    func getFromUserDefaults(withKey key:String)->Any?{
        return UserDefaults.standard.object(forKey: key)
    }
}

func singleton() -> Singleton {
    return Singleton.sharedInstance
}
