//
//  businessPartnerModelClass.swift
//  BridgeSales
//
//  Created by Ashutosh on 25/07/22.
//


import Foundation
import CoreMedia
class businessPartnerModelClass: NSObject
{
   
    var companyName = ""
    
    var CampaignSetName = ""
    var CreateDate = ""
    var campaignId = ""
    var Status = false
    var CampaignAccess = ""
    var Website = ""
    var Phone1 = ""
    var Currency = ""
    var DiscountPercent = ""
    var CreditLimit = ""
    var U_ACCNT = ""
    var userId = ""
    var mediaType = ""
    var U_RATING = ""
    var U_State = ""
    var CampaignDescription = ""
    var docDate = ""
    var dueDocDate = ""
    var quotationName = ""
    
    var documentStatus = ""
    var docCurrency = ""
    var docTotal = ""
    
    var LeadSource = ""
    var LeadStatus = ""
    var LeadFromDate = ""
    var LeadToDate = ""
    var LeadPriority = ""
    
    var OppFromDate = ""
    var OppSalePerson = ""
    var OppStage = ""
    var OppToDate = ""
    var OppType = ""
    
    var BPCountry = ""
    var BPCountryCode = ""
    var BPSalePerson = ""
    var BPState = ""
    var BPFromDate = ""
    var BPToDate = ""
    var BPType = ""
    
    var salesEmployeeNames = ""
    var SalesEmployeeCode = ""
    
    var membersListData = [memberListModel]()
    var userImagePost = [String]()
    var addresArrayList = [addressModelClass]()
    
    //Customers
    var CardName = ""
    var CardCode = ""
    var U_CURBAL = ""
    var id = ""
    var U_LAT = ""
    var U_LONG = ""
    var ContactPerson = ""
    var U_ANLRVN = ""
    var U_INVNO = ""
    var U_PARENTACC = ""
    var EmailAddress = ""
    var Notes = ""
    var Industry = ""
    var UnitName = ""
    var UType_ArrayList = [addressModelClass]()
    var ContactEmployees = [addressModelClass]()
    var salesPersonCodeData = [addressModelClass]()

    
    //Opportunity Type
    var oppurtunityType = ""
    var oppurtunityId = ""
    
    //Sold Items
    
    var ItemName = ""
    var UnitPirce = ""
    var LastSoldDate = ""
    var TotalQty = ""
    
    var SoldsItemListData = [memberListModel]()

    
     // for home and local activity screen.
     
    class func getbusinessPartnerListArray(responseArray : [[String: Any]]) -> [businessPartnerModelClass]
     {
         var resultsArray = [businessPartnerModelClass]()

         for tempDict in responseArray
         {
             let objTemp = businessPartnerModelClass()
             
             objTemp.CampaignSetName = tempDict.validatedValue("CampaignSetName", expected: "" as AnyObject) as! String
             objTemp.campaignId = tempDict.validatedValue("id", expected: "" as AnyObject) as! String
             
             objTemp.CreateDate = tempDict.validatedValue("CreateDate", expected: "" as AnyObject) as! String
             objTemp.Status = tempDict.validatedValue("Status", expected: false as AnyObject) as! Bool
             objTemp.CampaignAccess = tempDict.validatedValue("CampaignAccess", expected: "" as AnyObject) as! String
             objTemp.Phone1 = tempDict.validatedValue("Phone1", expected: "" as AnyObject) as! String
             objTemp.Currency = tempDict.validatedValue("Currency", expected: "" as AnyObject) as! String
             objTemp.CreditLimit = tempDict.validatedValue("CreditLimit", expected: "" as AnyObject) as! String
             objTemp.U_ACCNT = tempDict.validatedValue("U_ACCNT", expected: "0" as AnyObject) as! String
             objTemp.U_RATING = tempDict.validatedValue("U_RATING", expected: "0" as AnyObject) as! String
             objTemp.DiscountPercent = tempDict.validatedValue("DiscountPercent", expected: "" as AnyObject) as! String
           
             let BPAddressDetails = tempDict.validatedValue("BPAddresses", expected: [[:]] as AnyObject) as! [[String : Any]]
             objTemp.U_State = BPAddressDetails[0].validatedValue("U_State", expected: "" as AnyObject) as! String
             
             
             resultsArray.append(objTemp)
         }


         return resultsArray

     }
    
    
    class func campaignDetailsDataArray(responseArray : [[String: Any]]) -> [businessPartnerModelClass]
     {
         var resultsArray = [businessPartnerModelClass]()

