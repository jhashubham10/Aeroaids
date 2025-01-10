//
//  ViewController+Extension.swift
//  Tajurba
//  Created by Namrata Bizbrolly on 19/05/23.

import Foundation
import  UIKit


//extension UIApplication {
//    class func topViewController(controller: UIViewController? = UIApplication.shared.keyWindow?.rootViewController) -> UIViewController? {
//        if let navigationController = controller as? UINavigationController {
//            return topViewController(controller: navigationController.visibleViewController)
//        }
//        if let tabController = controller as? UITabBarController {
//            if let selected = tabController.selectedViewController {
//                return topViewController(controller: selected)
//            }
//        }
//        if let presented = controller?.presentedViewController {
//            return topViewController(controller: presented)
//        }
//        return controller
//    }
//}
//MARK: - Storyboard -
enum Storyboard : String {
    case Main
    case ExpenseModule
    case Dashboard
    case Customer
    
}

extension UIViewController {
    
    class var storyboardID : String {
        
        return "\(self)"
    }
    
    func UIColorFromRGB(_ rgbValue: Int) -> UIColor {
        return UIColor(red: ((CGFloat)((rgbValue & 0xFF0000) >> 16))/255.0, green: ((CGFloat)((rgbValue & 0x00FF00) >> 8))/255.0, blue: ((CGFloat)((rgbValue & 0x0000FF)))/255.0, alpha: 1.0)
    }
    
    static func instantiate(fromAppStoryboard appStoryboard: Storyboard) -> Self {
        
        return appStoryboard.viewController(viewControllerClass: self)
    }
    
    func showToast(message : String, font: UIFont) {

        let toastLabel = UILabel(frame: CGRect(x: self.view.frame.size.width/2 - 110, y: self.view.frame.size.height-100, width: 220, height: 35))
        toastLabel.backgroundColor = UIColor.black.withAlphaComponent(0.6)
        toastLabel.textColor = UIColor.white
        toastLabel.font = font
        toastLabel.textAlignment = .center;
        toastLabel.text = message
        toastLabel.alpha = 1.0
        toastLabel.layer.cornerRadius = 10;
        toastLabel.clipsToBounds  =  true
        self.view.addSubview(toastLabel)
        UIView.animate(withDuration: 3.0, delay: 0.1, options: .curveEaseOut, animations: {
             toastLabel.alpha = 0.0
        }, completion: {(isCompleted) in
            toastLabel.removeFromSuperview()
        })
    }
    
    func setGradientBackground(image: UIImageView) {
        let view = UIView(frame: image.frame)
        let gradient = CAGradientLayer()
        gradient.frame = view.frame
        gradient.colors = [UIColor.clear.cgColor, UIColor.black.cgColor]
        gradient.locations = [0.0, 1.0]
        view.layer.insertSublayer(gradient, at: 0)
        image.addSubview(view)
        image.bringSubviewToFront(view)
    }
}


extension Storyboard {
    
    var instance : UIStoryboard {
        
        return UIStoryboard(name: self.rawValue, bundle: Bundle.main)
    }
    
    func viewController<T : UIViewController> (viewControllerClass : T.Type, function : String = #function, line : Int = #line, file : String = #file) -> T {
        
        let storyboardID = (viewControllerClass).storyboardID
        
        
        guard let scene = instance.instantiateViewController(withIdentifier: storyboardID) as? T else {
            
            fatalError("ViewController with identifier \(storyboardID), not found in \(self.rawValue) Storyboard.\nFile : \(file) \nLine Number : \(line) \nFunction : \(function)")
        }
        
        return scene
    }
    
    func initialViewController() -> UIViewController? {
        
        return instance.instantiateInitialViewController()
    }
}

// MARK: - UITableView & UICollectionView

