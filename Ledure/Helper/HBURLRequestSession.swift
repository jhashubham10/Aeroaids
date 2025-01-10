//
//  HBURLRequestSession.swift
//  BridgeSales
//
//  Created by Vijay on 12/08/21.
//

import Foundation
import UIKit
import Alamofire

class HBURLRequestSession: NSObject {
    
    var header = HTTPHeaders()
    
    // MARK: GernalLogin API -- GET API
    public func GetGernalLoginRequest( params:[String: Any],finished: @escaping (Bool,NSDictionary,CustomServiceError?) -> Void) {
        self.getData( BASEURL.urlGet + ENDPOINT.GeneralLogin + singleton().UserName! + "&DBName=\(singleton().CompanyDB)&Password=\(singleton().Password ?? "")" , method: .get, params: params) { (success, result, error) in
            finished(success,result, error)
        }
    }

    
    // MARK: SalesOpportunitiesCount API -- GET API
    public func GetSalesOpportunitiesCountRequest( params:[String: Any],finished: @escaping (Bool,NSDictionary,CustomServiceError?) -> Void) {
        self.getData(ENDPOINT.SalesOpportunitiesCount , method: .get, params: params) { (success, result, error) in
            finished(success,result, error)
        }
    }
    
    // MARK: Invoice API -- GET API
    public func GetInvoiceRequest( params:[String: Any],finished: @escaping (Bool,NSDictionary,CustomServiceError?) -> Void) {
        self.getData( BASEURL.urlopp + ENDPOINT.Invoice , method: .get, params: params) { (success, result, error) in
            finished(success,result, error)
        }
    }

    // MARK:businesspartnerbranchupdate API -- GET API
    public func getupdateleadsRequest( params:[String: Any],finished: @escaping (Bool,NSDictionary,CustomServiceError?) -> Void) {
        self.postRequestData( BASEURL.urlopp + ENDPOINT.updateleads , method: .post, params: params) { (success, result, error) in
            finished(success,result, error)
        }
    }
        
    
    // MARK: notificationread API -- GET API
    public func getnotificationreadRequest( params:[String: Any],finished: @escaping (Bool,NSDictionary,CustomServiceError?) -> Void) {
        self.postRequestData( BASEURL.urlopp + ENDPOINT.notificationread , method: .post, params: params) { (success, result, error) in
            finished(success,result, error)
        }
    }
    // MARK: OverDueDelivery API -- GET API
    public func GetOverDueDeliveryRequest( params:[String: Any],finished: @escaping (Bool,NSDictionary,CustomServiceError?) -> Void) {
        self.getData( BASEURL.urlGet + ENDPOINT.OverDueDelivery + singleton().CompanyDB , method: .get, params: params) { (success, result, error) in
            finished(success,result, error)
        }
    }
  
    // MARK: leadtype_all API -- GET API
    public func getleadtype_allRequest( params:[String: Any],finished: @escaping (Bool,NSDictionary,CustomServiceError?) -> Void) {
        self.getData( BASEURL.urlopp + ENDPOINT.leadtype_all , method: .get, params: params) { (success, result, error) in
            finished(success,result, error)
        }
    }
    
    // MARK: OpenDelivery API -- GET API
    public func GetOpenDeliveryRequest( params:[String: Any],finished: @escaping (Bool,NSDictionary,CustomServiceError?) -> Void) {
        self.getData( BASEURL.urlGet + ENDPOINT.OpenDelivery + singleton().CompanyDB , method: .get, params: params) { (success, result, error) in
            finished(success,result, error)
        }
    }
    
    // MARK: CloseDelivery API -- GET API
    public func GetCloseDeliveryRequest( params:[String: Any],finished: @escaping (Bool,NSDictionary,CustomServiceError?) -> Void) {
        self.getData( BASEURL.urlGet + ENDPOINT.CloseDelivery + singleton().CompanyDB , method: .get, params: params) { (success, result, error) in
            finished(success,result, error)
        }
    }
    
    // MARK: SlowMovingItem API -- GET API
    public func GetSlowMovingItemRequest( params:[String: Any],finished: @escaping (Bool,NSDictionary,CustomServiceError?) -> Void) {
        self.getData( BASEURL.urlGet + ENDPOINT.SlowMovingItem + singleton().CompanyDB , method: .get, params: params) { (success, result, error) in
            finished(success,result, error)
        }
    }
  
    // MARK: AllMovingItem API -- GET API
    public func GetAllMovingItemRequest( params:[String: Any],finished: @escaping (Bool,NSDictionary,CustomServiceError?) -> Void) {
        self.getData( BASEURL.urlopp + ENDPOINT.inventoryStatus , method: .get, params: params) { (success, result, error) in
            finished(success,result, error)
        }
    }
    
    
    // MARK: MediumMoving API -- GET API
    public func GetMediumMovingRequest( params:[String: Any],finished: @escaping (Bool,NSDictionary,CustomServiceError?) -> Void) {
        self.getData( BASEURL.urlGet + ENDPOINT.MediumMoving + singleton().CompanyDB , method: .get, params: params) { (success, result, error) in
            finished(success,result, error)
        }
    }
    
    // MARK: FastMovingItem API -- GET API
    public func GetFastMovingItemRequest( params:[String: Any],finished: @escaping (Bool,NSDictionary,CustomServiceError?) -> Void) {
        self.getData( BASEURL.urlGet + ENDPOINT.FastMovingItem + singleton().CompanyDB , method: .get, params: params) { (success, result, error) in
            finished(success,result, error)
        }
    }
    
    // MARK: AllInventory API -- GET API
    public func GetAllInventoryRequest( params:[String: Any],finished: @escaping (Bool,NSDictionary,CustomServiceError?) -> Void) {
        self.getData( BASEURL.urlGet + ENDPOINT.AllInventory + singleton().CompanyDB , method: .get, params: params) { (success, result, error) in
            finished(success,result, error)
        }
    }
    
    
    // MARK: Tax API -- GET API
    public func GetTaxRequest( params:[String: Any],finished: @escaping (Bool,NSDictionary,CustomServiceError?) -> Void) {
        self.getData( BASEURL.url + ENDPOINT.Tax , method: .get, params: params) { (success, result, error) in
            finished(success,result, error)
        }
    }
    
  
    
