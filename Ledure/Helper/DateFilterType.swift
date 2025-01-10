//
//  DateFilterType.swift
//  BridgeB2C
//
//  Created by Ashutosh on 17/06/23.
//
import Foundation

enum FilterType: String {
    case all = "All"
    case yearly = "Yearly"
    case halfYearly = "Half Yearly"
    case quarterly = "Quarterly"
    case monthly = "Monthly"
    case weekly = "Weekly"
}

func getDateRangeForMonth(year: Int, month: Int) -> (startDate: Date, endDate: Date) {
       let calendar = Calendar.current
       
       var dateComponents = DateComponents()
       dateComponents.year = year
       dateComponents.month = month
       dateComponents.day = 1
       
       guard let startDate = calendar.date(from: dateComponents) else {
           fatalError("Invalid date components")
       }
       
       let startOfNextMonth = calendar.date(byAdding: DateComponents(month: 1), to: startDate)!
       let endDate = calendar.date(byAdding: DateComponents(day: -1), to: startOfNextMonth)!
       
       return (startDate, endDate)
   }



    
 func getYesterday() -> String {
     
    let calendar = Calendar.current
           let yesterday = calendar.date(byAdding: .day, value: -1, to: Date())!
           
           let dateFormatter = DateFormatter()
           dateFormatter.dateFormat = "yyyy-MM-dd"
           let formattedDate = dateFormatter.string(from: yesterday)
           
           return formattedDate
   }

func getCurrentWeekDateRangeFormatted() -> (startDate: String, endDate: String) {
       let calendar = Calendar.current
       let now = Date()
       var startOfWeek: Date = Date()
       var interval: TimeInterval = 0
       calendar.dateInterval(of: .weekOfYear, start: &startOfWeek, interval: &interval, for: now)
       
       let startDate = startOfWeek
       let endDate = calendar.date(byAdding: .day, value: 6, to: startDate)!
       
       let dateFormatter = DateFormatter()
       dateFormatter.dateFormat = "yyyy-MM-dd"
       
       let formattedStartDate = dateFormatter.string(from: startDate)
       let formattedEndDate = dateFormatter.string(from: endDate)
       
       return (formattedStartDate, formattedEndDate)
   }

func getCurrentMonthDateRangeFormatted() -> (startDate: String, endDate: String) {
       let calendar = Calendar.current
       
       let currentDate = Date()
       
       let startDate = calendar.date(from: calendar.dateComponents([.year, .month], from: currentDate))!
       let endDate = calendar.date(byAdding: DateComponents(month: 1, day: -1), to: startDate)!
       
       let dateFormatter = DateFormatter()
       dateFormatter.dateFormat = "yyyy-MM-dd"
       
       let formattedStartDate = dateFormatter.string(from: startDate)
       let formattedEndDate = dateFormatter.string(from: endDate)
       
       return (formattedStartDate, formattedEndDate)
   }

func getLastMonthDateRangeFormatted() -> (startDate: String, endDate: String) {
       let calendar = Calendar.current
       
       let currentDate = Date()
       
       guard let oneMonthAgo = calendar.date(byAdding: .month, value: -1, to: currentDate) else {
           fatalError("Error getting one month ago date")
       }
       
       let startDate = calendar.date(from: calendar.dateComponents([.year, .month], from: oneMonthAgo))!
       let endDate = calendar.date(byAdding: DateComponents(month: 1, day: -1), to: startDate)!
       
       let dateFormatter = DateFormatter()
       dateFormatter.dateFormat = "yyyy-MM-dd"
       
       let formattedStartDate = dateFormatter.string(from: startDate)
       let formattedEndDate = dateFormatter.string(from: endDate)
       
       return (formattedStartDate, formattedEndDate)
    
   }


func getCurrentQuarterDateRangeFormatted() -> (startDate: String, endDate: String) {
    let formatter = DateFormatter()
    formatter.dateFormat = "yyyy-MM-dd"

    let calendar = Calendar.current
    let currentDate = Date()

    // Define the start month of the financial year
    let financialYearStartMonth = 4 // Assuming the financial year starts in April

    // Get the current year
    let currentYear = calendar.component(.year, from: currentDate)

    // Calculate the financial year
    let financialYear: Int
    if calendar.component(.month, from: currentDate) >= financialYearStartMonth {
        financialYear = currentYear
    } else {
        financialYear = currentYear //-   1
    }

    // Calculate the current quarter
    let currentQuarter = (calendar.component(.month, from: currentDate) - financialYearStartMonth) / 3 + 1

    // Calculate the start date of the current quarter
    let quarterStartDate = calendar.date(from: DateComponents(year: financialYear, month: (currentQuarter - 1) * 3 + financialYearStartMonth, day: 1))!

    // Calculate the end date of the current quarter
    let nextQuarterStartDate = calendar.date(byAdding: DateComponents(month: 3), to: quarterStartDate)!
    let quarterEndDate = calendar.date(byAdding: DateComponents(day: -1), to: nextQuarterStartDate)!

    let startDateString = formatter.string(from: quarterStartDate)
    let endDateString = formatter.string(from: quarterEndDate)

    return (startDate: startDateString, endDate: endDateString)
}