extension UITableView{
    func loadXibForCellResuse(_ identifier: String) -> Void {
        let nib = UINib(nibName: identifier, bundle: nil)
        self.register(nib, forCellReuseIdentifier: identifier)
    }
}
extension UICollectionView{
    func loadXibForCellResuse(_ identifier: String) -> Void {
        let nib = UINib(nibName: identifier, bundle: nil)
        self.register(nib, forCellWithReuseIdentifier: identifier)
        self.register(nib, forSupplementaryViewOfKind: UICollectionView.elementKindSectionHeader, withReuseIdentifier: identifier)
    }
}

// MARK: - UIView
// ==============
extension UIView {
    func roundCorners(corners:UIRectCorner, radius: CGFloat) {
        let rectShape = CAShapeLayer()
        rectShape.bounds = self.frame
        rectShape.position = self.center
        rectShape.path = UIBezierPath(roundedRect: self.bounds, byRoundingCorners: corners, cornerRadii: CGSize(width: radius, height: radius)).cgPath

//         self.layer.backgroundColor = UIColor.green.cgColor
        //Here I'm masking the textView's layer with rectShape layer
         self.layer.mask = rectShape
    }
    
    func roundTwoCorners(cornerRadius: Float, corners:CACornerMask) {
        self.layer.cornerRadius = CGFloat(cornerRadius)
        self.clipsToBounds = true
        if #available(iOS 11.0, *) {
            self.layer.maskedCorners = corners
        } else {
            // Fallback on earlier versions
        }
}
}

//MARK: ---------------UISearchbar
extension UISearchBar {
    
    func setDoneOnKeyboard() {
        let keyboardToolbar = UIToolbar()
        keyboardToolbar.sizeToFit()
        let flexBarButton = UIBarButtonItem(barButtonSystemItem: .flexibleSpace, target: nil, action: nil)
        let doneBarButton = UIBarButtonItem(barButtonSystemItem: .done, target: self, action: #selector(dismissKeyboard))
        keyboardToolbar.items = [flexBarButton, doneBarButton]
        self.inputAccessoryView = keyboardToolbar
    }

  @objc func dismissKeyboard() {
        self.endEditing(true)
    }
}
// MARK: - NSMutableAttributedString
extension NSMutableAttributedString
{
    func convertFontTo(font: UIFont)
    {
        var range = NSMakeRange(0, 0)

        while (NSMaxRange(range) < length)
        {
            let attributes = attributes(at: NSMaxRange(range), effectiveRange: &range)
            if let oldFont = attributes[NSAttributedString.Key.font]
            {
                let newFont = UIFont(descriptor: font.fontDescriptor.withSymbolicTraits((oldFont as AnyObject).fontDescriptor.symbolicTraits)!, size: font.pointSize)
                addAttribute(NSAttributedString.Key.font, value: newFont, range: range)
            }
        }
    }
}

// MARK: - String

extension String {
        
    //MARK: ------------------- For getting youtubeID
        var youtubeID: String? {
            let pattern = "((?<=(v|V)/)|(?<=be/)|(?<=(\\?|\\&)v=)|(?<=embed/))([\\w-]++)"
            let regex = try? NSRegularExpression(pattern: pattern, options: .caseInsensitive)
            let range = NSRange(location: 0, length: count)
            guard let result = regex?.firstMatch(in: self, range: range) else {
                return nil
            }
            return (self as NSString).substring(with: result.range)
        }
    
    //MARK: --------------MULTIPLE STRING
    
    func attributedStringWithColorFont(_ strings: [String], color: UIColor, inputFont:UIFont? ,characterSpacing: UInt? = nil) -> NSAttributedString {
            let attributedString = NSMutableAttributedString(string: self)
            for string in strings {
                let range = (self as NSString).range(of: string)
                attributedString.addAttribute(NSAttributedString.Key.foregroundColor, value: color, range: range)
                if let inputFont = inputFont {
                    attributedString.addAttribute(NSAttributedString.Key.font, value: inputFont, range: range)
                }
            }

            guard let characterSpacing = characterSpacing else {return attributedString}

            attributedString.addAttribute(NSAttributedString.Key.kern, value: characterSpacing, range: NSRange(location: 0, length: attributedString.length))

            return attributedString
        }
    
