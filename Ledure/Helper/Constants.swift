//
//  AppDelegate.swift
//
//
//  Created by Ashutosh on 04/04/20.
//  Copyright © 2020 . All rights reserved.
//

import UIKit

// Colors for the app
enum ColorCodes: String {
    case AppGreen,
    DarkBlue,
    DarkGreen,
    GradButtonFirst, GradButtonSecond,
    GradientFirst, GradientSecond,
    LightBlue,
    MixedGreen,
    TextGray,
    WhiteColor,
    TitleGreen,
    TextColor,
    SkipColor
}

 

let profileCellColor = UIColor(red: 175/255, green: 175/255, blue: 175/255, alpha: 1)
let NAV_BG_COLOR = UIColor(named: ColorCodes.MixedGreen.rawValue)!

struct Constants {
    var APPDELEGATE = UIApplication.shared.delegate as! AppDelegate
    struct Device {
        // iDevice detection code
        static let IS_IPAD = UIDevice.current.userInterfaceIdiom == .pad
        static let IS_IPHONE = UIDevice.current.userInterfaceIdiom == .phone
        static let IS_RETINA = UIScreen.main.scale >= 2.0
        
   //     static let SCREEN_WIDTH = Int(UIScreen.main.bounds.size.width)
        static let SCREEN_HEIGHT = Int(UIScreen.main.bounds.size.height)
        static let SCREEN_MAX_LENGTH = Int(max(SCREEN_WIDTH, SCREEN_HEIGHT))
        static let SCREEN_MIN_LENGTH = Int(min(SCREEN_WIDTH, SCREEN_HEIGHT))
        
        static let IS_IPHONE_4_OR_LESS = IS_IPHONE && SCREEN_MAX_LENGTH < 568
        static let IS_IPAD_OR_LESS = SCREEN_MAX_LENGTH < 568
        static let IS_IPHONE_5 = IS_IPHONE && SCREEN_MAX_LENGTH == 568
        static let IS_IPHONE_6 = IS_IPHONE && SCREEN_MAX_LENGTH == 667
        static let IS_IPHONE_6P = IS_IPHONE && SCREEN_MAX_LENGTH == 736
        static let IS_IPHONE_X = IS_IPHONE && SCREEN_MAX_LENGTH == 812
    }
    
    // MARK: AlertTitleMessages
    
    struct AlertActionTitles {
        static let alertActionTrue = "Yes"
        static let alertActionFalse = "No"
        static let alertActionDelete = "Delete"
        static let alertActionFlag = "Flag"
        static let alertActionEdit = "Edit"
        static let alertActionCancel = "Cancel"
        static let alertActionReport = "Report"
        static let alertContactAdmin = "Contact Admin"
        static let alertActionUnfollow = "Unfollow"
        static let alertReportChat = "Report User"
    }
  
    // MARK: Tokens
    
    struct NotificationNames {
        static let reloadCustomerOrderListNotificaitonName: Notification.Name = Notification.Name(rawValue: "reloadCustomerOrderListNotification")
        
    }
    
}

func RGBA(r: CGFloat, g: CGFloat, b: CGFloat, a: CGFloat) -> UIColor {
    return UIColor(red: (r/255.0), green: (g/255.0), blue: (b/255.0), alpha: a)
}

//MARK:- WebService API constants
// Common Message using in app

let _INTERNET_CONNECTION_CHECK  =  "Please check your internet connection!"
let _ERROR_MESSAGE_TITLE  =  "ERROR!"


let _CONTENT_TYPE = "application/json"
let _GET_METHOD = "GET"
let _POST_METHOD = "POST"
let _PUT_METHOD = "PUT"
let _DELETE_METHOD = "DELETE"
let _PATCH_METHOD  = "PATCH"

//Objects
@available(iOS 13.0, *)
let appdelegate = UIApplication.shared.delegate as! AppDelegate
let defaults = UserDefaults.standard
//development
//let DEVELOPMENT_WEBSERVICES_BASEURL = "http://103.234.187.197:8002/"
//live
//let DEVELOPMENT_WEBSERVICES_BASEURL = "http://103.107.67.160:8001/"
let DEVELOPMENT_WEBSERVICES_BASEURL = "http://103.197.76.50:8037/" // development port
//let DEVELOPMENT_WEBSERVICES_BASEURL = "http://103.107.67.160:8002/" // production port


