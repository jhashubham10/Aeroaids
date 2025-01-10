//
//  CompanyProfileModel.swift
//  ledure
//
//  Created by Abhay on 26/11/24.
//

import Foundation

// MARK=- Datum
class CompanyProfileModel: NSObject {
    
    var id = 0
    var cardCode  = ""
    var cardName = ""
    var industry = ""
    var cardType = ""
    var website = ""
    var emailAddress: String? = ""
    var phone1: String? = ""
    var discountPercent = ""
    var currency = ""
    var intrestRatePercent = ""
    var commissionPercent = ""
    var notes = ""
    
    var payTermsGrpCode = "[PayTermsGrpCode]()"
    var creditLimit = ""
    var creditLimitLeft = ""
    var attachmentEntry = ""
    
    var salesPersonCode = "[SalesPersonCode]()"
    var contactPerson = ""
    var bpAddresses = [BPAddressModel]()
    var uParentacc = ""
    var uBpgrp = ""
    var uContownr = ""
    var uRating = ""
    var uType = ""
    var uAnlrvn = ""
    var uCurbal = ""
    var uAccnt = ""
    var uInvno = ""
    var uLat = ""
    var uLong = ""
    var createDate = ""
    var createTime = ""
    var updateDate = ""
    var updateTime = ""
    var uLeadid = ""
    var uLeadnm = ""
    var groupType = ""
    var customerType = ""
    var priceCategory = ""
    var paymantMode = ""
    var deliveryMode = ""
    var turnover = ""
    var tcs = ""
    var link = ""
    var beneficiaryName = ""
    var bankName = ""
    var acNumber = ""
    var ifscCode = ""
    var unit = ""
    var freeDelivery = ""
    var createdBy = "[JSONAny]()"
    var createdFromSap = ""
    var currentAccountBalance = ""
    var openDeliveryNotesBalance = ""
    var openOrdersBalance = ""
    var openChecksBalance = ""
    var groupCode = ""
    var uUUTLZone = ""
    var uUUtlDept = ""
    var uUUtlExec = ""
    var uUUtlDirc = ""
    var linkedBusinessPartner = ""
    var uUtlDlrd = ""
    var uUtlSpcl = ""
    var uCisAd = ""
    var dmsActiveStatus = ""
    var groupName = ""
    var unitName = ""
    var contactEmployees = "[ContactEmployee]()"
    