    func attributedStringWithColor(_ strings: [String], color: UIColor, characterSpacing: UInt? = nil) -> NSAttributedString {
            let attributedString = NSMutableAttributedString(string: self)
            for string in strings {
                let range = (self as NSString).range(of: string)
                attributedString.addAttribute(NSAttributedString.Key.foregroundColor, value: color, range: range)
            }

            guard let characterSpacing = characterSpacing else {return attributedString}

            attributedString.addAttribute(NSAttributedString.Key.kern, value: characterSpacing, range: NSRange(location: 0, length: attributedString.length))

            return attributedString
        }
    
    
    //MARK: ------------------- ForstrikeThrough
    func strikeThrough(lineColor:UIColor,lineThick:Int,textColor:UIColor,font:UIFont) -> NSAttributedString {
        let attributeString =  NSMutableAttributedString(string: self)
        attributeString.addAttribute(NSAttributedString.Key.strikethroughStyle, value: NSUnderlineStyle.single.rawValue, range: NSMakeRange(0,attributeString.length))
        attributeString.addAttribute(NSAttributedString.Key.strikethroughColor, value: lineColor, range: NSMakeRange(0,attributeString.length))

        attributeString.addAttribute(NSAttributedString.Key.strikethroughStyle, value: lineThick, range: NSMakeRange(0, attributeString.length))
        
        attributeString.addAttribute(.foregroundColor, value: textColor, range: NSMakeRange(0,attributeString.length))
        attributeString.addAttribute(.font, value: font, range: NSMakeRange(0,attributeString.length))

        return attributeString
    }
    
    var htmlToAttributedString: NSAttributedString? {
        guard let data = data(using: .utf8) else { return nil }
        do {
            return try NSAttributedString(data: data, options: [.documentType: NSAttributedString.DocumentType.html, .characterEncoding:String.Encoding.utf8.rawValue], documentAttributes: nil)
        } catch {
            return nil
        }
    }
    var htmlToString: String {
        return htmlToAttributedString?.string ?? ""
    }
    

    func localizableString(loc: String) -> String {
        let path = Bundle.main.path(forResource: loc, ofType: "lproj")
        let bundle = Bundle(path: path!)
        return NSLocalizedString(self, tableName: nil, bundle: bundle!, value: "", comment: "")
    }
    
    
    // To Check Whether Email is valid
    func isEmail() -> Bool
    {
        let emailRegex = "[A-Z0-9a-z\\._%+-]+@([A-Za-z0-9-]+\\.)+[A-Za-z]{2,4}" as String
        let emailText = NSPredicate(format: "SELF MATCHES %@",emailRegex)
        let isValid  = emailText.evaluate(with: self) as Bool
        return isValid
    }
    
    
    
    func validateWebsite() -> Bool {
        let websiteFormat = "[w]+[w]+[w]+.[A-Za-z0-9._%+-/]{1,64}."
        let websitePredicate = NSPredicate(format:"SELF MATCHES %@", websiteFormat)
        let isValid  = websitePredicate.evaluate(with: self) as Bool
        return isValid
    }
    
    // To Check Whether Email is valid
    func isValidString() -> Bool
    {
        if self == "<null>" || self == "(null)"
        {
            return false
        }
        return true
    }
    
    // To Check Whether Phone Number is valid
    func isPhoneNumber() -> Bool
    {
        if self.isStringEmpty()
        {
            return false
        }
        let phoneRegex = "^\\d{10}$"
        let phoneText = NSPredicate(format: "SELF MATCHES %@", phoneRegex)
        let isValid = phoneText.evaluate(with: self) as Bool
        return isValid
    }
    