// Authorization
let username = "admin"
let password = "admin"
let loginData = String(format: "%@:%@", username, password).data(using: String.Encoding.utf8)!
let _AUTHERIZATION_CONTENT = loginData.base64EncodedString()

let SCREEN_WIDTH = Int(UIScreen.main.bounds.size.width)

    
//DMS
enum GalaxyEndPoint {
}
    let API_LOGIN                 = "employee/galaxy_login_or_signup"
    let API_OTP_VERIFY            = "employee/galaxy_verify_otp"
    //MARK: ---abhay added new api--
    let API_attendance_all       = "activity/checklist_all_filter"
    let API_attendacne_allfilter = "activity/checklist_all"
    let API_LEAVE_ALL             = "activity/leave_all_filter"
    let API_expense_all           = "expense/all_filter_page"
    let API_expense_category      = "expense/type_of_expense"
    let API_leave_update         = "activity/leave_request_update"
    let API_leave_request        = "activity/leave_request"
    let API_puchIn                = "activity/punch_daily_attendance"
    let API_pucnhOut             = "activity/punch_daily_attendance"
    let API_profile              = "employee/galaxy_profile"
    let API_background_Location   = "activity/galaxy_tracking_create"
    let API_User_Reporting_Schemes  = "employee/galaxy_user_reportingto_schema"
    let API_galaxy_tracking       = "activity/galaxy_tracking_all_filter"
    let API_createExpense         =  "expense/create"
    let API_deleteExpense         =  "expense/delete"
    let API_updateExpense         =  "expense/update"
    let API_expenseOne            =  "expense/one"
    let API_beatPlanList          =  "activity/galaxy_beatplan_all_filter"
    let API_beatPlanDropList      = "activity/beatplan_bp_dropdown"
    let API_creteBeatPlan         = "activity/galaxy_create_beatplan"
    let API_leaveApprovalAPI      = "activity/leave_approval"
    let API_expenseApproval       = "expense/expense_approval"
    let API_Dashboard             = "activity/galaxy_dashboard"
    let API_business_overView     = "businesspartner/bp_overview"
    let API_galaxy_one            = "businesspartner/galaxy_one"
    let API_galaxy_outlets        = "activity/galaxy_create_outlet"
    let API_all_outlets           = "activity/galaxy_all_attach_outlet"
    let API_notes_listing         = "activity/galaxy_all_note"
    let API_all_attach_notes      = "activity/galaxy_all_attach_note"
    let API_secondaryOrder_List   = "businesspartner/galaxy_customer_all"
    let API_secondary_create      = "businesspartner/galaxy_customer_create"
    let API_secondary_edit        = "businesspartner/galaxy_customer_update"
    let API_update_beatPlan       = "activity/galaxy_update_beatplan"
    let API_beatPlan_one          = "activity/galaxy_beatplan_one"
    let API_createNOtes           = "activity/galaxy_create_note"
    //MARK: --order--
    let API_galaxy_order_category = "item/galaxy_all_category_list"
    let API_all_subCategory       = "item/galaxy_all_subcategory_list"
    let API_all_scheme_all_filter = "scheme/galaxy_all_filter"
    let API_BP_invoice            = "invoice/galaxy_bp_invoice"
    let API_galaxy_pending_order  = "deliverynote/galaxy_pending_orderwise"
    let API_galaxy_all_itemList   = "item/galaxy_all_item_list"
    let API_BP_WISE_ITEMS                                = "item/filter_bpitem_all"
    let API_BP_WISE_PUCHASE_ITEMS                        = "item/ap_filter_bpitem_all"






    let API_USER_PROFILE          = "employee/distributor_profile"
    let API_UPDATE_PROFILE_PIC    = "employee/distributor_image_upload"
    let API_image_upload          = "employee/galaxy_image_upload"
    let API_LOG_OUT               = "employee/galaxy_signout"
    let API_ENQUIRY_CREATE        = "enquiry/create"
    let API_ENQUIRY_LIST          = "enquiry/all_filter"
    let API_USER_ACTIVE_STATUS    = "employee/galaxy_status"
    let API_DOCUMENTS_LIST        = "document/all"
    let API_SCHEME_DOCUMENTS_LIST  = "document/scheme_all"
    let API_Expense_category      = "expense/type_of_expense"
    let API_DOCUMENT_ALL_DOCS     = "document/all_doc_item"
    
    let API_SCHEME_DOCUMENT_ALL_DOCS = "document/scheme_all_doc_item"
    
    let API_NEW_SCHEME_LIST = "document/scheme_all_doc_item"
    
    let API_ALL_TAGS              = "document/all_tags"
    let API_DASHBOARD_DMS         = "invoice/dms_dashboard"
    
    let API_CREATE_FEEDBACK        = "feedback/dms_create_feedback"
    let API_APP_SETTINGS           = "appsetting/dms_setting_detail"
    let API_DASHBOARD_CATEGORY     = "item/bp_invoice_category"
    let AP_CATEGORY_WISE_ITEMS     = "item/bp_invoice_category_item"
    let API_DISPATCH_LIST          = "invoice/bp_invoice"
    let API_SUB_CATEGORY_DASHBOARD  = "item/dms_subcategory_by_category_dashboard"
    let API_dms_items_by_subcategory_dashboard = "item/dms_items_by_subcategory_dashboard"
    let API_DMS_PENDING_ORDERWISE = "deliverynote/dms_pending_orderwise"
    
    let API_ORDER_REORDER_LAST       = "item/dms_last_order_item"
    let API_NEWPAYMENTS_LIST         = "invoice/dms_incoming_payments"
    
    let API_CREATE_SALE_ORDER_REQ    = "sorequest/create"
    let API_UPDATE_SALE_ORDER_REQ    = "sorequest/update"
    let API_DELETE_SALE_REQ          = "sorequest/so_delete"
    let API_ORDER_REQUEST_LIST       = "sorequest/all_filter"
    let API_SCEHEME_ALL              = "scheme/all_filter"
    let API_CART_CATEGORY_LIST       = "item/all_category_list"
    let API_CART_SUB_CATEGORY_LIST   = "item/all_subcategory_list"
    let API_CART_ITEMS_LIST          = "item/all_item_list"
    
    let API_SEARCH_CAT_ITEMS          = "item/dms_search_suggestion"
    let ITEM_ONE                      = "item/dms_item_one"
    let API_NOTIFICATION_ALL          = "notification/dms_all"
    
    let API_PAYMENT_DASHBOARD        = "journalentries/dms_bp_wise"
    let API_GET_DOC_DETAILS          = "journalentries/dms_bp_wise_docdetail"
    let API_PAYMWNT_BALANCE =        "journalentries/dms_bp_wise_balance"
    let API_PAYMENT_DUE_OVER_DUE     = "invoice/bp_invoice_dues_payment"
    // api name
    
    let API_CREATE_PAYMENT_LOG = "payment/create"
    let API_LAST_PAYMENTS_LIST = "payment/all_filter"
    let API_PAYMENT_AGING_LIST = "invoice/bp_invoice_pending_dues_days"
    
    let API_OFFERS_ITEMS        = "item/dms_scheme_item_list"
    
    let CreateLeadsAPI                                   = "lead/create"
    let APIGetAllCampaignsList                           = "campset/all"
    let APICreateNewCampaign                             = "campset/create"
    let APICampaignDetails                               = "campset/one"
    let APIAllCustomersList                              = "businesspartner/all"
    let APIAllCustomersFilterList                        = "businesspartner/all_data_pagination"
    let APIPartyFilterList                               = "businesspartner/all_bp_filter"
    
    
    let APIGetAllTypeOppurnity                           = "opportunity/alltype"
    let APIPartyDetails                                  = "businesspartner/bp_overview"
    let APIGetAllTypeBusinessPartner                     = "businesspartner/alltype"
    let APIInvoiceDetails                                = "invoice/one_receipt"
    let APIInvoiceOne                                    = "invoice/one"
    let API_invoicecredit_notes_one                      = "invoice/credit_notes_one"
    let APIpurchaseinvoicesap_credit_notes_one           = "purchaseinvoices/ap_credit_notes_one"
    let BP_WISESOLD_ITEMS                                = "invoice/bp_wise_sold_items"
    let APICreateCompany                                 = "company/create"
    let APIAllCompanyList                                = "company/all"
    let APIAllCategoryList                               = "category/all_filter"
    let APIALLITEMSLIST_FILTER                           = "item/all_filter_pagination"//"item/all_filter"
    let API_ITESM_LIST_ALL                               = "item/sold_items_dashboard"
    
    
    let API_GROUP_ZONE_LEDGER                            = "businesspartner/filter_ledger_dashboard"
    let API_BUSINESS_PARTNER_RECEIVABLE                  = "businesspartner/filter_receivable_dashboard"
    let API_DUE_FILTER_ZONE                              = "businesspartner/filter_due_payment_dashboard"
    let APIleadAttachments                               = "lead/lead_attachments"
    let APIAllAttachments                                = "attachment/all"
    let API_RECEIVABLE_DATA                              = "businesspartner/receivable_dashboard"
    let APIALLITEMSLIST                                  = "item/all"
    let API_StockGroup                                   = "item/filter_item_dashboard"
    let API_PARTY_SOLD_CATEGORY                          = "item/filter_bpgroup_item"
