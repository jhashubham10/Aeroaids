//
//  GeneralExtensions.swift
//  Template
//
//  Created by  on 15/06/18.
//  Copyright © 2018 . All rights reserved.
//

import UIKit
import AVFoundation
import Photos
import CoreLocation
import NVActivityIndicatorView
import SystemConfiguration

let imageCache = NSCache<AnyObject, AnyObject>()

//MARK: - NSMutable data extension

extension NSMutableData {
    func appendString(_ string: String) {
        let data = string.data(using: String.Encoding.utf8, allowLossyConversion: false)
        append(data!)
    }
}
extension Notification.Name{
    static let expenseApiReload = Notification.Name("expenseApiReload")
    static let exployeeListReload = Notification.Name("exployeeListReload")
    static let SecondaryCustomerListReload = Notification.Name("SecondaryCustomerListReload")
    static let expenseLeaveListAPIReload = Notification.Name("expenseLeaveListAPIReload")
    
}
extension UIImageView {
    func downloadedFrom(url: URL, contentMode mode: UIView.ContentMode = .scaleAspectFit) {
        // check for cache
        if let cachedImage = imageCache.object(forKey: url.absoluteString as AnyObject) as? UIImage {
            image = cachedImage
            return
        }
        contentMode = mode
        URLSession.shared.dataTask(with: url) { data, response, error in
            guard
                let httpURLResponse = response as? HTTPURLResponse, httpURLResponse.statusCode == 200,
                let mimeType = response?.mimeType, mimeType.hasPrefix("image"),
                let data = data, error == nil,
                let image = UIImage(data: data)
            else {
                DispatchQueue.main.async {
                     self.image = UIImage(named: "mapLocation")
                }
                return
            }
            DispatchQueue.main.async { () -> Void in
                imageCache.setObject(image, forKey: url.absoluteString as AnyObject)
                self.image = image
            }
        }.resume()
    }
    
    func downloadedFrom(link: String, contentMode mode: UIView.ContentMode = .scaleAspectFit) {
        
        let url1 = "http://maps.apple.com/maps?saddr=\("19.4354778"),\("-99.1364789")"
        guard let url = NSURL(string: url1)
            else {
            return
        }
        downloadedFrom(url: url as URL, contentMode: mode)
    }
}
func formatDoubleToTwoDecimalPlaces(_ number: Double) -> String? {
    let formatter = NumberFormatter()
    formatter.numberStyle = .decimal
    formatter.maximumFractionDigits = 2
    formatter.minimumFractionDigits = 2
    return formatter.string(from: NSNumber(value: number))
}


// MARK: - NSUserDefaults Extensions >>>>>>>>>>>>>>>>>>>>>>

extension UserDefaults {
    func colorForKey(_ key: String) -> UIColor? {
        var color: UIColor?
        if let colorData = data(forKey: key) {
            color = NSKeyedUnarchiver.unarchiveObject(with: colorData) as? UIColor
        }
        return color
    }
    
    func setColor(_ color: UIColor?, forKey key: String) {
        var colorData: Data?
        if let color = color {
            colorData = NSKeyedArchiver.archivedData(withRootObject: color)
        }
        set(colorData, forKey: key)
    }
}

//MARK: - UIImage Extensions>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>

extension UIImage {
    func maskWithColor(_ color: UIColor) -> UIImage? {
        let maskImage = cgImage
        let width = size.width
        let height = size.height
        let bounds = CGRect(x: 0, y: 0, width: width, height: height)
        let colorSpace = CGColorSpaceCreateDeviceRGB()
        let bitmapInfo = CGBitmapInfo(rawValue: CGImageAlphaInfo.premultipliedLast.rawValue)
        let bitmapContext = CGContext(data: nil, width: Int(width), height: Int(height), bitsPerComponent: 8, bytesPerRow: 0, space: colorSpace, bitmapInfo: bitmapInfo.rawValue) //needs rawValue of bitmapInfo
        bitmapContext!.clip(to: bounds, mask: maskImage!)
        bitmapContext!.setFillColor(color.cgColor)
        bitmapContext!.fill(bounds) //is it nil?
        if let cImage = bitmapContext!.makeImage() {
            let coloredImage = UIImage(cgImage: cImage)
            return coloredImage
        } else {
            return nil
        }
    }
}