    func isValidZipCode() -> Bool{
        if self.isStringEmpty(){ return false }
//        let phoneRegex = "^[0-9]{4}-\\d{5}$|^[0-9]{6}$"
//        let phoneText = NSPredicate(format: "SELF MATCHES %@", phoneRegex)
//        let isValid = phoneText.evaluate(with: self) as Bool
        return self.count <= 10 && self.count >= 5
    }
    
    
    
    
    func trimAll()->String
    {
        return self.trimmingCharacters(in: CharacterSet.whitespacesAndNewlines)
    }
    
    // To Check Whether URL is valid
    func isURL() -> Bool
    {
        let urlRegex = "(http|https)://((\\w)*|([0-9]*)|([-|_])*)+([\\.|/]((\\w)*|([0-9]*)|([-|_])*))+" as String
        let urlText = NSPredicate(format: "SELF MATCHES %@", urlRegex)
        let isValid = urlText.evaluate(with: self) as Bool
        return isValid
    }
    
    // To Check Whether Image URL is valid
    func isImageURL() -> Bool
    {
        if self.isURL()
        {
            if self.range(of: ".png") != nil || self.range(of: ".jpg") != nil || self.range(of: ".jpeg") != nil
            {
                return true
            }
            else
            {
                return false
            }
        }
        else
        {
            return false
        }
    }
    
    static func getString(_ message: Any?) -> String
    {
        guard let strMessage = message as? String else
        {
            guard let doubleValue = message as? Double else
            {
                guard let intValue = message as? Int else
                {
                    guard let int64Value = message as? Int64 else
                    {
                        return ""
                    }
                    return String(int64Value)
                }
                return String(intValue)
            }
            
            let formatter = NumberFormatter()
            formatter.minimumFractionDigits = 0
            formatter.maximumFractionDigits = 2
            formatter.minimumIntegerDigits = 1
            guard let formattedNumber = formatter.string(from: NSNumber(value: doubleValue)) else
            {
                return ""
            }
            return formattedNumber
        }
        return strMessage.stringByTrimmingWhiteSpaceAndNewLine()
    }
    
    
    var doubleValue: Double?
    {
        if let number = NumberFormatter().number(from: self)
        {
            return number.doubleValue
        }
        
        return nil
    }
    
    
    
    static func getLength(_ message: Any?) -> Int
    {
        return String.getString(message).stringByTrimmingWhiteSpaceAndNewLine().count
    }
    
    func converIntoCurrencey() -> String {
        
        let formatter = NumberFormatter()
        formatter.currencyCode = Locale.current.currencyCode
        formatter.numberStyle = .currency
        if let formattedTipAmount = formatter.string(from: NSNumber.getNSNumber(message: self)) {
            return formattedTipAmount
        }
        return ""
    }
    
    
    
    
    func toBool() -> Bool
    {
        return (self == "0" || self == "" || self.lowercased() == "false") ?  false : true
    }
    
    
    static func checkForValidNumericString(_ message: AnyObject?) -> Bool
    {
        guard let strMessage = message as? String else
        {
            return true
        }
        
        if strMessage == "" || strMessage == "0"
        {
            return true
        }
        
        return false
    }
    
    
    // To Check Whether String is empty
    func isStringEmpty() -> Bool
    {
        return self.stringByTrimmingWhiteSpace().count == 0 ? true : false
    }
    
    mutating func removeSubString(subString: String) -> String
    {
        if self.contains(subString)
        {
            guard let stringRange = self.range(of: subString) else { return self }
            return self.replacingCharacters(in: stringRange, with: "")
        }
        return self
    }
    
    /*
     // To check whether String contains Only Letters
     func stringContainsOnlyLetters() -> Bool
     {
     let characterSet = NSCharacterSet.letterCharacterSet()
     return self.rangeOfCharacterFromSet(characterSet) != nil ? true : false
     }
     
     // To check whether String contains Only Numbers
     func stringContainsOnlyNumbers() -> Bool
     {
     let characterSet = NSCharacterSet.decimalDigitCharacterSet()
     return self.rangeOfCharacterFromSet(characterSet) != nil ? true : false
     }
     */
    
