//
//  ExpenseOneModel.swift
//  ledure
//
//  Created by Abhay on 13/11/24.
//

import Foundation
struct BaseExpenseOneModel: Codable {
    let message: String
    let status: Int
    let data: [ExpenseOneModel]
}

// MARK: - Datum
struct ExpenseOneModel: Codable {
    let id: Int
    let salesemployeecode, typeOfExpense, expenseName, fromDate: String
    let toDate, numPerson, mealStatus, mode: String
    let expenseAmount, latitude, longitude, address: String
    let latitude2, longitude2, address2, hotelName: String
    let remarks, createDate, createTime, createdBy: String
    let updateDate, updateTime, updatedBy, approvedBy: String
    let approvalStatus, personsName: String
    let attach: [Attach]
    let createdByDetail, updatedByDetail, salesemployeecodeDetail: [Detail]
    let employeeID, salesEmployeeName: String

    enum CodingKeys: String, CodingKey {
        case id, salesemployeecode
        case typeOfExpense = "type_of_expense"
        case expenseName = "expense_name"
        case fromDate = "from_date"
        case toDate = "to_date"
        case numPerson = "num_person"
        case mealStatus = "meal_status"
        case mode
        case expenseAmount = "expense_amount"
        case latitude, longitude, address, latitude2, longitude2, address2
        case hotelName = "hotel_name"
        case remarks, createDate, createTime, createdBy, updateDate, updateTime, updatedBy, approvedBy
        case approvalStatus = "approval_status"
        case personsName = "persons_name"
        case attach
        case createdByDetail = "createdBy_detail"
        case updatedByDetail = "updatedBy_detail"
        case salesemployeecodeDetail = "salesemployeecode_detail"
        case employeeID = "EmployeeID"
        case salesEmployeeName = "SalesEmployeeName"
    }
}

// MARK: - Attach
struct Attach: Codable {
    let id: Int
    let file: String

    enum CodingKeys: String, CodingKey {
        case id
        case file = "File"
    }
}

// MARK: - Detail
struct Detail: Codable {
    let id: Int
    let employeeID, firstName, lastName: String
    let salesEmployeeName: String?

    enum CodingKeys: String, CodingKey {
        case id
        case employeeID = "EmployeeID"
        case firstName, lastName
        case salesEmployeeName = "SalesEmployeeName"
    }
}
