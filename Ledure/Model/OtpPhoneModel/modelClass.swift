//
//  modelClass.swift
//  StormStreetProject
//
//  Created by Admin on 15/07/21.
//

import Foundation
import UIKit

class modelClass: NSObject
{
    var customerCode = ""
    var customerName = ""
    var password = ""
    var selectedcountryCode = ""
    var fromDatepicker = "dd-mmm-yyyy"
    var report = ""
    var profileImage = ""
    var setpin = ""
    var confirmSetPin = ""
    var CurrentMPin = ""
    var countryCode = "+91"
    var firstName = ""
    var lastName = ""
    var emailId = ""
    var mobileNo = ""
    var address = ""
    var errorMessage = ""
    var errorIndex : Int = -1
    var newPassword = ""
    var confirmNewPassword = ""
    var leadFromDate = ""
    var leadToDate = ""
    var opportunityFromDate = ""
    var opportunityToDate = ""
    var customerFromDate = ""
    var customerToDate = ""
   
    var campaignSetName = ""
    var campaignAccess = ""
    var camDescription = ""
    var leadSourceName = ""
    var salesEmployeeName = ""
    var leadPriorityType = ""
    var leadStatus = ""
    var oppurtunityType = ""
    var customerType = ""
    var customerSalesEmployee = ""
    var customerIndustry = ""
    var CustomerCountry = ""
    var customerState = ""
    var todayDate = ""
    var state  = ""
    var act = ""
    var countries = ""
    var pickerLabelName = ""
    var rules = ""
    var userName = ""
    var yourMessage = ""
    var subject = ""
    var chatMessage = ""
    var remarks = ""
    
    var globalRegionConfigure = ""
    var globalSubRegionConfigure = ""
    var countryOfficeConfigure = ""
    var entityNameConfigure = ""
    var selctedImageForPostCompliance = UIImage()
    
    var incomeTax1 = ""
    var incomeTax2 = ""
    var incomeTax3 = ""
    var entityName = ""

    var selectedType = "Entity"
    var departmentSelectedType = "All"
    var clientGroupSelectedType = "All"
    var AllselectedType = "All"
    var departmentAllselectedType = "All"
    var labelType = ""
    
    
    var tripName = ""
    var expenseEmpName = ""
    var typeExpense = ""
    var dateExpenseFrom = ""
    var totalAmount = ""
    var dateExpenseTo = ""
    
    
    var invoiceNo = ""
    var transactionID = ""
    var dueAmount = ""
    var receivedAmount = ""
    var transactionMode = ""
    
    var updatedDueAmount = ""
    var email = ""
    var errormessage = ""
}

class addTicketsModel: NSObject
{
   
    var businessPartners = ""
    var businessPartnersCode = ""

    var Orders = ""
    var Items = ""
    var ContactName = ""
    var ContactNameCode = ""
    var AccountName = ""
    var EmailId = ""
    var PhoneNo = ""
    var alternatePhoneNo = ""
    var Subject = ""
    var Status = ""
    var TicketOwner = ""
    var ProductId = ""
    var Skills = ""
    var Description = ""
    var DueDate = ""
    var Language = ""
    var Priority = ""
    var Channel = ""
    var Classification = ""
    var address = ""
    var type = ""
    var Titles = ""
    var zone = ""
    var productCategory = ""
    var productCategoryID = ""
    var productSerialNo = ""
    var assignedTo = ""
    var assignedToCode = ""
    
    var WarrantyStartDate = ""
    var WarrantyDueDate = ""
    
}
//Model Class
class PresenceModal: NSObject {

    var ofcType = ""
    var ofcIsExpand:Bool = false
    var ofcAddress = [PresenceAddressModal]()
    
}

class PresenceAddressModal: NSObject {

    var ofcAddress = ""
    var ofcName = ""
    
}