// MARK: - Array Extensions >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>

extension Array {
    func contains<T>(_ obj: T) -> Bool where T: Equatable {
        return filter({ $0 as? T == obj }).count > 0
    }
}

// MARK: - Dictionary Extensions >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>

extension Dictionary {
    mutating func unionInPlace(_ dictionary: Dictionary<Key, Value>) {
        for (key, value) in dictionary {
            self[key] = value
        }
    }
    
    mutating func unionInPlace<S: Sequence>(_ sequence: S) where S.Iterator.Element == (Key, Value) {
        for (key, value) in sequence {
            self[key] = value
        }
    }
    
    func validatedValue(_ key: Key, expected: AnyObject) -> AnyObject {
        // checking if in case object is nil
        
        if let object = self[key] as? AnyObject {
            // added helper to check if in case we are getting number from server but we want a string from it
            if object is NSNumber, expected is String {
                return "\(object)" as AnyObject
            } else if object is NSNumber, expected is Float {
                return object.floatValue as AnyObject
            } else if object is NSNumber, expected is Double {
                return object.doubleValue as AnyObject
            } else if object.isKind(of: expected.classForCoder) == false {
                return expected
            } else if object is String {
                if (object as! String == "null") || (object as! String == "<null>") || (object as! String == "(null)") {
                    return "" as AnyObject
                }
            }
            return object
        } else {
            if expected is String || expected as! String == "" {
                return "" as AnyObject
            }
            
            return expected
        }
    }
}

// MARK: - NSDictionary Extensions >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>

extension NSDictionary {
    func objectForKeyNotNull(_ key: AnyObject, expected: AnyObject?) -> AnyObject {
        // checking if in case object is nil
        if let object = self.object(forKey: key) {
            // added helper to check if in case we are getting number from server but we want a string from it
            if object is NSNumber, expected is String {
                //logInfo("case we are getting number from server but we want a string from it")
                return "\(object)" as AnyObject
            } else if (object as AnyObject).isKind(of: (expected?.classForCoder)!) == false {
                //logInfo("case // checking if object is of desired class....not")
                return expected!
            } else if object is String {
                if (object as! String == "null") || (object as! String == "<null>") || (object as! String == "(null)") {
                    //logInfo("null string")
                    return "" as AnyObject
                }
            }
            return object as AnyObject
            
        } else {
            if expected is String || expected as! String == "" {
                return "" as AnyObject
            }
            return expected!
        }
    }
    
    func objectForKeyNotNull(_ key: AnyObject) -> AnyObject {
        let object = self.object(forKey: key)
        
        if object is NSNull {
            return "" as AnyObject
        }
        
        if object == nil {
            return "" as AnyObject
        }
        
        if object is NSString {
            if (object as! String == "null") || (object as! String == "<null>") || (object as! String == "(null)") {
                return "" as AnyObject
            }
        }
        return object! as AnyObject
    }
    
    func objectForKeyNotNullExpectedObj(_ key: AnyObject, expectedObj: AnyObject) -> AnyObject {
        let object = self.object(forKey: key)
        
        if object is NSNull {
            return expectedObj
        }
        
        if object == nil {
            return expectedObj
        }
        
        if ((object as AnyObject).isKind(of: expectedObj.classForCoder)) == false {
            return expectedObj
        }
        
        return object! as AnyObject
    }
}



// MARK: - UISlider Extensions >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>

extension UISlider {
    @IBInspectable var thumbImage: UIImage {
        get {
            return self.thumbImage(for: UIControl.State())!
        }
        set {
            setThumbImage(thumbImage, for: UIControl.State())
        }
    }
}

// MARK: - NSURL Extensions >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>

extension URL {
    func isValid() -> Bool {
        if UIApplication.shared.canOpenURL(self) == true {
            return true
        } else {
            return false
        }
    }
    public var queryParameters: [String: String]? {
        guard
            let components = URLComponents(url: self, resolvingAgainstBaseURL: true),
            let queryItems = components.queryItems else { return nil }
        return queryItems.reduce(into: [String: String]()) { (result, item) in
            result[item.name] = item.value
        }
    }
}

// MARK: - NSDate Extensions >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>

extension Date {
    func timestamp() -> String {
        return "\(timeIntervalSince1970)"
    }
    
