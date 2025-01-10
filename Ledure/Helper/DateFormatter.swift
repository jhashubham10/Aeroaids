//
//  DateFormatter.swift
//  HRMS
//
//  Created by  kumar on 6/10/19.
//  Copyright © 2019   kumar. All rights reserved.
//


import UIKit


open class DateFormater{
    
    
open class func getDateFormattedInRequiredFormat(dateInString:String , currentdateFormat:String, requiredDateFormat:String) -> String {
        
           if dateInString.count > 0{
            let dateFormatter = DateFormatter()
            dateFormatter.dateFormat = currentdateFormat
            dateFormatter.timeZone = NSTimeZone(forSecondsFromGMT: 0) as TimeZone
            let date = dateFormatter.date(from: dateInString)
            dateFormatter.dateFormat = requiredDateFormat
            let datestr = dateFormatter.string(from: date!)
            return datestr
           }else{
             return dateInString
           }
            
        }
    
    open class func getDateINStringFormatted (dateInString : String)-> String{
         if dateInString.count > 0{
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "dd-MM-yyyy"
        dateFormatter.timeZone = NSTimeZone(forSecondsFromGMT: 0) as TimeZone

        let date = dateFormatter.date(from: dateInString)
            
        dateFormatter.dateFormat = "MMMM dd, YYYY"
        let datestr = dateFormatter.string(from: date!)
        return datestr
         }else{
             return ""
        }
     }
    
    open class func getDateINStringWithSpecificFormat (dateInString : String)-> String{
         if dateInString.count > 0{
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "dd/MM/yyyy"
        dateFormatter.timeZone = NSTimeZone(forSecondsFromGMT: 0) as TimeZone
        
        let date = dateFormatter.date(from: dateInString)
        dateFormatter.dateFormat = "yyyy-MM-dd"
        let datestr = dateFormatter.string(from: date!)
        return datestr
         }else{
            return ""
        }
    }
    
    open class func getDateINStringWithSpecificFormatWithoutZone (dateInString : String)-> Date{
        
        if dateInString.count > 0{
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "dd-MM-yyyy"
        dateFormatter.timeZone = NSTimeZone(forSecondsFromGMT: 0) as TimeZone
        
        let date = dateFormatter.date(from: dateInString)
        //dateFormatter.dateFormat = "yyyy-MM-dd hh:mm:ss +ssss"
       // return   dateFormatter.date(from: dateInString)!
//            let datestr = dateFormatter.string(from: date!)
            return date!
//
        }else{
            return Date()
        }
    }
    
    
    open class func getDateINStringwithDateOnly (dateInString : String)-> String{
        if dateInString.count > 0{
        let dateFormatter = DateFormatter()
            dateFormatter.dateFormat = "yyyy-MM-dd 00:00:00"
        dateFormatter.timeZone = NSTimeZone(forSecondsFromGMT: 0) as TimeZone
        
        let date = dateFormatter.date(from: dateInString)
        dateFormatter.dateFormat = "MMMM dd, YYYY"
        let datestr = dateFormatter.string(from:
            date!)
        return datestr
        }else{
            return ""
            
        }
    }
    
    open class func getDateFormatToDDMMYYY(dateInString : String) -> String {
        
        if dateInString.count > 0{
            
            let dateFormatter = DateFormatter()
            dateFormatter.dateFormat = "yyyy-MM-dd'T'HH:mm:ss.SSS'Z'"
            dateFormatter.timeZone = NSTimeZone(forSecondsFromGMT: 0) as TimeZone

            
            let date = dateFormatter.date(from: dateInString)
            dateFormatter.dateFormat = "dd-MM-yyyy"
            if date != nil{
            let datestr = dateFormatter.string(from: date!)
            return datestr
            }else{
            return dateInString
            }
        }else{
            return ""
 
        }
    }
    
    open class func getDateINStringwithDateOnlyYYYYMMDD (dateInString : String)-> String{
        if dateInString.count > 0{
            let dateFormatter = DateFormatter()
            dateFormatter.dateFormat = "yyyy-MM-dd"
            dateFormatter.timeZone = NSTimeZone(forSecondsFromGMT: 0) as TimeZone
            
            let date = dateFormatter.date(from: dateInString)
            dateFormatter.dateFormat = "dd-MM-yyyy"
            if date != nil{
            let datestr = dateFormatter.string(from: date!)
            return datestr
            }else{
            return dateInString
            }
        }else{
            return ""
            
        }
    }
    
   
     open class func getDateINStringWithSpecificFormatWithoutZoneInDate (dateInString : String)-> Date{
            
            if dateInString.count > 0{
            let dateFormatter = DateFormatter()
            dateFormatter.dateFormat = "yyyy-MM-dd HH:mm:ss"
            //dateFormatter.timeZone = NSTimeZone(forSecondsFromGMT: 0) as TimeZone
            
            let date = dateFormatter.date(from: dateInString)
            //dateFormatter.dateFormat = "yyyy-MM-dd hh:mm:ss +ssss"
           // return   dateFormatter.date(from: dateInString)!
    //            let datestr = dateFormatter.string(from: date!)
                return date!
    //
            }else{
                return Date()
            }
        }
    
    
 
     open class func getDateINStringwithDate (dateInString : Date)-> String{
        
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "YYYY-MM-dd"
        
        let todayDate = dateFormatter.string(from: dateInString)
        