func getLastYearDateRangeFormatted() -> (startDate: String, endDate: String) {
       let calendar = Calendar.current
       
       let currentDate = Date()
       
       guard let oneYearAgo = calendar.date(byAdding: .year, value: -1, to: currentDate) else {
           fatalError("Error getting one year ago date")
       }
       
       let startDate = calendar.date(from: calendar.dateComponents([.year], from: oneYearAgo))!
       let endDate = calendar.date(byAdding: DateComponents(year: 1, day: -1), to: startDate)!
       
       let dateFormatter = DateFormatter()
       dateFormatter.dateFormat = "yyyy-MM-dd"
       
       let formattedStartDate = dateFormatter.string(from: startDate)
       let formattedEndDate = dateFormatter.string(from: endDate)
       
       return (formattedStartDate, formattedEndDate)
   }

func getMonthDates1(monthName: String) -> (startDate: Date, endDate: Date)? {
    let calendar = Calendar.current
    let currentYear = calendar.component(.year, from: Date())
    
    let monthNames = ["Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"]
    
    guard let monthIndex = monthNames.firstIndex(of: monthName) else {
        return nil
    }
    
    let monthNumber = monthIndex + 1
    let components = DateComponents(year: currentYear, month: monthNumber)
    
    guard let startDate = calendar.date(from: components),
          let endDate = calendar.date(byAdding: DateComponents(month: 1, day: -1), to: startDate) else {
        return nil
    }
    
    return (startDate, endDate)
}
 

func getMonthDatesAndYears(monthAndYear: String) -> (startDate: Date, endDate: Date)? {
    let calendar = Calendar.current
    
    let monthNames = ["Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"]
       
       // Split the input string into month and year parts
       let components = monthAndYear.components(separatedBy: " ")
       
       guard components.count == 2,
             let monthName = components.first,
             var yearString = components.last,
             let monthIndex = monthNames.firstIndex(of: monthName) else {
           return nil
       }
       
       // Add "20" to the year part if it's less than four digits
       if yearString.count < 4 {
           yearString = "20" + yearString
       }
       
       guard let year = Int(yearString) else {
           return nil
       }
       
       // Use the extracted month, year, and set day to 1 to get the first day of the month
       var startDateComponents = DateComponents()
       startDateComponents.year = year
       startDateComponents.month = monthIndex + 1
       startDateComponents.day = 1
       
       // Adjusting the time zone if necessary
       startDateComponents.timeZone = calendar.timeZone
       
       guard let startDate = calendar.date(from: startDateComponents),
             let endDate = calendar.date(byAdding: DateComponents(month: 1, day: -1), to: startDate) else {
           return nil
       }
       
       return (startDate, endDate)
   }



func formatBigPrice(_ priceString: String) -> String {
    guard let price = Double(priceString) else {
        return "Invalid price"
    }

    let abbreviatedSuffixes = ["", "k", "L", "Cr", "Ar", "Kharab", "Neel", "Padma", "Shankh"]
    var index = 0
    var abbreviatedPrice = price
    
    while abbreviatedPrice >= 1000 && index < abbreviatedSuffixes.count - 1 {
        abbreviatedPrice /= 1000
        index += 1
    }
    
    let numberFormatter = NumberFormatter()
    numberFormatter.numberStyle = .decimal
    numberFormatter.maximumFractionDigits = 2
    numberFormatter.locale = Locale(identifier: "en_IN") // Set locale to India
    
    let formattedPrice = numberFormatter.string(from: NSNumber(value: abbreviatedPrice))
    
    if let formattedPrice = formattedPrice {
        return "\(formattedPrice)\(abbreviatedSuffixes[index])"
    } else {
        return "\(price)"
    }
}

func formatBigPriceComma(_ priceString: String) -> String {
    let numberFormatter = NumberFormatter()
    numberFormatter.numberStyle = .decimal
    numberFormatter.locale = Locale(identifier: "en_IN") // Set locale to India

    if let price = Double(priceString), let formattedPrice = numberFormatter.string(from: NSNumber(value: price)) {
        return formattedPrice
    } else {
        return priceString
    }
}

func formatBigPriceCommaInteger(_ number: Int) -> String {
    let numberFormatter = NumberFormatter()
    numberFormatter.numberStyle = .decimal
    numberFormatter.locale = Locale(identifier: "en_IN")

    if let formattedNumber = numberFormatter.string(from: NSNumber(value: number)) {
        return formattedNumber
    } else {
        return "\(number)"
    }
}
func formatBigPriceCommaDouble(_ number: Double) -> String {
    let numberFormatter = NumberFormatter()
    numberFormatter.numberStyle = .decimal
    numberFormatter.locale = Locale(identifier: "en_IN")

    if let formattedNumber = numberFormatter.string(from: NSNumber(value: number)) {
        return formattedNumber
    } else {
        return "\(number)"
    }
}