    // MARK: Industries API -- GET API
    public func GetIndustriesRequest( params:[String: Any],finished: @escaping (Bool,NSDictionary,CustomServiceError?) -> Void) {
        self.getData( BASEURL.urlopp + ENDPOINT.Industries , method: .get, params: params) { (success, result, error) in
            finished(success,result, error)
        }
    }
    
    // MARK: PaymentTermsTypes API -- GET API
    public func GetPaymentTermsTypesRequest( params:[String: Any],finished: @escaping (Bool,NSDictionary,CustomServiceError?) -> Void) {
        self.getData( BASEURL.urlopp + ENDPOINT.PaymentTermsTypes , method: .get, params: params) { (success, result, error) in
            finished(success,result, error)
        }
    }
    
    
    // MARK: CustoerwiseTop5Sales API -- GET API
    public func GetCustoerwiseTop5SalesRequest( params:[String: Any],finished: @escaping (Bool,NSDictionary,CustomServiceError?) -> Void) {
        self.getData( BASEURL.urlGet + ENDPOINT.CustoerwiseTop5Sales + singleton().CompanyDB , method: .get, params: params) { (success, result, error) in
            finished(success,result, error)
        }
    }
    
    // MARK: SalesTargetAchived API -- GET API
    public func GetSalesTargetAchivedRequest( params:[String: Any],finished: @escaping (Bool,NSDictionary,CustomServiceError?) -> Void) {
        self.getData( BASEURL.urlGet + ENDPOINT.SalesTargetAchived + singleton().CompanyDB + "&User=\(singleton().UserName!)", method: .get, params: params) { (success, result, error) in
            finished(success,result, error)
        }
    }
    
    // MARK: userprofile API -- GET API
    public func GetuserprofileRequest( params:[String: Any],finished: @escaping (Bool,NSDictionary,CustomServiceError?) -> Void) {
        self.getData( BASEURL.urlGet + ENDPOINT.userprofile + singleton().CompanyDB + "&User=\(singleton().UserName!)", method: .get, params: params) { (success, result, error) in
            finished(success,result, error)
        }
    }
    
  
    // MARK: Get1stLevelHierarchy API -- GET API
    public func Get1stLevelHierarchyRequest( params:[String: Any],finished: @escaping (Bool,NSDictionary,CustomServiceError?) -> Void) {
        self.getData( BASEURL.urlGet + ENDPOINT.Get1stLevelHierarchy + singleton().CompanyDB + "&User=\(singleton().UserName!)", method: .get, params: params) { (success, result, error) in
            finished(success,result, error)
        }
    }
    
    // MARK: BusinessPartnerCode API -- GET API
    public func GetBusinessPartnerCodeRequest( params:[String: Any],finished: @escaping (Bool,NSDictionary,CustomServiceError?) -> Void) {
        self.postRawData( BASEURL.urlopp + ENDPOINT.businesspartneremployee , method: .get, params: params) { (success, result, error) in
            finished(success,result, error)
        }
    }
    
    

    
    // MARK: SalesEmpployeePy API -- GET API
    public func GetSalesEmpployeePyRequest( params:[String: Any],finished: @escaping (Bool,NSDictionary,CustomServiceError?) -> Void) {
        self.getData( BASEURL.urlopp + ENDPOINT.SalesEmpployeePy , method: .get, params: params) { (success, result, error) in
            finished(success,result, error)
        }
    }
    
    
    
    // MARK: StageAll API -- GET API
    public func postStageAllRequest( params:[String: Any],finished: @escaping (Bool,NSDictionary,CustomServiceError?) -> Void) {
        self.postRequestData( BASEURL.urlopp + ENDPOINT.StageAll , method: .post, params: params) { (success, result, error) in
            finished(success,result, error)
        }
    }
    
    // MARK:createStage API -- GET API
    public func PostcreateStageRequest( params:[String: Any],finished: @escaping (Bool,NSDictionary,CustomServiceError?) -> Void) {
        self.postRequestData( BASEURL.urlopp + ENDPOINT.createStage , method: .post, params: params) { (success, result, error) in
            finished(success,result, error)
        }
    }
    
    
    // MARK:PerticularOpportunity API -- GET API
    public func PostParticularOpportunityRequest( params:[String: Any],finished: @escaping (Bool,NSDictionary,CustomServiceError?) -> Void) {
        self.postRequestData( BASEURL.urlopp + ENDPOINT.ParticularOpportunity , method: .post, params: params) { (success, result, error) in
            finished(success,result, error)
        }
    }
    
    // MARK:createopportunity API -- GET API
    public func PostcreateopportunityRequest( params:[String: Any],finished: @escaping (Bool,NSDictionary,CustomServiceError?) -> Void) {
        self.postRawData( BASEURL.urlopp + ENDPOINT.createopportunity , method: .post, params: params) { (success, result, error) in
            finished(success,result, error)
        }
    }
    
   
    
    
    // MARK:empCreate API -- GET API
    public func PostempCreateRequest( params:[String: Any],finished: @escaping (Bool,NSDictionary,CustomServiceError?) -> Void) {
        self.postRequestData( BASEURL.urlopp + ENDPOINT.empCreate , method: .post, params: params) { (success, result, error) in
            finished(success,result, error)
        }
    }
    
    
    // MARK:update_stage API -- GET API
    public func Postupdate_stageRequest( params:[String: Any],finished: @escaping (Bool,NSDictionary,CustomServiceError?) -> Void) {
        self.postRequestData( BASEURL.urlopp + ENDPOINT.update_stage , method: .post, params: params) { (success, result, error) in
            finished(success,result, error)
        }
    }
    