    func dateString() -> String {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "dd MMM yyyy"
        
        return dateFormatter.string(from: self)
    }
    
    func timeString() -> String {
          let dateFormatter = DateFormatter()
          dateFormatter.dateFormat = "hh:mm a"
          return dateFormatter.string(from: self)
      }
   
    func dateStringFromDate(_ format: String) -> String {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = format
        
        return dateFormatter.string(from: self)
    }
    
    func timeStringFromDate() -> String {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "hh:mm a"
        
        return dateFormatter.string(from: self)
    }
    
    func DateStringFromDate() -> String {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "dd/MM/yyyy"
        
        return dateFormatter.string(from: self)
    }
    
    func onlyTimeStringFromDate() -> String {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "hh:mm a"
        
        return dateFormatter.string(from: self)
    }
    
    func yearsFrom(_ date: Date) -> Int {
        return (Calendar.current as NSCalendar).components(.year, from: date, to: self, options: []).year!
    }
    
    func monthsFrom(_ date: Date) -> Int {
        return (Calendar.current as NSCalendar).components(.month, from: date, to: self, options: []).month!
    }
    
    func weeksFrom(_ date: Date) -> Int {
        return (Calendar.current as NSCalendar).components(.weekOfYear, from: date, to: self, options: []).weekOfYear!
    }
    
    func daysFrom(_ date: Date) -> Int {
        return (Calendar.current as NSCalendar).components(.day, from: date, to: self, options: []).day!
    }
    
    func hoursFrom(_ date: Date) -> Int {
        return (Calendar.current as NSCalendar).components(.hour, from: date, to: self, options: []).hour!
    }
    
    func minutesFrom(_ date: Date) -> Int {
        return (Calendar.current as NSCalendar).components(.minute, from: date, to: self, options: []).minute!
    }
    
    func secondsFrom(_ date: Date) -> Int {
        return (Calendar.current as NSCalendar).components(.second, from: date, to: self, options: []).second!
    }
    
    func offsetFrom(_ date: Date) -> String {
        if yearsFrom(date) > 0 { return "\(yearsFrom(date))y" }
        if monthsFrom(date) > 0 { return "\(monthsFrom(date))M" }
        if weeksFrom(date) > 0 { return "\(weeksFrom(date))w" }
        if daysFrom(date) > 0 { return "\(daysFrom(date))d" }
        if hoursFrom(date) > 0 { return "\(hoursFrom(date))h" }
        if minutesFrom(date) > 0 { return "\(minutesFrom(date))m" }
        if secondsFrom(date) > 0 { return "\(secondsFrom(date))s" }
        return ""
    }
}


// MARK: - UIViewController Extensions >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>



extension UIViewController {
    func backViewController() -> UIViewController? {
        if let stack = self.navigationController?.viewControllers {
            for count in 0...stack.count - 1 {
                if stack[count] == self {
                    //     logInfo("viewController     \(stack[count-1])")
                    
                    return stack[count - 1]
                }
            }
        }
        return nil
    }
    
    func hideKeyboardWhenTappedAround() {
        let tap = UITapGestureRecognizer(target: self, action: #selector(UIViewController.dismissKeyboard))
        tap.cancelsTouchesInView = false
        view.addGestureRecognizer(tap)
    }
    
    @objc func dismissKeyboard() {
        view.endEditing(true)
    }
    
    // Check selected date with current date and return value by which we can know that the time is passed by more than one minute
    func checkForPassedDate(dateString: String, timeString: String) -> Bool {
        let newDateString = "\(dateString) \(timeString)"
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "dd-MM-yyyy hh:mm a"
        let date = dateFormatter.date(from: newDateString)
        guard let passedDate = date else { return false }
        if passedDate == Date() {
            return true
        }
        else if passedDate < Date() {
            return true
        }
        else{
            let dayHourMinuteSecond: Set<Calendar.Component> = [.day, .hour, .minute, .second]
            let difference = NSCalendar.current.dateComponents(dayHourMinuteSecond, from: Date(), to:passedDate );
            
            if (difference.minute! <= 30) {
                return true
            } else {
                return false
            }
        }
    }
    
}

// MARK: - Int/Float/Double Extensions >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>

extension Int {
    func format(_ f: String) -> String {
        return NSString(format: "%\(f)d" as NSString, self) as String
    }
}

extension Double {
    func format(_ f: String) -> String {
        return NSString(format: "%\(f)f" as NSString, self) as String
    }
}

extension Float {
    func format(_ f: String) -> String {
        return NSString(format: "%\(f)f" as NSString, self) as String
    }
}

//extension Character {
//    func isEmoji() -> Bool {
//        let primary:UInt32 = 0x8BC34AFF
//        return Character(_:UnicodeScalar(primary)!) <= self && self <= Character(_:UnicodeScalar (0x1f77f ))
//            || Character(UnicodeScalar(0x8BC34AFF as UInt32)!) <= self && self <= Character(UnicodeScalar(0x26ff))
//    }
//}

//extension String {
//    func stringByRemovingEmoji() -> String {
//        return String(filter(self, {c in !c.isEmoji()}))
//    }
//}

//MARK: - Date Extension

extension Date {
   
    
    init(milliseconds: Int) {
        self = Date(timeIntervalSince1970: TimeInterval(milliseconds / 1000))
    }
    