    // Get string by removing White Space & New Line
    func stringByTrimmingWhiteSpaceAndNewLine() -> String
    {
        return self.trimmingCharacters(in: NSCharacterSet.whitespacesAndNewlines)
    }
    
    // Get string by removing White Space
    func stringByTrimmingWhiteSpace() -> String
    {
        return self.trimmingCharacters(in: NSCharacterSet.whitespaces)
    }
    
    func getSubStringFrom(begin: NSInteger, to end: NSInteger) -> String
    {
        //var strRange = begin..<end
        //let str = self.substringWithRange(strRange)
        return ""
    }
    
    func toInt() -> Int
    {
        return Int(self) ?? 0
    }
    
    
    init(any anyValue:Any?)
    {
        self = ""
        
        if let str = anyValue as? String
        {
            self = String(format: "%@", str).trimmingCharacters(in: CharacterSet.whitespacesAndNewlines)
        }
        else if let num = anyValue as? NSNumber
        {
            self = String(format: "%@", num).trimmingCharacters(in: CharacterSet.whitespacesAndNewlines)
        }
    }
    
    
    func contains(ignoreCase arrString: [String]?) -> Bool {
        
        guard let arrString = arrString else {
            
            return false
        }
        
        return arrString.filter { self.lowercased().contains(ignoreCase: $0.lowercased()) }.count > 0
    }
    
    //case insensitive contains
    func contains(ignoreCase aString: String?) -> Bool {
        
        guard let aString = aString else {
            
            return false
        }
        
        return (self.lowercased().range(of: aString.lowercased()) != nil) ? true : false
    }
    
    var isNumber: Bool {
        return !isEmpty && rangeOfCharacter(from: CharacterSet.decimalDigits.inverted) == nil
    }
    
    //MARK: --for valid urls checking--
    private func matches(pattern: String) -> Bool {
        let regex = try! NSRegularExpression(
            pattern: pattern,
            options: [.caseInsensitive])
        return regex.firstMatch(
            in: self,
            options: [],
            range: NSRange(location: 0, length: utf16.count)) != nil
    }
    
    func isValidURL() -> Bool {
//        guard let url = URL(string: self) else { return false }

        let urlHasHttpPrefix = self.hasPrefix("http://")
        let urlHasHttpsPrefix = self.hasPrefix("https://")
        let validUrlString = (urlHasHttpPrefix || urlHasHttpsPrefix) ? self : "http://\(self)"
        
        guard let url = URL(string: validUrlString) else { return false }

        if !UIApplication.shared.canOpenURL(url) {
            return false
        }
        let urlRegEx = #"^(https?://)?([\w-]+.)+[\w-]+(/[\w- ;,./?%&=]*)?$"#
        let urlPredicate = NSPredicate(format:"SELF MATCHES %@", urlRegEx)
        return urlPredicate.evaluate(with: self)
//
//        let urlPattern = "^(http|https|ftp)\\://([a-zA-Z0-9\\.\\-]+(\\:[a-zA-Z0-9\\.&amp;%\\$\\-]+)*@)*((25[0-5]|2[0-4][0-9]|[0-1]{1}[0-9]{2}|[1-9]{1}[0-9]{1}|[1-9])\\.(25[0-5]|2[0-4][0-9]|[0-1]{1}[0-9]{2}|[1-9]{1}[0-9]{1}|[1-9]|0)\\.(25[0-5]|2[0-4][0-9]|[0-1]{1}[0-9]{2}|[1-9]{1}[0-9]{1}|[1-9]|0)\\.(25[0-5]|2[0-4][0-9]|[0-1]{1}[0-9]{2}|[1-9]{1}[0-9]{1}|[0-9])|localhost|([a-zA-Z0-9\\-]+\\.)*[a-zA-Z0-9\\-]+\\.(com|edu|gov|int|mil|net|org|biz|arpa|info|name|pro|aero|coop|museum|[a-zA-Z]{2}))(\\:[0-9]+)*(/($|[a-zA-Z0-9\\.\\,\\?\\'\\\\\\+&amp;%\\$#\\=~_\\-]+))*$"
//        return self.matches(pattern: urlPattern)
    }
    