    public func PostopportunityUpdateRequest( params:[String: Any],finished: @escaping (Bool,NSDictionary,CustomServiceError?) -> Void) {
        self.postRawData( BASEURL.urlopp + ENDPOINT.opportunityUpdate , method: .post, params: params) { (success, result, error) in
            finished(success,result, error)
        }
    }
    
    
    // MARK:allOpportunity API -- GET API
    public func PostallOpportunityRequest( params:[String: Any],finished: @escaping (Bool,NSDictionary,CustomServiceError?) -> Void) {
//        self.getData( BASEURL.urlopp + ENDPOINT.allOpportunity , method: .get, params: params) { (success, result, error) in
//            finished(success,result, error)
//        }
        self.postRequestData( BASEURL.urlopp + ENDPOINT.oppAllFilter , method: .post, params: params) { (success, result, error) in
            finished(success,result, error)
        }
    }
    

    // MARK:AllEvent API -- GET API
    public func getAllEventRequest( params:[String: Any],finished: @escaping (Bool,NSDictionary,CustomServiceError?) -> Void) {
        self.postRawData( BASEURL.urlopp + ENDPOINT.AllEvent , method: .post, params: params) { (success, result, error) in
            finished(success,result, error)
        }
    }
    
    // MARK:AllEvent API -- GET API
    public func getAllEventRequestCal( params:[String: Any],finished: @escaping (Bool,NSDictionary,CustomServiceError?) -> Void) {
        self.postRawData( BASEURL.urlopp + ENDPOINT.activityall_filter , method: .post, params: params) { (success, result, error) in
            finished(success,result, error)
        }
    }
    
    
    // MARK:allbusinesspartner API -- GET API
    public func PostallbusinesspartnerRequest( params:[String: Any],finished: @escaping (Bool,NSDictionary,CustomServiceError?) -> Void) {
        self.getData( BASEURL.urlopp + ENDPOINT.allbusinesspartner , method: .get, params: params) { (success, result, error) in
            finished(success,result, error)
        }
    }
    
    // MARK:allbusinesspartner API -- GET API
    public func getListofAllCampaigns( params:[String: Any],finished: @escaping (Bool,NSDictionary,CustomServiceError?) -> Void) {
        self.getData( BASEURL.urlopp + ENDPOINT.allCampaignsList , method: .get, params: params) { (success, result, error) in
            finished(success,result, error)
        }
    }
    
    // MARK:activityCreate API -- GET API
    public func PostactivityCreateRequest( params:[String: Any],finished: @escaping (Bool,NSDictionary,CustomServiceError?) -> Void) {
        self.postRawData( BASEURL.urlopp + ENDPOINT.activityCreate , method: .get, params: params) { (success, result, error) in
            finished(success,result, error)
        }
    }
    
    // MARK:leadAll API -- GET API
    public func PostleadAllRequest( params:[String: Any],finished: @escaping (Bool,NSDictionary,CustomServiceError?) -> Void) {
        self.postRequestData( BASEURL.urlopp + ENDPOINT.leadAll , method: .post, params: params) { (success, result, error) in
            finished(success,result, error)
        }
    }
    
    // MARK:leadAll API -- GET API
    public func getAllTypesRequest( params:[String: Any],finished: @escaping (Bool,NSDictionary,CustomServiceError?) -> Void) {
        self.getData( BASEURL.urlopp + ENDPOINT.allTypeList , method: .get, params: params) { (success, result, error) in
            finished(success,result, error)
        }
    }
    
    
    public func PostOppCompleteRequest( params:[String: Any],finished: @escaping (Bool,NSDictionary,CustomServiceError?) -> Void) {
        self.postRawData( BASEURL.urlopp + ENDPOINT.OppComplete , method: .get, params: params) { (success, result, error) in
            finished(success,result, error)
        }
    }
    
    // MARK:UpdateActivity API -- GET API
    public func getUpdateActivityRequest( params:[String: Any],finished: @escaping (Bool,NSDictionary,CustomServiceError?) -> Void) {
        self.postRawData( BASEURL.urlopp + ENDPOINT.UpdateActivity , method: .post, params: params) { (success, result, error) in
            finished(success,result, error)
        }
    }
    
    
    // MARK:UpdateActivity API -- GET API
    public func getDeleteActivityRequest( params:[String: Any],finished: @escaping (Bool,NSDictionary,CustomServiceError?) -> Void) {
        self.postRawData( BASEURL.urlopp + ENDPOINT.DeleteActivity , method: .post, params: params) { (success, result, error) in
            finished(success,result, error)
        }
    }
    
    // MARK:UpdateActivity API -- GET API
    public func APILogin( params:[String: Any],finished: @escaping (Bool,NSDictionary,CustomServiceError?) -> Void) {
        self.postRequestData( BASEURL.urlopp + ENDPOINT.APILogin , method: .post, params: params) { (success, result, error) in
            finished(success,result, error)
        }
    }
    
    // MARK:chatter_all API -- GET API
    public func getchatter_allRequest( params:[String: Any],finished: @escaping (Bool,NSDictionary,CustomServiceError?) -> Void) {
        self.postRawData( BASEURL.urlopp + ENDPOINT.chatter_all , method: .post, params: params) { (success, result, error) in
            finished(success,result, error)
        }
    }
    
    // MARK:chatter API -- GET API
    public func getchatterRequest( params:[String: Any],finished: @escaping (Bool,NSDictionary,CustomServiceError?) -> Void) {
        self.postRawData( BASEURL.urlopp + ENDPOINT.chatter , method: .post, params: params) { (success, result, error) in
            finished(success,result, error)
        }
    }
    
    // MARK:oppAllFilter API -- GET API
    public func getoppAllFilterRequest( params:[String: Any],finished: @escaping (Bool,NSDictionary,CustomServiceError?) -> Void) {
        self.postRawData( BASEURL.urlopp + ENDPOINT.oppAllFilter , method: .post, params: params) { (success, result, error) in
            finished(success,result, error)
        }
    }
    