    /// Returns the amount of years from another date
    func years(from date: Date) -> Int {
        return Calendar.current.dateComponents([.year], from: date, to: self).year ?? 0
    }
    
    /// Returns the amount of months from another date
    func months(from date: Date) -> Int {
        return Calendar.current.dateComponents([.month], from: date, to: self).month ?? 0
    }
    
    /// Returns the amount of weeks from another date
    func weeks(from date: Date) -> Int {
        return Calendar.current.dateComponents([.weekOfYear], from: date, to: self).weekOfYear ?? 0
    }
    
    /// Returns the amount of days from another date
    func days(from date: Date) -> Int {
        return Calendar.current.dateComponents([.day], from: date, to: self).day ?? 0
    }
    
    /// Returns the amount of hours from another date
    func hours(from date: Date) -> Int {
        return Calendar.current.dateComponents([.hour], from: date, to: self).hour ?? 0
    }
    
    /// Returns the amount of minutes from another date
    func minutes(from date: Date) -> Int {
        return Calendar.current.dateComponents([.minute], from: date, to: self).minute ?? 0
    }
    
    /// Returns the amount of seconds from another date
    func seconds(from date: Date) -> Int {
        return Calendar.current.dateComponents([.second], from: date, to: self).second ?? 0
    }
    
    /// Returns the a custom time interval description from another date
    func offset(from date: Date) -> String {
        if years(from: date) > 0 { return years(from: date) > 1 ? "\(years(from: date)) years ago" : "\(years(from: date)) year ago" }
        if months(from: date) > 0 { return months(from: date) > 1 ? "\(months(from: date)) months ago" : "\(months(from: date)) month ago" }
        if weeks(from: date) > 0 { return weeks(from: date) > 1 ? "\(weeks(from: date)) weeks ago" : "\(weeks(from: date)) week ago" }
        if days(from: date) > 0 { return days(from: date) > 1 ? "\(days(from: date)) days ago" : "\(days(from: date)) day ago" }
        if hours(from: date) > 0 { return hours(from: date) > 1 ? "\(hours(from: date)) hours ago" : "\(hours(from: date)) hour ago" }
        if minutes(from: date) > 0 { return minutes(from: date) > 1 ? "\(minutes(from: date))" : "\(minutes(from: date))" }
        if seconds(from: date) > 0 { return "\(seconds(from: date)) secs ago" }
        return ""
    }
}


extension UITextField {
    func setLeftPaddingPoints(_ amount: CGFloat) {
        let paddingView = UIView(frame: CGRect(x: 0, y: 0, width: amount, height: frame.size.height))
        leftView = paddingView
        leftViewMode = .always
    }
    
    func setRightPaddingPoints(_ amount: CGFloat) {
        let paddingView = UIView(frame: CGRect(x: 0, y: 0, width: amount, height: frame.size.height))
        rightView = paddingView
        rightViewMode = .always
    }
}

public extension UITextField {
    func useUnderline() {
        let border = CALayer()
        let borderWidth = CGFloat(1.0)
        border.borderColor = UIColor.lightGray.cgColor
        border.frame = CGRect(origin: CGPoint(x: 0, y: frame.size.height - borderWidth), size: CGSize(width: frame.size.width, height: frame.size.height))
        border.borderWidth = borderWidth
        layer.addSublayer(border)
        layer.masksToBounds = true
    }
    