    static func companyProfile(responseArray : [[String: Any]]) -> [CompanyProfileModel]
    {
        var resultsArray = [CompanyProfileModel]()
        
        for tempDict in responseArray
        {
            let objTemp = CompanyProfileModel()
            
            
            objTemp.id = tempDict.validatedValue("id", expected: 0 as AnyObject) as! Int
            objTemp.cardCode = tempDict.validatedValue("CardCode", expected: "" as AnyObject) as! String
            objTemp.cardName = tempDict.validatedValue("CardName", expected: "" as AnyObject) as! String
            objTemp.industry = tempDict.validatedValue("Industry", expected: "" as AnyObject)  as! String
            objTemp.cardType = tempDict.validatedValue("cardType", expected: "" as AnyObject) as! String
            objTemp.website = tempDict.validatedValue("website", expected: "" as AnyObject) as! String
            objTemp.emailAddress = tempDict.validatedValue("EmailAddress", expected: "" as AnyObject) as! String
            objTemp.phone1 = tempDict.validatedValue("Phone1", expected: "" as AnyObject) as! String
            objTemp.discountPercent = tempDict.validatedValue("discountPercent", expected: "" as AnyObject) as! String
            objTemp.currency = tempDict.validatedValue("currency", expected: "" as AnyObject) as! String
            objTemp.intrestRatePercent = tempDict.validatedValue("intrestRatePercent", expected: "" as AnyObject) as! String
            objTemp.commissionPercent = tempDict.validatedValue("commissionPercent", expected: "" as AnyObject) as! String
            objTemp.notes = tempDict.validatedValue("notes", expected: "" as AnyObject) as! String
            objTemp.creditLimit = tempDict.validatedValue("creditLimit", expected: "" as AnyObject) as! String
            objTemp.creditLimitLeft = tempDict.validatedValue("creditLimitLeft", expected: "" as AnyObject) as! String
            objTemp.attachmentEntry = tempDict.validatedValue("attachmentEntry", expected: "" as AnyObject) as! String
            objTemp.contactPerson = tempDict.validatedValue("contactPerson", expected: "" as AnyObject) as! String
            objTemp.uParentacc = tempDict.validatedValue("uParentacc", expected: "" as AnyObject) as! String
            objTemp.uBpgrp = tempDict.validatedValue("uBpgrp", expected: "" as AnyObject) as! String
            objTemp.uContownr = tempDict.validatedValue("uContownr", expected: "" as AnyObject) as! String
            objTemp.uRating = tempDict.validatedValue("uRating", expected: "" as AnyObject) as! String
            objTemp.uAnlrvn = tempDict.validatedValue("uAnlrvn", expected: "" as AnyObject) as! String
            objTemp.uCurbal = tempDict.validatedValue("uCurbal", expected: "" as AnyObject) as! String
            objTemp.uAccnt = tempDict.validatedValue("uAccnt", expected: "" as AnyObject) as! String
            objTemp.uInvno = tempDict.validatedValue("uInvno", expected: "" as AnyObject) as! String
            objTemp.uLat = tempDict.validatedValue("uLat", expected: "" as AnyObject) as! String
            objTemp.uLong = tempDict.validatedValue("uLong", expected: "" as AnyObject) as! String
            objTemp.createDate = tempDict.validatedValue("createDate", expected: "" as AnyObject) as! String
            objTemp.createTime = tempDict.validatedValue("createTime", expected: "" as AnyObject) as! String
            objTemp.updateDate = tempDict.validatedValue("updateDate", expected: "" as AnyObject) as! String
            objTemp.updateTime = tempDict.validatedValue("updateTime", expected: "" as AnyObject) as! String
            objTemp.uLeadid = tempDict.validatedValue("uLeadid", expected: "" as AnyObject) as! String
            objTemp.uLeadnm = tempDict.validatedValue("uLeadnm", expected: "" as AnyObject) as! String
            objTemp.groupType = tempDict.validatedValue("groupType", expected: "" as AnyObject) as! String
            objTemp.customerType = tempDict.validatedValue("customerType", expected: "" as AnyObject) as! String
            objTemp.priceCategory = tempDict.validatedValue("priceCategory", expected: "" as AnyObject) as! String
            objTemp.paymantMode = tempDict.validatedValue("paymantMode", expected: "" as AnyObject) as! String
            objTemp.deliveryMode = tempDict.validatedValue("deliveryMode", expected: "" as AnyObject) as! String
            objTemp.turnover = tempDict.validatedValue("turnover", expected: "" as AnyObject) as! String
            objTemp.tcs = tempDict.validatedValue("tcs", expected: "" as AnyObject) as! String
            objTemp.link = tempDict.validatedValue("link", expected: "" as AnyObject) as! String
            objTemp.beneficiaryName = tempDict.validatedValue("beneficiaryName", expected: "" as AnyObject) as! String
            objTemp.bankName = tempDict.validatedValue("bankName", expected: "" as AnyObject) as! String
            objTemp.acNumber = tempDict.validatedValue("acNumber", expected: "" as AnyObject) as! String
            objTemp.ifscCode = tempDict.validatedValue("ifscCode", expected: "" as AnyObject) as! String
            objTemp.unit = tempDict.validatedValue("unit", expected: "" as AnyObject) as! String
            objTemp.freeDelivery = tempDict.validatedValue("freeDelivery", expected: "" as AnyObject) as! String
            objTemp.createdFromSap = tempDict.validatedValue("createdFromSap", expected: "" as AnyObject) as! String
            objTemp.currentAccountBalance = tempDict.validatedValue("currentAccountBalance", expected: "" as AnyObject) as! String
            objTemp.openDeliveryNotesBalance = tempDict.validatedValue("openDeliveryNotesBalance", expected: "" as AnyObject) as! String
            objTemp.openOrdersBalance = tempDict.validatedValue("openOrdersBalance", expected: "" as AnyObject) as! String
            objTemp.openChecksBalance = tempDict.validatedValue("openChecksBalance", expected: "" as AnyObject) as! String
            objTemp.groupCode = tempDict.validatedValue("GroupCode", expected: "" as AnyObject) as! String
            objTemp.uUUTLZone = tempDict.validatedValue("uUUTLZone", expected: "" as AnyObject) as! String
            objTemp.uUUtlDept = tempDict.validatedValue("uUUtlDept", expected: "" as AnyObject) as! String
            objTemp.uUUtlExec = tempDict.validatedValue("uUUtlExec", expected: "" as AnyObject) as! String
            objTemp.uUUtlDirc = tempDict.validatedValue("uUUtlDirc", expected: "" as AnyObject) as! String
            objTemp.linkedBusinessPartner = tempDict.validatedValue("linkedBusinessPartner", expected: "" as AnyObject) as! String
            objTemp.uUtlDlrd = tempDict.validatedValue("uUtlDlrd", expected: "" as AnyObject) as! String
            objTemp.uUtlSpcl = tempDict.validatedValue("uUtlSpcl", expected: "" as AnyObject) as! String
            objTemp.uCisAd = tempDict.validatedValue("uCisAd", expected: "" as AnyObject) as! String
            
            objTemp.dmsActiveStatus = tempDict.validatedValue("dmsActiveStatus", expected: "" as AnyObject) as! String
            objTemp.groupName = tempDict.validatedValue("GroupName", expected: "" as AnyObject) as! String
            objTemp.unitName = tempDict.validatedValue("unitName", expected: "" as AnyObject) as! String
            
            let bp_address_detail = tempDict.validatedValue("BPAddresses", expected: [[:]] as AnyObject) as! [[String:Any]]
            objTemp.bpAddresses = BPAddressModel.bpAddressProfile(responseArray: bp_address_detail)
           
            
            resultsArray.append(objTemp)
        }
        
        
        return resultsArray
        
    }
}
   