    // MARK:opportunityfav API -- GET API
    public func getopportunityfavRequest( params:[String: Any],finished: @escaping (Bool,NSDictionary,CustomServiceError?) -> Void) {
        self.postRawData( BASEURL.urlopp + ENDPOINT.opportunityfav , method: .post, params: params) { (success, result, error) in
            finished(success,result, error)
        }
    }
    
    // MARK:stage_detail API -- GET API
    public func getstage_detailRequest( params:[String: Any],finished: @escaping (Bool,NSDictionary,CustomServiceError?) -> Void) {
        self.postRawData( BASEURL.urlopp + ENDPOINT.stage_detail , method: .post, params: params) { (success, result, error) in
            finished(success,result, error)
        }
    }
    
    // MARK:oppnameList API -- GET API
    public func getoppnameListRequest( params:[String: Any],finished: @escaping (Bool,NSDictionary,CustomServiceError?) -> Void) {
        self.getData( BASEURL.urlopp + ENDPOINT.oppnameList , method: .get, params: params) { (success, result, error) in
            finished(success,result, error)
        }
    }
    
    // MARK:businesspartnerAll API -- GET API
    public func getbusinesspartnerAllRequest( params:[String: Any],finished: @escaping (Bool,NSDictionary,CustomServiceError?) -> Void) {
        self.getData( BASEURL.urlopp + ENDPOINT.allbusinesspartner , method: .get, params: params) { (success, result, error) in
            finished(success,result, error)
        }
    }
    
    // MARK:ADD CustomerList API -- GET API
    public func PostbusinesspartnercreateRequest( params:[String: Any],finished: @escaping (Bool,NSDictionary,CustomServiceError?) -> Void) {
        self.postRawData( BASEURL.urlopp + ENDPOINT.businesspartnercreate , method: .post, params: params) { (success, result, error) in
            finished(success,result, error)
        }
    }
    
    
    // MARK:businesspartnerupdate  API -- GET API
    public func PostbusinesspartnerupdateCustomerListRequest( params:[String: Any],finished: @escaping (Bool,NSDictionary,CustomServiceError?) -> Void) {
        self.postRawData( BASEURL.urlopp + ENDPOINT.businesspartnerupdate , method: .post, params: params) { (success, result, error) in
            finished(success,result, error)
        }
    }
//    GetBusinessPartnerCodeRequest
    // MARK: BusinessPartnerCode API -- GET API
    public func GetbusinesspartneremployeeRequest( params:[String: Any],finished: @escaping (Bool,NSDictionary,CustomServiceError?) -> Void) {
        self.postRawData( BASEURL.urlopp + ENDPOINT.businesspartneremployee , method: .post, params: params) { (success, result, error) in
            finished(success,result, error)
        }
    }
    
    // MARK: ADD NEW CONTACT API -- GET API
    public func PostbusinesspartneremployeecreateRequest( params:[String: Any],finished: @escaping (Bool,NSDictionary,CustomServiceError?) -> Void) {
        self.postRawData( BASEURL.urlopp + ENDPOINT.businesspartneremployeecreate, method: .post, params: params) { (success, result, error) in
            finished(success,result, error)
        }
    }
    
    // MARK: Departments API -- GET API
    public func GetDepartmentsRequest( params:[String: Any],finished: @escaping (Bool,NSDictionary,CustomServiceError?) -> Void) {
        self.getData( BASEURL.urlopp + ENDPOINT.Departments , method: .get, params: params) { (success, result, error) in
            finished(success,result, error)
        }
    }
    
    // MARK: EmployeePosition API -- GET API
    public func GetEmployeePositionRequest( params:[String: Any],finished: @escaping (Bool,NSDictionary,CustomServiceError?) -> Void) {
        self.getData( BASEURL.urlopp + ENDPOINT.EmployeePosition , method: .get, params: params) { (success, result, error) in
            finished(success,result, error)
        }
    }
    
    
    // MARK:employeeall_filter API -- GET API
    public func getemployeeall_filterRequest( params:[String: Any],finished: @escaping (Bool,NSDictionary,CustomServiceError?) -> Void) {
        self.postRequestData( BASEURL.urlopp + ENDPOINT.employeeall_filter , method: .post, params: params) { (success, result, error) in
            finished(success,result, error)
        }
    }
    
    // MARK:businesspartneremployeeone API -- GET API
    public func getbusinesspartneremployeeoneRequest( params:[String: Any],finished: @escaping (Bool,NSDictionary,CustomServiceError?) -> Void) {
        self.postRequestData( BASEURL.urlopp + ENDPOINT.businesspartneremployeeone , method: .post, params: params) { (success, result, error) in
            finished(success,result, error)
        }
    }
    
    // MARK:businesspartnerbranchall API -- GET API
    public func getbusinesspartnerbranchallRequest( params:[String: Any],finished: @escaping (Bool,NSDictionary,CustomServiceError?) -> Void) {
        self.postRequestData( BASEURL.urlopp + ENDPOINT.businesspartnerbranchall , method: .post, params: params) { (success, result, error) in
            finished(success,result, error)
        }
    }
    
    
    // MARK:notificationall API -- GET API
    public func getnotificationallRequest( params:[String: Any],finished: @escaping (Bool,NSDictionary,CustomServiceError?) -> Void) {
        self.postRequestData( BASEURL.urlopp + ENDPOINT.notificationall , method: .post, params: params) { (success, result, error) in
            finished(success,result, error)
        }
    }
    
    
    
//    // MARK:countriesall API -- GET API
//    public func getcountriesallRequest( params:[String: Any],finished: @escaping (Bool,NSDictionary,CustomServiceError?) -> Void) {
//        self.postRequestData( BASEURL.urlopp + ENDPOINT.countriesall , method: .post, params: params) { (success, result, error) in
//            finished(success,result, error)
//        }
//    }
    