    func makeUnderlineInvisible() {
        let border = CALayer()
        let borderWidth = CGFloat(1.0)
        border.borderColor = UIColor.lightGray.cgColor
        border.frame = CGRect(origin: CGPoint(x: 0, y: frame.size.height - borderWidth), size: CGSize(width: frame.size.width, height: frame.size.height))
        border.borderWidth = borderWidth
        layer.addSublayer(border)
        layer.masksToBounds = true
    }
    
    func makeUnderLineRed() {
        let border = CALayer()
        let borderWidth = CGFloat(1.0)
        border.borderColor = UIColor.red.cgColor
        border.frame = CGRect(origin: CGPoint(x: 0, y: frame.size.height - borderWidth), size: CGSize(width: frame.size.width, height: frame.size.height))
        border.borderWidth = borderWidth
        layer.addSublayer(border)
        layer.masksToBounds = true
    }
}

extension UIButton {
    func underlineButton(text: String) {
        let titleString = NSMutableAttributedString(string: text)
        titleString.addAttribute(NSAttributedString.Key.underlineStyle, value: NSUnderlineStyle.single.rawValue, range: NSMakeRange(0, text.count))
        setAttributedTitle(titleString, for: .normal)
    }
}

extension UIWindow {
    
    func getCurrentController(_ vc: UIViewController) -> UIViewController {
        if let pc = vc.presentedViewController {
            return getCurrentController(pc)
        } else if let nc = vc as? UINavigationController {
            if nc.viewControllers.count > 0 {
                return getCurrentController(nc.viewControllers.last!)
            } else {
                return nc
            }
        } else {
            return vc
        }
    }
}
extension NSLayoutConstraint {
    func constraintWithMultiplier(_ multiplier: CGFloat) -> NSLayoutConstraint {
        return NSLayoutConstraint(item: self.firstItem, attribute: self.firstAttribute, relatedBy: self.relation, toItem: self.secondItem, attribute: self.secondAttribute, multiplier: multiplier, constant: self.constant)
    }
}
func getFirstDayOfCurrentMonthString(dateFormat: String = "yyyy-MM-dd") -> String? {
    let calendar = Calendar.current
    let currentDate = Date()
    
    // Extract the year and month components from the current date
    let components = calendar.dateComponents([.year, .month], from: currentDate)
    
    // Create a date with the first day of the current month
    if let firstDayOfMonth = calendar.date(from: components) {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = dateFormat
        return dateFormatter.string(from: firstDayOfMonth)
    }
    
    // Return nil if the date creation failed
    return nil
}

func convertDoubleSecondsToHoursMinutesSeconds(seconds: Double) -> (hours: Int, minutes: Int, seconds: Int) {
    let totalSeconds = Int(seconds) // Convert the Double to Int for hours and minutes calculation
    
    let hours = totalSeconds / 3600
    let minutes = (totalSeconds % 3600) / 60
    let remainingSeconds = totalSeconds % 60
    
    return (hours, minutes, remainingSeconds)
}
func convertDateFormat(from inputDate: String) -> String? {
    let dateFormatter = DateFormatter()
    dateFormatter.dateFormat = "yyyy-MM-dd"
    if let date = dateFormatter.date(from: inputDate) {
        dateFormatter.dateFormat = "dd-MM-yyyy"
        let outputDate = dateFormatter.string(from: date)
        return outputDate
    } else {
        return nil
    }
}
extension UIImageView {
    func loadImage(from urlString: String, placeholder: UIImage? = nil) {
        // Set placeholder image if provided
        self.image = placeholder
        
        // Check for valid URL
        guard let imageURL = URL(string: urlString) else {
            print("Invalid URL: \(urlString)")
            return
        }
        
        // Fetch image data
        URLSession.shared.dataTask(with: imageURL) { [weak self] data, response, error in
            if let error = error {
                print("Error loading image: \(error.localizedDescription)")
                return
            }
            
            guard let data = data, let image = UIImage(data: data) else {
                print("Failed to decode image data.")
                return
            }
            
            // Set the image on the main thread
            DispatchQueue.main.async {
                self?.image = image
                self?.contentMode = .scaleAspectFill // Adjust as needed
                self?.clipsToBounds = true
            }
        }.resume()
    }
}