// MARK=- BPAddress
class BPAddressModel: Codable {
    var id = 0
    var bpid = ""
    var bpCode = ""
    var addressName = ""
    var street = ""
    var block = ""
    var city = ""
    var state = ""
    var zipCode = ""
    var country = ""
    var addressType = ""
    var rowNum = ""
    var uShptyp = ""
    var uCountry = ""
    var uState = ""
    var district = ""
    var gstin = ""
    var gstType = ""
    var branchName = ""
    var addressName2 = ""
    var addressName3 = ""
    var buildingFloorRoom = ""
    var county = ""
    var phone = ""
    var fax = ""
    var email = ""
    var taxOffice = ""
    var shippingType = ""
    var paymentTerm = ""
    var currentBalance = ""
    var creditLimit = ""
    var lat = ""
    var long = ""
    var status = ""
    var bpAddressDefault = ""
    var createDate = ""
    var createTime = ""
    var updateDate = ""
    var updateTime = ""
    
    static func bpAddressProfile(responseArray : [[String: Any]]) -> [BPAddressModel]
    {
        var resultsArray = [BPAddressModel]()
        
        for tempDict in responseArray
        {
            let objTemp = BPAddressModel()
            
            
            objTemp.id = tempDict.validatedValue("id", expected: 0 as AnyObject) as! Int
            objTemp.bpid = tempDict.validatedValue("BPID", expected: "" as AnyObject) as! String
            objTemp.bpCode = tempDict.validatedValue("BPCode", expected: "" as AnyObject) as! String
            objTemp.addressName = tempDict.validatedValue("AddressName", expected: "" as AnyObject)  as! String
            objTemp.street = tempDict.validatedValue("Street", expected: "" as AnyObject) as! String
            objTemp.block = tempDict.validatedValue("Block", expected: "" as AnyObject) as! String
            objTemp.city = tempDict.validatedValue("City", expected: "" as AnyObject) as! String
            objTemp.state = tempDict.validatedValue("State", expected: "" as AnyObject) as! String
            objTemp.zipCode = tempDict.validatedValue("ZipCode", expected: "" as AnyObject) as! String
            objTemp.county = tempDict.validatedValue("Country", expected: "" as AnyObject) as! String
            objTemp.addressType = tempDict.validatedValue("AddressType", expected: "" as AnyObject) as! String
            objTemp.rowNum = tempDict.validatedValue("RowNum", expected: "" as AnyObject) as! String
            objTemp.uShptyp = tempDict.validatedValue("U_SHPTYP", expected: "" as AnyObject) as! String
            objTemp.uCountry = tempDict.validatedValue("U_COUNTRY", expected: "" as AnyObject) as! String
            objTemp.uState = tempDict.validatedValue("U_STATE", expected: "" as AnyObject) as! String
            objTemp.district = tempDict.validatedValue("District", expected: "" as AnyObject) as! String
            objTemp.gstin = tempDict.validatedValue("GSTIN", expected: "" as AnyObject) as! String
            objTemp.gstType = tempDict.validatedValue("GstType", expected: "" as AnyObject) as! String
            objTemp.addressName2 = tempDict.validatedValue("addressName2", expected: "" as AnyObject) as! String
            objTemp.addressName3 = tempDict.validatedValue("addressName3", expected: "" as AnyObject) as! String
            objTemp.buildingFloorRoom = tempDict.validatedValue("buildingFloorRoom", expected: "" as AnyObject) as! String
            objTemp.county = tempDict.validatedValue("county", expected: "" as AnyObject) as! String
            objTemp.phone = tempDict.validatedValue("phone", expected: "" as AnyObject) as! String
            objTemp.fax = tempDict.validatedValue("fax", expected: "" as AnyObject) as! String
            objTemp.email = tempDict.validatedValue("email", expected: "" as AnyObject) as! String
            objTemp.taxOffice = tempDict.validatedValue("taxOffice", expected: "" as AnyObject) as! String
            objTemp.shippingType = tempDict.validatedValue("shippingType", expected: "" as AnyObject) as! String
            objTemp.paymentTerm = tempDict.validatedValue("paymentTerm", expected: "" as AnyObject) as! String
            objTemp.currentBalance = tempDict.validatedValue("currentBalance", expected: "" as AnyObject) as! String
            objTemp.creditLimit = tempDict.validatedValue("creditLimit", expected: "" as AnyObject) as! String
            objTemp.lat = tempDict.validatedValue("lat", expected: "" as AnyObject) as! String
            objTemp.long = tempDict.validatedValue("long", expected: "" as AnyObject) as! String
            objTemp.status = tempDict.validatedValue("status", expected: "" as AnyObject) as! String
            objTemp.bpAddressDefault = tempDict.validatedValue("bpAddressDefault", expected: "" as AnyObject) as! String
            objTemp.createDate = tempDict.validatedValue("createDate", expected: "" as AnyObject) as! String
            objTemp.createTime = tempDict.validatedValue("createTime", expected: "" as AnyObject) as! String
            objTemp.updateDate = tempDict.validatedValue("updateDate", expected: "" as AnyObject) as! String
            objTemp.updateTime = tempDict.validatedValue("updateTime", expected: "" as AnyObject) as! String
            
            
            resultsArray.append(objTemp)
        }
        
        
        return resultsArray
        
    }
    
    
}