    // MARK: Country API -- GET API
    public func getcountriesallRequest( params:[String: Any],finished: @escaping (Bool,NSDictionary,CustomServiceError?) -> Void) {
        self.getData( BASEURL.urlopp + ENDPOINT.countriesall , method: .get, params: params) { (success, result, error) in
            finished(success,result, error)
        }
    }
    
    // MARK:Statesall API -- GET API
    public func getStatesallRequest( params:[String: Any],finished: @escaping (Bool,NSDictionary,CustomServiceError?) -> Void) {
        self.postRequestData( BASEURL.urlopp + ENDPOINT.Statesall , method: .post, params: params) { (success, result, error) in
            finished(success,result, error)
        }
    }
    
    // MARK:businesspartnerbranchone API -- GET API
    public func getbusinesspartnerbranchoneRequest( params:[String: Any],finished: @escaping (Bool,NSDictionary,CustomServiceError?) -> Void) {
        self.postRequestData( BASEURL.urlopp + ENDPOINT.businesspartnerbranchone , method: .post, params: params) { (success, result, error) in
            finished(success,result, error)
        }
    }
    
    // MARK:businesspartnerbranchcreate API -- GET API
    public func getbusinesspartnerbranchcreateRequest( params:[String: Any],finished: @escaping (Bool,NSDictionary,CustomServiceError?) -> Void) {
        self.postRequestData( BASEURL.urlopp + ENDPOINT.businesspartnerbranchcreate , method: .post, params: params) { (success, result, error) in
            finished(success,result, error)
        }
    }
    
    // MARK:businesspartnerbranchupdate API -- GET API
    public func getbusinesspartnerbranchupdateRequest( params:[String: Any],finished: @escaping (Bool,NSDictionary,CustomServiceError?) -> Void) {
        self.postRequestData( BASEURL.urlopp + ENDPOINT.businesspartnerbranchupdate , method: .post, params: params) { (success, result, error) in
            finished(success,result, error)
        }
    }
    
    // MARK:activitymaps API -- GET API
    public func getactivitymapsRequest( params:[String: Any],finished: @escaping (Bool,NSDictionary,CustomServiceError?) -> Void) {
//        self.postRequestData( WEBSERVICES_BASE_URL + API_background_Location , method: .post, params: params) { (success, result, error) in
//            finished(success,result, error)
//        }
//        self.getData(WEBSERVICES_BASE_URL + API_background_Location, method: .post, params: params) { success, result, error in
//            finished(success,result, error)
//        }
        self.postRawData(WEBSERVICES_BASE_URL + API_background_Location, method: .post, params: params) { success, result, error in
            finished(success,result, error)
        }
    }
    
    
    // MARK: quotationall API -- GET API
    public func getquotationallRequest( params:[String: Any],finished: @escaping (Bool,NSDictionary,CustomServiceError?) -> Void) {
        self.postRequestData( BASEURL.urlopp + ENDPOINT.quotationall , method: .post, params: params) { (success, result, error) in
            finished(success,result, error)
        }
    }
    
    // MARK:quotationcreate API -- GET API
    public func getquotationcreateRequest( params:[String: Any],finished: @escaping (Bool,NSDictionary,CustomServiceError?) -> Void) {
        self.postRawData( BASEURL.urlopp + ENDPOINT.quotationcreate , method: .post, params: params) { (success, result, error) in
            finished(success,result, error)
        }
    }
    
    // MARK:quotationupdate API -- GET API
    public func getquotationupdateRequest( params:[String: Any],finished: @escaping (Bool,NSDictionary,CustomServiceError?) -> Void) {
        self.postRawData( BASEURL.urlopp + ENDPOINT.quotationupdate , method: .post, params: params) { (success, result, error) in
            finished(success,result, error)
        }
    }
    
    // MARK:quotationfav API -- GET API
    public func getquotationfavRequest( params:[String: Any],finished: @escaping (Bool,NSDictionary,CustomServiceError?) -> Void) {
        self.postRawData( BASEURL.urlopp + ENDPOINT.quotationfav , method: .post, params: params) { (success, result, error) in
            finished(success,result, error)
        }
    }
    
    // MARK: itemall API -- GET API
    public func getitemallRequest( params:[String: Any],finished: @escaping (Bool,NSDictionary,CustomServiceError?) -> Void) {
//        self.getData( BASEURL.urlopp + ENDPOINT.itemall , method: .get, params: params) { (success, result, error) in
//            finished(success,result, error)
//        }
        self.postRequestData( BASEURL.urlopp + ENDPOINT.itemall , method: .post, params: params) { (success, result, error) in
            finished(success,result, error)
        }
    }
    
    // MARK: orderall API -- GET API
    public func getorderallRequest( params:[String: Any],finished: @escaping (Bool,NSDictionary,CustomServiceError?) -> Void) {
        self.postRequestData( BASEURL.urlopp + ENDPOINT.orderall_filter , method: .post, params: params) { (success, result, error) in
            finished(success,result, error)
        }
    }
    
    
    // MARK: All Expenses API -- GET API
    public func getAllExpensesList( params:[String: Any],finished: @escaping (Bool,NSDictionary,CustomServiceError?) -> Void) {
        self.getData( BASEURL.urlopp + ENDPOINT.allExpenses , method: .get, params: params) { (success, result, error) in
            finished(success,result, error)
        }
    }
    
    // MARK: All PAyments API -- GET API
    public func getAllPAymentsList( params:[String: Any],finished: @escaping (Bool,NSDictionary,CustomServiceError?) -> Void) {
        self.getData( BASEURL.urlopp + ENDPOINT.allPayments , method: .get, params: params) { (success, result, error) in
            finished(success,result, error)
        }
    }
    
    // MARK:ADD ordercreate API -- GET API
       public func PostordercreateRequest( params:[String: Any],finished: @escaping (Bool,NSDictionary,CustomServiceError?) -> Void) {
           self.postRawData( BASEURL.urlopp + ENDPOINT.ordercreate , method: .post, params: params) { (success, result, error) in
               finished(success,result, error)
           }
       }
    