         for tempDict in responseArray
         {
             let objTemp = businessPartnerModelClass()
             
             objTemp.CampaignSetName = tempDict.validatedValue("CampaignSetName", expected: "" as AnyObject) as! String
             objTemp.campaignId = tempDict.validatedValue("id", expected: "" as AnyObject) as! String
             objTemp.CampaignDescription = tempDict.validatedValue("Description", expected:  "" as AnyObject) as! String
             objTemp.CampaignAccess = tempDict.validatedValue("CampaignAccess", expected: "" as AnyObject) as! String
           
             
             objTemp.LeadSource = tempDict.validatedValue("LeadSource", expected: "" as AnyObject) as! String
             objTemp.LeadStatus = tempDict.validatedValue("LeadStatus", expected: "" as AnyObject) as! String
             objTemp.LeadFromDate = tempDict.validatedValue("LeadFromDate", expected: "" as AnyObject) as! String
             objTemp.LeadToDate = tempDict.validatedValue("LeadToDate", expected: "" as AnyObject) as! String
             objTemp.LeadPriority = tempDict.validatedValue("LeadPriority", expected: "" as AnyObject) as! String
             
             objTemp.OppFromDate = tempDict.validatedValue("OppFromDate", expected: "" as AnyObject) as! String
             objTemp.OppSalePerson = tempDict.validatedValue("OppSalePerson", expected: "" as AnyObject) as! String
             objTemp.OppStage = tempDict.validatedValue("OppStage", expected: "" as AnyObject) as! String
             objTemp.OppToDate = tempDict.validatedValue("OppToDate", expected: "" as AnyObject) as! String
             objTemp.OppType = tempDict.validatedValue("OppType", expected: "" as AnyObject) as! String
             
             objTemp.BPCountry = tempDict.validatedValue("BPCountry", expected: "" as AnyObject) as! String
             objTemp.BPCountryCode = tempDict.validatedValue("BPCountryCode", expected: "" as AnyObject) as! String
             objTemp.BPSalePerson = tempDict.validatedValue("BPSalePerson", expected: "" as AnyObject) as! String
             objTemp.BPState = tempDict.validatedValue("BPState", expected: "" as AnyObject) as! String
             objTemp.BPFromDate = tempDict.validatedValue("BPFromDate", expected: "" as AnyObject) as! String
             objTemp.BPToDate = tempDict.validatedValue("BPToDate", expected: "" as AnyObject) as! String
             objTemp.BPType = tempDict.validatedValue("BPType", expected: "" as AnyObject) as! String
            
             
             let membersListArray = tempDict.validatedValue("MemberList", expected: [[:]] as AnyObject) as! [[String : Any]]
             
             objTemp.membersListData = memberListModel.campaignDetailsDataArray(responseArray: membersListArray)
             
             
             resultsArray.append(objTemp)
         }


         return resultsArray

     }
   
    class func getAllsalesEmployyee(responseArray : [[String: Any]]) -> [businessPartnerModelClass]
    {
        var resultsArray = [businessPartnerModelClass]()

        for tempDict in responseArray
        {
            let objTemp = businessPartnerModelClass()
            
            objTemp.salesEmployeeNames = tempDict.validatedValue("userName", expected: "" as AnyObject) as! String
            objTemp.SalesEmployeeCode = tempDict.validatedValue("SalesEmployeeCode", expected: "" as AnyObject) as! String
          
            resultsArray.append(objTemp)
        }


        return resultsArray

    }
    
   class func getAllCustomersListArray(responseArray : [[String: Any]]) -> [businessPartnerModelClass]
    {
        var resultsArray = [businessPartnerModelClass]()