        return todayDate
    }
    open class func getDateINStringwithMMMMDDYYYY (dateInString : Date)-> String{
        
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "MMMM dd, YYYY"
        
        let todayDate = dateFormatter.string(from: dateInString)
        
        return todayDate
    }
    
    open class func getDateINStringwithMMYYYY (dateInString : Date)-> String{
              
              let dateFormatter = DateFormatter()
              dateFormatter.dateFormat = "MMM yyyy"
              
              let todayDate = dateFormatter.string(from: dateInString)
              
              return todayDate
          }
    
//    open class func getTimeINStringwithMMYYYY (dateInString : Date)-> String{
//
//        let dateFormatter = DateFormatter()
//        dateFormatter.dateFormat = "dd-MM-yyyy hh:mm a"
//
//        let todayDate = dateFormatter.string(from: dateInString)
//
//        return todayDate
//    }
    open class func getTimeINStringwithMMYYYY (dateInString : Date)-> String{
        
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "dd-MM-yyyy hh:mm a"
        
        let todayDate = dateFormatter.string(from: dateInString)
        
        return todayDate
    }
    
    open class func getTimeINStringwithMMYYYYDate (dateInString : Date)-> String{
        
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "dd-MM-yyyy"
        
        let todayDate = dateFormatter.string(from: dateInString)
        
        return todayDate
    }
    
    
    
    open class func getDateINStringwithDDMMYYY (dateInString : Date)-> String{
           
           let dateFormatter = DateFormatter()
           dateFormatter.dateFormat = "yyyy-MM-dd"
           
           let todayDate = dateFormatter.string(from: dateInString)
           
           return todayDate
       }
    
    open class func getDateINStringwithDDMMYYYMood (dateInString : Date)-> String{
              
              let dateFormatter = DateFormatter()
              dateFormatter.dateFormat = "EEE MMM dd yyyy"
              
              let todayDate = dateFormatter.string(from: dateInString)
              
              return todayDate
          }
    
    open class func getDateINFormattedStringwithMMMMDDYYYY (dateInString : String)-> String{
        
        if dateInString.count > 0{
            
            let dateFormatter = DateFormatter()
            dateFormatter.dateFormat = "dd-MM-yyyy"
            dateFormatter.timeZone = NSTimeZone(forSecondsFromGMT: 0) as TimeZone
            
            let date = dateFormatter.date(from: dateInString)
            dateFormatter.dateFormat = "MMMM dd, yyyy"
            let datestr = dateFormatter.string(from:
                date!)
            return datestr
        }else{
            return ""
            
        }
        
    }
    
    open class func formatDateIntoMonths(dateInString: String) -> String? {
        let inputFormatter = DateFormatter()
        inputFormatter.dateFormat = "yyyy-MM-dd"

        if let date = inputFormatter.date(from: dateInString) {
            let outputFormatter = DateFormatter()
            outputFormatter.dateFormat = "dd MMM yy"
            return outputFormatter.string(from: date)
        } else {
            return nil // Return nil if input string couldn't be parsed as a date
        }
    }
    
    open class func getTimeINFormatted (timeInString : String)-> String{
        
        if timeInString.count > 0{
            let dateFormatter = DateFormatter()
            dateFormatter.dateFormat = "hh:mm a"
            let date = dateFormatter.date(from: timeInString)
            
            dateFormatter.dateFormat = "HH:mm:ss"
            let date24 = dateFormatter.string(from: date!)
          
            return date24
            
        }else{
            return ""
        }
    }
    
    open class func getTimeINAMPMFormatted (timeInString : String)-> String{
        
        if timeInString.count > 0{
            let dateFormatter = DateFormatter()
            dateFormatter.dateFormat = "HH:mm:ss"
            let date = dateFormatter.date(from: timeInString)
            
            dateFormatter.dateFormat = "hh:mm a"
            let timeInAMPM = dateFormatter.string(from: date!)
            
            return timeInAMPM
            
        }else{
            return ""
        }
    }
  
    open class func getTimeinDateFormat (timeInString : String)-> Date{
        
        if timeInString.count > 0{
            
            let dateFormatter = DateFormatter()
            dateFormatter.dateFormat = "hh:mm a"
            let date = dateFormatter.date(from: timeInString)
            return date!
        }
        return Date()
    }
    
    open class func getTimeinDateFormatINAMPM (timeInString : Date)-> String{
           
                let dateFormatter = DateFormatter()
                dateFormatter.dateFormat = "hh:mm a"
                          
                          let timeInAMPM = dateFormatter.string(from: timeInString)
                          return timeInAMPM
 
       }
 
    open class func getTimeInRequiredFormat (timeInString : String)-> String{
        
        if timeInString.count > 0{
            let dateFormatter = DateFormatter()
            dateFormatter.dateFormat = "HH:mm:ss"
            // dateFormatter.timeZone = NSTimeZone(forSecondsFromGMT: 0) as TimeZone
            
            let date = dateFormatter.date(from: timeInString)
            dateFormatter.dateFormat = "HH:mm"
            let datestr = dateFormatter.string(from: date!)
            return datestr
            
        }else{
            return ""
        }
    }
    
  
}

extension Double {
  
    func amountInCroresAndLakhs(_ amount: Double) -> Double {
        let crore = amount / 10000000
        return crore
    }

}