    // MARK:ADD orderupdate API -- GET API
       public func PostorderupdateRequest( params:[String: Any],finished: @escaping (Bool,NSDictionary,CustomServiceError?) -> Void) {
           self.postRawData( BASEURL.urlopp + ENDPOINT.orderupdate , method: .post, params: params) { (success, result, error) in
               finished(success,result, error)
           }
       }
    
    
    
    
    // MARK: employeedashboard API -- GET API
    public func getemployeedashboardRequest( params:[String: Any],finished: @escaping (Bool,NSDictionary,CustomServiceError?) -> Void) {
        self.postRequestData( BASEURL.urlopp + ENDPOINT.employeedashboard , method: .post, params: params) { (success, result, error) in
            finished(success,result, error)
        }
    }
    
    
    // MARK: employeeInvoice_counter API -- GET API
    public func getemployeeInvoice_counterRequest( params:[String: Any],finished: @escaping (Bool,NSDictionary,CustomServiceError?) -> Void) {
        self.postRequestData( BASEURL.urlopp + ENDPOINT.employeeInvoice_counter , method: .post, params: params) { (success, result, error) in
            finished(success,result, error)
        }
    }
    
    
    // MARK: businesspartnerone API -- GET API
    public func getbusinesspartneroneRequest( params:[String: Any],finished: @escaping (Bool,NSDictionary,CustomServiceError?) -> Void) {
        self.postRequestData( BASEURL.urlopp + ENDPOINT.businesspartnerone , method: .post, params: params) { (success, result, error) in
            finished(success,result, error)
        }
    }
    
    
    
    
    // MARK: employeeanalytics API -- GET API
    public func getemployeeanalyticsRequest( params:[String: Any],finished: @escaping (Bool,NSDictionary,CustomServiceError?) -> Void) {
        self.postRequestData( BASEURL.urlopp + ENDPOINT.employeeanalytics , method: .post, params: params) { (success, result, error) in
            finished(success,result, error)
        }
    }
    
    // MARK: employeeanalytics API -- GET API
//    public func getemployeetop5bpRequest( params:[String: Any],finished: @escaping (Bool,NSDictionary,CustomServiceError?) -> Void) {
//        self.getData( BASEURL.urlopp + ENDPOINT.employeetop5bp , method: .get, params: params) { (success, result, error) in
//            finished(success,result, error)
//        }
//    }
    
    // MARK: employeeanalytics API -- GET API
    public func getemployeetop5bpRequest( params:[String: Any],finished: @escaping (Bool,NSDictionary,CustomServiceError?) -> Void) {
        self.postRequestData( BASEURL.urlopp + ENDPOINT.employeetop5bp , method: .post, params: params) { (success, result, error) in
            finished(success,result, error)
        }
    }
    
    // MARK: employeeanalytics API -- GET API
//    public func getemployeetop5itembyamountRequest( params:[String: Any],finished: @escaping (Bool,NSDictionary,CustomServiceError?) -> Void) {
//        self.getData( BASEURL.urlopp + ENDPOINT.employeetop5itembyamount , method: .get, params: params) { (success, result, error) in
//            finished(success,result, error)
//        }
//    }
    
    // MARK: employeeanalytics API -- GET API
    public func getemployeetop5itembyamountRequest( params:[String: Any],finished: @escaping (Bool,NSDictionary,CustomServiceError?) -> Void) {
        self.postRequestData( BASEURL.urlopp + ENDPOINT.employeetop5itembyamount , method: .post, params: params) { (success, result, error) in
            finished(success,result, error)
        }
    }
    
    // MARK: orderdelivery API -- GET API
    public func getorderdeliveryRequest( params:[String: Any],finished: @escaping (Bool,NSDictionary,CustomServiceError?) -> Void) {
        self.postRequestData( BASEURL.urlopp + ENDPOINT.orderdelivery , method: .post, params: params) { (success, result, error) in
            finished(success,result, error)
        }
    }
    
    
    // MARK: activitystatus API -- GET API
    public func getactivitystatusRequest( params:[String: Any],finished: @escaping (Bool,NSDictionary,CustomServiceError?) -> Void) {
        self.postRequestData( BASEURL.urlopp + ENDPOINT.activitystatus , method: .post, params: params) { (success, result, error) in
            finished(success,result, error)
        }
    }
    
    // MARK:chatter API -- GET API
    public func getleadchatterRequest( params:[String: Any],finished: @escaping (Bool,NSDictionary,CustomServiceError?) -> Void) {
        self.postRawData( BASEURL.urlopp + ENDPOINT.leadchatter , method: .post, params: params) { (success, result, error) in
            finished(success,result, error)
        }
    }
    
    // MARK:chatter_all API -- GET API
    public func getleadchatter_allRequest( params:[String: Any],finished: @escaping (Bool,NSDictionary,CustomServiceError?) -> Void) {
        self.postRawData( BASEURL.urlopp + ENDPOINT.leadchatter_all , method: .post, params: params) { (success, result, error) in
            finished(success,result, error)
        }
    }
    
    
    // MARK: activityfollowup API -- GET API
    public func getactivityfollowupRequest( params:[String: Any],finished: @escaping (Bool,NSDictionary,CustomServiceError?) -> Void) {
        self.postRequestData( BASEURL.urlopp + ENDPOINT.activityfollowup , method: .post, params: params) { (success, result, error) in
            finished(success,result, error)
        }
    }
    