        for tempDict in responseArray
        {
            let objTemp = businessPartnerModelClass()
           
            objTemp.id = tempDict.validatedValue("id", expected: "" as AnyObject) as! String

            objTemp.CardName = tempDict.validatedValue("CardName", expected: "" as AnyObject) as! String
            objTemp.CardCode = tempDict.validatedValue("CardCode", expected: "" as AnyObject) as! String
            
            objTemp.CreateDate = tempDict.validatedValue("CreateDate", expected: "" as AnyObject) as! String
            objTemp.Currency = tempDict.validatedValue("Currency", expected: "" as AnyObject) as! String
            objTemp.CreditLimit = tempDict.validatedValue("CreditLimit", expected: "" as AnyObject) as! String
            objTemp.U_CURBAL = tempDict.validatedValue("U_CURBAL", expected: "" as AnyObject) as! String
            objTemp.U_RATING = tempDict.validatedValue("U_RATING", expected: "0" as AnyObject) as! String
            objTemp.U_LAT = tempDict.validatedValue("U_LAT", expected: "0" as AnyObject) as! String
            objTemp.U_LONG = tempDict.validatedValue("U_LONG", expected: "0" as AnyObject) as! String
            
            objTemp.ContactPerson = tempDict.validatedValue("ContactPerson", expected: "0" as AnyObject) as! String
            objTemp.U_ANLRVN = tempDict.validatedValue("U_ANLRVN", expected: "0" as AnyObject) as! String
            objTemp.U_INVNO = tempDict.validatedValue("U_INVNO", expected: "0" as AnyObject) as! String
            objTemp.U_PARENTACC = tempDict.validatedValue("U_PARENTACC", expected: "0" as AnyObject) as! String
            objTemp.EmailAddress = tempDict.validatedValue("EmailAddress", expected: "0" as AnyObject) as! String
            objTemp.Phone1 = tempDict.validatedValue("Phone1", expected: "0" as AnyObject) as! String
            objTemp.Website = tempDict.validatedValue("Website", expected: "0" as AnyObject) as! String
            objTemp.Notes = tempDict.validatedValue("Notes", expected: "0" as AnyObject) as! String
            objTemp.Industry = tempDict.validatedValue("Industry", expected: "0" as AnyObject) as! String
            objTemp.UnitName = tempDict.validatedValue("UnitName", expected: "0" as AnyObject) as! String

            objTemp.ItemName = tempDict.validatedValue("ItemName", expected: "0" as AnyObject) as! String
            objTemp.UnitPirce = tempDict.validatedValue("UnitPirce", expected: "0" as AnyObject) as! String
            objTemp.LastSoldDate = tempDict.validatedValue("LastSoldDate", expected: "0" as AnyObject) as! String
            objTemp.TotalQty = tempDict.validatedValue("TotalQty", expected: "0" as AnyObject) as! String

            
            
            let SoldsItemListDatas = tempDict.validatedValue("ItemOrderList", expected: [[:]] as AnyObject) as! [[String : Any]]
            objTemp.SoldsItemListData = memberListModel.campaignDetailsDataArray(responseArray: SoldsItemListDatas)
           
            
            let BPAddressDetails = tempDict.validatedValue("BPAddresses", expected: [[:]] as AnyObject) as! [[String : Any]]
            objTemp.addresArrayList = addressModelClass.addressDetailsDataArray(responseArray: BPAddressDetails)
            
            let UTypeArray = tempDict.validatedValue("U_TYPE", expected: [[:]] as AnyObject) as! [[String : Any]]
            objTemp.UType_ArrayList = addressModelClass.addressDetailsDataArray(responseArray: UTypeArray)
            
            let contact_Employee_Array = tempDict.validatedValue("ContactEmployees", expected: [[:]] as AnyObject) as! [[String : Any]]
            objTemp.ContactEmployees = addressModelClass.contactEmployeeDataArray(responseArray: contact_Employee_Array)
          
            let salesPersonCode_Array = tempDict.validatedValue("SalesPersonCode", expected: [[:]] as AnyObject) as! [[String : Any]]
            objTemp.salesPersonCodeData = addressModelClass.contactEmployeeDataArray(responseArray: salesPersonCode_Array)
            
            resultsArray.append(objTemp)
        }


        return resultsArray

    }
    
    class func getAllOppurtunityType(responseArray : [[String: Any]]) -> [businessPartnerModelClass]
    {
        var resultsArray = [businessPartnerModelClass]()

        for tempDict in responseArray
        {
            let objTemp = businessPartnerModelClass()
            
            objTemp.oppurtunityType = tempDict.validatedValue("Type", expected: "" as AnyObject) as! String
            objTemp.oppurtunityId = tempDict.validatedValue("id", expected: "" as AnyObject) as! String
          

            resultsArray.append(objTemp)
        }


        return resultsArray

    }
    
    class func getCompanyNamesListArray(responseArray : [[String: Any]]) -> [businessPartnerModelClass]
     {
         var resultsArray = [businessPartnerModelClass]()

         for tempDict in responseArray
         {
             let objTemp = businessPartnerModelClass()
             
             objTemp.companyName = tempDict.validatedValue("name", expected: "" as AnyObject) as! String
             objTemp.id = tempDict.validatedValue("id", expected: "" as AnyObject) as! String

             resultsArray.append(objTemp)
         }

         return resultsArray

     }
    
    class func getAllZonesList(responseArray : [[String: Any]]) -> [businessPartnerModelClass]
    {
        var resultsArray = [businessPartnerModelClass]()

        for tempDict in responseArray
        {
            let objTemp = businessPartnerModelClass()
            
            objTemp.CardCode = tempDict.validatedValue("Code", expected: "" as AnyObject) as! String
            objTemp.ItemName = tempDict.validatedValue("Name", expected: "" as AnyObject) as! String

            resultsArray.append(objTemp)
        }

        return resultsArray

    }
    
}