let API_PARTY_PURCHASE_CATEGORY                      = "item/ap_filter_bpgroup_item"
    let API_PART_SOLD_CATEGORY_ITEMS                     = "item/filter_bpitem"
    let API_ITEMS_DETAILS                                = "item/item_overview"
    let API_Order_One_Invoice                            = "order/one"
    let API_OrderReq_One_Invoice                            = "sorequest/one"
    
    let API_item_invoicesList                            = "item/item_invoices"
    let API_itembp_item_invoices                         = "item/dms_bp_item_invoices"
    let API_businesspartnertop5Activity                  = "businesspartner/top5Activity"
    let API_GET_ALL_ZONES_LIST                           = "businesspartner/all_bp_zones"
    let API_purchaseinvoicesbp_ap_credit_notes           = "purchaseinvoices/bp_ap_credit_notes"
    let API_businesspartner_bp_purchase_invoices         = "businesspartner/bp_purchase_invoices"
    let API_AP_Credit_Note_One                           = "purchaseinvoices/ap_credit_notes_one"
    let API_purchaseinvoices_one                         = "purchaseinvoices/one"
    
    let API_Receivale_Vender_Pay                         = "purchaseinvoices/one_receipt"
    
    let itemsub_category_items_dashboard                 = "item/sub_category_items_dashboard"
    
    let SalesGraph                                         = "businesspartner/monthly_sales_chart"
    let ReceiptGraph                                       = "businesspartner/monthly_receipts_chart"
    let ReceivableGraph                                    = "businesspartner/monthly_receivable_group_chart"
    let ReceivableZOneWiseGraph                            = "businesspartner/monthly_receivable_group_chart_filter"
    
    let deletePayment = "payment/delete"
    let allPaymentsAPI = "payment/all"
    let createPayments = "payment/create"
    let updatePayment = "payment/update"
    let createExpense = "expense/create"
    let deleteExpense = "expense/delete"
    let updateExpense = "expense/update"
    let locationTrackHistory = "activity/map_filter"
    
    
    let API_STATIC_TERM_USE = "appsetting/dms_all_termcondition"
    
    let ChangeLoationSharingOnOf                         = "employee/location_sharing_toggle"
    
    let APIemployeeall                                   = "employee/all"
    let APIGetAllLeadsList                               = "lead/all_filter"
    let getToken                                         = "login/"

let notificationCenter = NotificationCenter.default

let  _COUNTRY_CODE = "+91"
let _DEVICE_TYPE = "iOS"

let _ACCESS_TOKEN = "accessToken"

let queryString = "useQueryString"


let _SUCCESS_RESPONSE_CODE = 200


struct AppColor {
    static let appBg = UIColor(named: "clr_bgColor")
    static let app_BlackPrimary = UIColor(named: "clr_blackPrimary")
    static let app_Gray = UIColor(named: "clr_gray")
    static let app_Green = UIColor(named: "clr_themeColor")
    static let app_LightGray = UIColor(named: "clr_lightGray")
    static let app_FontLightGray = UIColor(named: "lightGray")
    static let appMainBackground = UIColor(named: "clr_mainBackground")
    static let app_GrayText = UIColor(named: "clr_grayColor")
    static let greenThemeColor = UIColor(named: "clr_themeColor")
    static let shadowColor = UIColor(named: "clr_appShadow")
    static let fontColorGray = UIColor(named: "clr_fontColorGray")
    static let skyblueColor = UIColor(named: "clr_skyblue")
}