    // MARK: category API -- GET API
    public func getcategoryRequest( params:[String: Any],finished: @escaping (Bool,NSDictionary,CustomServiceError?) -> Void) {
        self.getData( BASEURL.urlopp + ENDPOINT.category , method: .get, params: params) { (success, result, error) in
            finished(success,result, error)
        }
    }
    
    
    // MARK: category API -- GET API
    public func getsource_allRequest( params:[String: Any],finished: @escaping (Bool,NSDictionary,CustomServiceError?) -> Void) {
        self.getData( BASEURL.urlopp + ENDPOINT.source_all , method: .get, params: params) { (success, result, error) in
            finished(success,result, error)
        }
    }
    
    
    
    //MARK:-Requestfunction
    private  func postRequestData(_ requestURL: URLConvertible, method: HTTPMethod, params: Parameters, _ completionBlock: ((Bool, NSDictionary, CustomServiceError?) -> Void)!) {
        print("\n")
        print("PARAMS:----->  \(params)")
        
        if !singleton().isConnectedToNetwork() {
            let customErr = CustomServiceError.init(localizedTitle: "Connection Error!", localizedDescription: AppMessage.ConnectionErrorMsg, code: 402)
            completionBlock(false, [:], customErr)
            return
        }
        
//        if let dic = singleton().getFromUserDefaults(withKey: "AuthrizationToken") as? String{
//            self.header = [ "Authorization" : "Bearer " + dic]
//        }else{
//            self.header = [  "Content-Type": "x-www-form-urlencoded"]
//        }
        let tokenData = UserDefaults.standard.string(forKey: "tokenData")
        
        if let dic = tokenData{
         //   self.header = [ "Authorization" : "Token " + dic]
        }
        
        AF.upload(multipartFormData: { (multipartFormData) in
            for (key, value) in params {
                print("\(key)\n\(value)")
              
                if key == "" {
                    multipartFormData.append((value as! UIImage).jpegData(compressionQuality: 0.5)! , withName: key, fileName: "\(singleton().getCurrentTimeStamp()!)UploadImg.jpeg", mimeType: "image/jpeg")
                }
                else{
                    multipartFormData.append((value as AnyObject).data(using: String.Encoding.utf8.rawValue)!, withName: key)
                }
            }
        },
        to:requestURL , headers: self.header)
        { (result) in
//            switch result {
//            case .success():
//                
//                upload.uploadProgress(closure: { (Progress) in
//                })
//                
//                upload.responseJSON { response in
//                    print("URL:----->  \(response.request!)")
//                    let JSONData = String(data: response.data!,
//                                          encoding: .ascii)
//                    print("JSON Response:-----> \(JSONData!)")
//                    if let JSON:NSDictionary = response.result.value as? NSDictionary {
//                        //print("JSON:-----> \(JSON)")
//                        if let responseCode = JSON.object(forKey: "status") as? Int {
//                            if responseCode == 200{
//                                if completionBlock != nil {
//                                    completionBlock(true, JSON,response.error as? CustomServiceError)
//                                }
//                            }
//                            else{
//                                if completionBlock != nil {
//                                    let customErr = CustomServiceError.init(localizedTitle:"No Data", localizedDescription: AppMessage.NoDataMsg, code: 200)
//                                    completionBlock(false, JSON,customErr)
//                                }
//                            }
//                        }
//                        
//                    }
//                    else{
//                        if completionBlock != nil {
//                            let customErr = CustomServiceError.init(localizedTitle: "Server Problem", localizedDescription:AppMessage.ServerErrorMsg, code: 401)
//                            completionBlock(false, [:],customErr)
//                        }
//                    }
//                }
//                
//                
//            case.failure(let encodingError):
//                print(encodingError)
//                if completionBlock != nil {
//                    let customErr = CustomServiceError.init(localizedTitle: "Failure", localizedDescription:AppMessage.FailureMsg, code: 403)
//                    completionBlock(false, [:],customErr)
//                }
//            }
        }
    }
    
    
    func getData(_ requestURL: URLConvertible, method: HTTPMethod, params: Parameters,finished: @escaping (Bool,NSDictionary, CustomServiceError?) -> Void){
        
        if !singleton().isConnectedToNetwork() {
            let customErr = CustomServiceError.init(localizedTitle: "Connection Error!", localizedDescription: "No Internet Connection", code: 0)
            finished(false,[:], customErr)
            return
        }
        
        
//        if let dic = singleton().getFromUserDefaults(withKey: "TOKENINFO") as? NSDictionary{
//            let token = dic.object(forKey: "access_token") as! String
//            let token_type = dic.object(forKey: "token_type") as! String
//            self.header = [ "Authorization" : "Bearer" + " " + token
//                            ]
//        }
        
        let tokenData = UserDefaults.standard.string(forKey: "tokenData")
        
        if let dic = tokenData{
          //  self.header = [ "Authorization" : "Token " + dic]
        }
        
        AF.request(requestURL, method: .get, encoding: URLEncoding.httpBody , headers: self.header)
            .responseJSON { response in
                switch response.result{
                case .success(let json):
                    print(json)
                    print("URL:----->  \(response.request!)")
                    let JSONData = String(data: response.data!,
                                          encoding: .ascii)
                    print("JSON Response:-----> \(JSONData!)")
                    if let JsonDic:NSDictionary = response as? NSDictionary {
                        if response.response?.statusCode == 200{
                            finished(true,JsonDic,response.error as? CustomServiceError)
                        }else{
                            let customErr = CustomServiceError.init(localizedTitle: "Error!", localizedDescription:response.error?.localizedDescription ?? "", code: 301)
                            finished(false,[:],customErr)
                        }
                    }
                    
                case .failure( _):
                    let customErr = CustomServiceError.init(localizedTitle: "Error!", localizedDescription:response.error?.localizedDescription ?? "", code: 500)
                    finished(false,[:],customErr)
                }
            }
    }
    
    
   
    
    /// raw data
    func postRawData(_ requestURL: URLConvertible, method: HTTPMethod, params: Parameters,finished: @escaping (Bool,NSDictionary, CustomServiceError?) -> Void){
        
        if !singleton().isConnectedToNetwork() {
            let customErr = CustomServiceError.init(localizedTitle: "Connection Error!", localizedDescription: "No Internet Connection", code: 0)
            finished(false,[:], customErr)
            return
        }
        print("\n")
        print("PARAMS:----->  \(params)")
        
//        if let dic = singleton().getFromUserDefaults(withKey: "TOKENINFO") as? NSDictionary{
//            let token = dic.object(forKey: "access_token") as! String
//            let token_type = dic.object(forKey: "token_type") as! String
//            self.header = [ "Authorization" : "Bearer" + " " + token
//                            ]
//        }
        
        let tokenData = UserDefaults.standard.string(forKey: "tokenData")
        if let dic = tokenData{
           // self.header = [ "Authorization" : "Token " + dic]
        }
        
        AF.request(requestURL, method: .post, parameters: params, encoding: JSONEncoding.default, headers:  nil).responseJSON { (response) in
            print("URL:----->  \(response.request!)")
            guard let resposneData = response.data else {
                return
            }
            let JSONData = String(data: resposneData,
                                  encoding: .ascii)
            print("JSON Response:-----> \(JSONData!)")
          switch response.result {
          case .success(_):
        //  if response.result.isSuccess {
                if let JsonDic:NSDictionary = response as? NSDictionary {
                    if response.response?.statusCode == 200 || response.response?.statusCode == 204{
                        finished(true,JsonDic,response.error as? CustomServiceError)
                    }
                    else{
                        let customErr = CustomServiceError.init(localizedTitle: "Error!", localizedDescription:response.error?.localizedDescription ?? "", code: 400)
                        finished(false,[:],customErr)
                    }
                }
            
          case .failure(let error):
      //      if response.result.isFailure {
                let customErr = CustomServiceError.init(localizedTitle: "Error!", localizedDescription:response.error!.localizedDescription, code: 500)
                finished(false,[:],customErr)
            }
        }
    }
    