    //MARK: ----------------- USED FOR WORD COUNT
    var wordCount:Int{
            let chararacter = CharacterSet.whitespacesAndNewlines.union(.punctuationCharacters)
            let comps = components(separatedBy: chararacter)
            let words = comps.filter { !$0.isEmpty }
            return words.count
        }
    
    var getFirstLettersFromString: String {
        let words = self.components(separatedBy: " ")
        let result = words.map({$0.prefix(1).uppercased()}).joined()
        return result
    }
    
    func calculateNumberOfLines(forText text: String, inLabel label: UILabel) -> Int {
        label.text = text
        label.numberOfLines = 0
        label.lineBreakMode = .byWordWrapping
        label.sizeToFit()
        
        let numberOfLines = Int(label.frame.height / label.font.lineHeight)
        return numberOfLines
    }

}

extension NSNumber
{
    static func getNSNumber(message: Any?) -> NSNumber
    {
        guard let number = message as? NSNumber else
        {
            guard let strNumber = message as? String else
            {
                return 0
            }
            guard let intNumber = Int(strNumber) else
            {
                guard let doubleNumber = Double(strNumber) else
                {
                    return 0
                }
                return NSNumber(value: Double(doubleNumber))
            }
            return NSNumber(value: Int(intNumber))
        }
        return number
    }
}


extension Int
{
    static func getInt(_ value: Any?) -> Int
    {
        guard let intValue = value as? Int else
        {
            let strInt = String.getString(value)
            guard let intValueOfString = Int(strInt) else {
                guard let doubleValueOfString = Double(strInt)
                else {
                    return 0
                }
                return Int(doubleValueOfString)
            }
            return intValueOfString
        }
        return intValue
    }
    
    func toCGFloat() -> CGFloat
    {
        return CGFloat(self)
    }
    
    func toBool() -> Bool
    {
        return self == 0 ? false : true
    }
    
    func toString(changeToDoubleDigit:Bool = false) -> String {
        
        let number = NSNumber(integerLiteral: self)
        let str = String(format:"%@",number).trimAll()
        
        return ((self < 10 && self > 0 && changeToDoubleDigit) ? "0\(str)" : str)
    }
}

//MARK: - Double
extension Double
{
    
    
        var convert_TwoZeroAfterPoint:String{
            return String(format: "%.2f",self)

        }
    
    static func getDouble(_ value: Any?) -> Double
    {
        guard let doubleValue = value as? Double else
        {
            let strDouble = String(any:value)
            guard let doubleValueOfString = Double(strDouble) else { return 0.0 }
            
            return doubleValueOfString
        }
        
        return doubleValue
    }
}

//MARK: - Bool
extension Bool
{
    static func getBool(_ value: Any?) -> Bool
    {
        guard let boolValue = value as? Bool else
        {
            let strBool = String.getString(value)
            guard let boolValueOfString = Bool(strBool) else { return false }
            
            return boolValueOfString
        }
        return boolValue
    }
}
extension UIImage{
    func convertBase64StringToImage(imageBase64String:String) -> UIImage {
        let imageData = Data.init(base64Encoded: imageBase64String, options: .init(rawValue: 0))
        let image = UIImage(data: imageData!)
        return image ?? #imageLiteral(resourceName: "ic_scan")
    }
}

//MARK: - Extension UITableView -

extension UITableView {
    
    func cellClass<T : UITableViewCell> (_ cell: T.Type, with indexPath: IndexPath, function : String = #function, line : Int = #line, file : String = #file) -> T {
        
        guard let scene = self.dequeueReusableCell(withIdentifier: cell.identifier, for: indexPath) as? T else {
            
            fatalError("Cell with identifier \(cell.identifier), not found in.\nFile : \(file) \nLine Number : \(line) \nFunction : \(function)")
            
        }
        
        return scene
    }
    