// MARK=- ContactEmployee
//    struct ContactEmployee: Codable {
//    let id=Int
//    let firstName, mobilePhone, eMail, internalCode=String
//    let cardCode=String
//
//    enum CodingKeys=String, CodingKey {
//        case id
//        case firstName = "FirstName"
//        case mobilePhone = "MobilePhone"
//        case eMail = "E_Mail"
//        case internalCode = "InternalCode"
//        case cardCode = "CardCode"
//    }
//}
//
//// MARK=- PayTermsGrpCode
//    struct PayTermsGrpCode: Codable {
//    let id=Int
//    let groupNumber, paymentTermsGroupName, numberOfAdditionalDays=String
//
//    enum CodingKeys=String, CodingKey {
//        case id
//        case groupNumber = "GroupNumber"
//        case paymentTermsGroupName = "PaymentTermsGroupName"
//        case numberOfAdditionalDays = "NumberOfAdditionalDays"
//    }
//}
//
//// MARK=- SalesPersonCode
//struct SalesPersonCode: Codable {
//    let id=Int
//    let salesEmployeeCode, salesEmployeeName=String
//
//    enum CodingKeys=String, CodingKey {
//        case id
//        case salesEmployeeCode = "SalesEmployeeCode"
//        case salesEmployeeName = "SalesEmployeeName"
//    }
//}