    func postRawDatawithHeader(_ requestURL: URLConvertible, method: HTTPMethod, params: Parameters,finished: @escaping (Bool,NSDictionary, CustomServiceError?) -> Void){
        
        if !singleton().isConnectedToNetwork() {
            let customErr = CustomServiceError.init(localizedTitle: "Connection Error!", localizedDescription: "No Internet Connection", code: 0)
            finished(false,[:], customErr)
            return
        }
        print("\n")
        print("PARAMS:----->  \(params)")
        
        if let dic = singleton().getFromUserDefaults(withKey: "RESPONCE") as? NSDictionary{
            let token = dic.object(forKey: "access_token") as! String
            self.header = [ "Authorization" : "Bearer " + token]
        }else{
            self.header = [  "Content-Type": "x-www-form-urlencoded"]
        }
        
       
        AF.request(requestURL, method: .post, parameters: params, encoding: URLEncoding.httpBody, headers: self.header).responseJSON { (response) in
            print("URL:----->  \(response.request!)")
            let JSONData = String(data: response.data!,
                                  encoding: .ascii)
            print("JSON Response:-----> \(JSONData!)")
            switch response.result {
                
            case .success(_):
            //if response.isSuccess {
                if let JsonDic:NSDictionary = response as? NSDictionary {
                    if response.response?.statusCode == 200{
                        finished(true,JsonDic,response.error as? CustomServiceError)
                    }
                    else{
                        let customErr = CustomServiceError.init(localizedTitle: "Error!", localizedDescription:response.error?.localizedDescription ?? "", code: 400)
                        finished(false,[:],customErr)
                    }
                }
         //   }
        case .failure(_):
           // if response.result.isFailure {
                let customErr = CustomServiceError.init(localizedTitle: "Error!", localizedDescription:response.error!.localizedDescription, code: 500)
                finished(false,[:],customErr)
            }
        }
    }
    
    
    
    /// PATCH raw data
//    func PatchRawData(_ requestURL: URLConvertible, method: HTTPMethod, params: Parameters,finished: @escaping (Bool,NSDictionary, CustomServiceError?) -> Void){
//        
//        if !singleton().isConnectedToNetwork() {
//            let customErr = CustomServiceError.init(localizedTitle: "Connection Error!", localizedDescription: "No Internet Connection", code: 0)
//            finished(false,[:], customErr)
//            return
//        }
//        print("\n")
//        print("PARAMS:----->  \(params)")
//        
//        Alamofire.request(requestURL, method: .patch, parameters: params, encoding: CustomPATCHEncoding(), headers: self.header).responseJSON { (response) in
//            print("URL:----->  \(response.request!)")
//            let JSONData = String(data: response.data!,
//                                  encoding: .ascii)
//            print("JSON Response:-----> \(JSONData!)")
//            switch response.result {
//                
//            case .success():
//           // if response.result.isSuccess {
//                    if response.response?.statusCode == 204{
//                        finished(true,[:],response.result.error as? CustomServiceError)
//                    }
//                    else{
//                        let customErr = CustomServiceError.init(localizedTitle: "Error!", localizedDescription:response.result.error?.localizedDescription ?? "", code: 400)
//                        finished(false,[:],customErr)
//                    }
//          //  }
//            case .failure(let error):
//        //    if response.result.isFailure {
//                let customErr = CustomServiceError.init(localizedTitle: "Error!", localizedDescription:response.result.error!.localizedDescription, code: 500)
//                finished(false,[:],customErr)
//            }
//        }
//    }
    
}





struct CustomPATCHEncoding: ParameterEncoding {
    func encode(_ urlRequest: URLRequestConvertible, with parameters: Parameters?) throws -> URLRequest {
        let mutableRequest = try! URLEncoding().encode(urlRequest, with: parameters) as? NSMutableURLRequest

        do {
            let jsonData = try JSONSerialization.data(withJSONObject: parameters!, options: .prettyPrinted)
            mutableRequest?.httpBody = jsonData
        } catch {
            print(error.localizedDescription)
        }

        return mutableRequest! as URLRequest
    }
}

//<UIImage: 0x283dd12d0>, {0, 0}
