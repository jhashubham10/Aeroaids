import Foundation

class UserData {
    static let preference = UserDefaults.standard
    
    static let IS_LOGIN: String = "IS_LOGIN"
    static let USER_ID: String = "USER_ID"
    static let TOCKEN_ID: String = "TOCKEN_ID"
    static let ACCESS_TOCKEN: String = "ACCESS_TOCKEN"
     
    static func setIsLogin(_ graphAccount: Bool){
        preference.setValue(graphAccount, forKey: IS_LOGIN)
        preference.synchronize()
    }
    static func getIsLogin() -> Bool?{
        return preference.bool(forKey: IS_LOGIN)
    }
    
    static func setAccountId(_ graphAccount: String){
        preference.setValue(graphAccount, forKey: USER_ID)
        preference.synchronize()
    }
    static func getAccountId() -> String?{
        return preference.string(forKey: USER_ID)
    }
    
    
    static func setAccessToken(_ graphAccount: String){
        preference.setValue(graphAccount, forKey: ACCESS_TOCKEN)
        preference.synchronize()
    }
    static func getAccessToken() -> String?{
        return preference.string(forKey: ACCESS_TOCKEN)
    }
    
    static func setTokenId(_ graphAccount: String){
        preference.setValue(graphAccount, forKey: TOCKEN_ID)
        preference.synchronize()
    }
    
    static func getTokenId() -> String?{
        return preference.string(forKey: TOCKEN_ID)
    }
    
    // Clear All Prefrance Value
    static func clear(){
        
         preference.setValue(nil, forKey: IS_LOGIN)
      
         preference.setValue(nil, forKey: USER_ID)
         preference.setValue(nil, forKey: ACCESS_TOCKEN)
         preference.setValue(nil, forKey: TOCKEN_ID)
      
         UserDefaults.standard.set(nil, forKey: "PINVALUE")
         UserDefaults.standard.set(nil, forKey: _ACCESS_TOKEN)
    
    }
}
