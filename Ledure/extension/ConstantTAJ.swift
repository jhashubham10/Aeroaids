//
//  Constant.swift
//  Tajurba
//  Created by Namrata Bizbrolly on 19/05/23.

import Foundation
import UIKit

let KAppDelegate = UIApplication.shared.delegate as! AppDelegate
let ksize         = UIScreen.main.bounds.size
let appLocale                   =  "locale"
let kDeviceToken                = "deviceToken"
let kIsUserLoggedIn             = "isUserLoggedIn"
let kAccessToken                = "access_token"
let kRefreshToken               = "refresh_token"
let kUserDetails                = "userDetails"
let kUserPermission             = "userPermission"

var isIPhone6plus: Bool {return (UIScreen.main.scale > 2.9)}
var isIPhone: Bool {return (UIDevice.current.userInterfaceIdiom == .phone)}
var isIPhone6: Bool {return (isIPhone && UIScreen.main.bounds.size.height == 667.0)}
var isIPhone5: Bool {return (isIPhone && UIScreen.main.bounds.size.height == 568.0)}


//let kNavTitleColor = AppColor.app_BlackPrimary
//let kMediumFont = UIFont(name: "FFClanProMedium.TTF", size: 16)!
//FFClanProMedium.TTF
//let kappColorBg = #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)
//let appColor = UIColor(red: 239, green: 27, blue: 122, alpha: 1)
let kNavBarFont = UIFont(name: "AvenirNext-DemiBold", size: 19)!
//let kFsCalenderTitleFont = UIFont(name: "AvenirNext-DemiBold", size: 16)!
//
//let kRegularFont = UIFont(name: "AvenirNext-Regular", size: 16)!
//let kRegularSmallFont = UIFont(name: "AvenirNext-Regular", size: 14)!
//let kSemiBold = UIFont(name: "AvenirNext-DemiBold", size: 16)!
//let kLargeFontBold = UIFont(name: "AvenirNext-DemiBold", size: 19)!

var kSharedAppDelegate:AppDelegate  { return (UIApplication.shared.delegate as! AppDelegate) }
let kSharedUserDefaults = UserDefaults.standard