    /**
     * Here We are showing the No records Label pass Your Text
     */
    func noRecordsMessage(_ message: String?)
    {
//        let messageLabel = UILabel(frame: CGRect(x:40,y:0,width:self.bounds.size.width - 40, height:self.bounds.size.height ))
//        messageLabel.text = String.getString(message)
//        messageLabel.textColor = AppColor.app_Gray
//        messageLabel.numberOfLines = 0;
//        messageLabel.textAlignment = .center;
//        messageLabel.sizeToFit()
//          messageLabel.font = AppFont.font(type: .clanPro_Medium, size: 16.0) 
//        self.backgroundView = messageLabel;
//        self.separatorStyle = .none;
    }
    
    
    func loadXibForCellResuse(_ identifier: String?) -> Void {
        
        let nib = UINib(nibName: String.getString(identifier), bundle: nil)
        self.register(nib, forCellReuseIdentifier: String.getString(identifier))
    }
    
    
    func loadXibForHeader(_ identifier: String?) -> Void {
        let nib = UINib(nibName: String.getString(identifier), bundle: nil)
        self.register(nib, forHeaderFooterViewReuseIdentifier: String.getString(identifier))
    }
    
    
    func numberOfRows(_ row: Int?, message: String?) -> Int {
        
        if Int.getInt(row) > 0
        {
            self.removeEmptyMessage()
            return Int.getInt(row)
            
        } else {
            noRecordsMessage(message)
            return 0
        }
        
        
    }
    
    func numberOfSection(_ section: Int?, message: String?) -> Int {
        
        if Int.getInt(section) > 0
        {
            self.removeEmptyMessage()
            return Int.getInt(section)
        } else {
            self.removeEmptyMessage()
            noRecordsMessage(message)
            return 0
        }
    }
    
    
    
    func scrollToLastIndex() -> Void {
        
        if self.contentSize.height > self.frame.size.height {
            let height = self.contentSize.height - self.frame.size.height
            self.contentOffset = CGPoint.init(x: 0, y: height)
        }
    }
    
    func scrollToBottom(row:Int,section:Int){
        DispatchQueue.main.async {
            let indexPath = IndexPath(row: row, section: section)
            self.scrollToRow(at: indexPath, at: .bottom, animated: true)
        }
    }
    
    
    //Get Last row in Section
    
    func isLastRow(_ indexPath: IndexPath) -> Bool {
        let totalRow = self.numberOfRows(inSection: indexPath.section)
        
        if(indexPath.row == totalRow - 1) {
            return true
        }
        
        return false
    }
    
    func reloadDataInMainThread() -> Void {
        DispatchQueue.main.async {
            self.reloadData()
        }
    }
    
    private func indexPathForLastRow() -> IndexPath {
        return IndexPath(row: numberOfRows(inSection: numberOfSections - 1) - 1, section: numberOfSections - 1)
    }
    
    
    // Remove Message Label
    func removeEmptyMessage() {
        self.backgroundView = nil
    }
}

extension UITableViewCell {
    
    static var identifier:String {
        return String(describing:self)
    }
}

extension UIViewController {
    
    var isRootController: Bool {
        return (self.navigationController?.viewControllers.count ?? 0) == 1
    }

    static func getControllerObject<T : UIViewController>(storyboard: String, type: T.Type ) -> T {
        let storyboard = UIStoryboard(name: storyboard, bundle: nil)
        let controller = storyboard.instantiateViewController(withIdentifier: self.storyboardID) as! T
        return controller
    }
    
    static func getController(storyboard: Storyboard) -> Self {
        return getControllerObject(storyboard: storyboard.rawValue, type: self)
    }
    
//    static func topController() -> UIViewController? {
//        return topController(of: (UIApplication.shared.delegate as? AppDelegate)?.window?.rootViewController)
//    }
    
//    static func topController(of controller: UIViewController?) -> UIViewController? {
//        guard let nav = controller as? UINavigationController else {
//            guard let tabbar = controller as? UITabBarController else {
//                guard let drawer = controller as? KYDrawerController else {
//                    if let presentedController = controller?.presentedViewController {
//                        return topController(of: presentedController)
//                    } else {
//                        return controller
//                    }
//                }
//                return topController(of: drawer.mainViewController)
//            }
//            return topController(of:tabbar.selectedViewController)
//        }
//        return topController(of: nav.topViewController)
//    }
    
//    static func getVisibleController() -> UIViewController? {
//        let controller = (UIApplication.shared.delegate as? AppDelegate)?.window?.rootViewController
//        return visibleController(rootController: controller)
//    }
    
//    static func visibleController(rootController: UIViewController?) -> UIViewController? {
//        return topController(of: rootController)
//    }
    
    func pushController(storyboard: Storyboard, controllerType type: UIViewController.Type) {
        let controller = type.self.getController(storyboard: storyboard)
        self.pushController(controller: controller)
    }
    
//    func pushController(storyboard: Storyboard, controllerType type: UIViewController.Type) {
//        let controller = type.self.getController(storyboard: storyboard)
//        self.pushController(controller: controller)
//    }
    
    func pushController(controller: UIViewController) {
//        let transition              = CATransition()
//        transition.duration         = 0.35
//        transition.timingFunction   = CAMediaTimingFunction(name: CAMediaTimingFunctionName.easeInEaseOut)
//        transition.type             = CATransitionType.push
//        transition.subtype          = AppSharedModel.shared.language == .arabic ? CATransitionSubtype.fromLeft : .fromRight
//        self.navigationController?.view.layer.removeAllAnimations()
//        self.navigationController?.view.layer.add(transition, forKey: kCATransition)
        self.navigationController?.pushViewController(controller, animated: true)
    }
    
    func popToController<T: UIViewController>(controllerType: T.Type) {
        let controllers = (self.navigationController?.viewControllers ?? []).reversed()
        for controller in controllers {
            if controller.isKind(of: controllerType) {
                self.navigationController?.popToViewController(controller, animated: true)
                break
            }
        }
    }
    
    func showPopUp(storyboard: Storyboard, controllerType type: UIViewController.Type) {
        let controller = type.self.getController(storyboard: storyboard)
        self.showPopUp(controller)
    }
    
    func showPopUp(_ controller: UIViewController) {
        controller.modalTransitionStyle     = UIModalTransitionStyle.crossDissolve
        controller.modalPresentationStyle   = UIModalPresentationStyle.overFullScreen
        controller.view.backgroundColor     = UIColor.darkGray.withAlphaComponent(0.5)
        self.present(controller, animated: true, completion: nil)
    }
}



//kydrawercontroller
//extension UIViewController {
//    func showSidebar() {
//        guard let controller = kSharedAppDelegate.window?.rootViewController as? KYDrawerController else { return}
//        controller.drawerWidth = UIScreen.main.bounds.width - 60
//        controller.drawerDirection = .left
//        controller.setDrawerState(.opened, animated: true)
//    }
//
//    func hideSidebar() {
//        guard let controller = kSharedAppDelegate.window?.rootViewController as? KYDrawerController else { return}
//        controller.setDrawerState(.closed, animated: true)
//    }
//
//    //kydrawer controller
//    func showController(storyboard: Storyboard, controllerType type: UIViewController.Type) {
//        let controller = type.self.getController(storyboard: storyboard)
//        self.showController(controller: controller)
//    }
//
//    func showController(controller: UIViewController) {
//        guard let kyDrawer = self.navigationController?.parent as? KYDrawerController,
//            let mainNavController = kyDrawer.mainViewController as? UINavigationController else {return}
//        self.hideSidebar()
//        mainNavController.pushViewController(controller, animated: true)
//    }
//
//
//
//}

