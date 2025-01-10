//
//  UIColor+Theme.swift
//  BridgeSales
//
//  Created by Vijay on 12/08/21.
//
import Foundation
import UIKit


extension UIColor{
    
    fileprivate static func rgba(_ r: CGFloat, _ g: CGFloat, _ b: CGFloat, _ a: CGFloat) -> UIColor {
        return UIColor(red: r/255, green: g/255, blue: b/255, alpha: a)
    }
    
    fileprivate static func rgb(_ r: CGFloat, _ g: CGFloat, _ b: CGFloat) -> UIColor {
        return rgba(r, g, b, 1.0)
    }
    
    static let App_BlueColor = rgb(11, 181, 255)
    static let App_Dark_BlueColor = rgb(0, 112, 147)
    static let App_TransparentBlackColor = rgba(0, 0, 0, 0.5)
    static let App_ExtraLightGrayColor = rgb(218,222,229)
    static let App_LightGrayColor = rgb(218,222,239)
 
    func toHexString() -> String {
        var r:CGFloat = 0
        var g:CGFloat = 0
        var b:CGFloat = 0
        var a:CGFloat = 0

        getRed(&r, green: &g, blue: &b, alpha: &a)

        let rgb:Int = (Int)(r*255)<<16 | (Int)(g*255)<<8 | (Int)(b*255)<<0

        return NSString(format:"#%06x", rgb) as String
    }

    convenience init(red: Int, green: Int, blue: Int) {
        assert(red >= 0 && red <= 255, "Invalid red component")
        assert(green >= 0 && green <= 255, "Invalid green component")
        assert(blue >= 0 && blue <= 255, "Invalid blue component")

        self.init(red: CGFloat(red) / 255.0, green: CGFloat(green) / 255.0, blue: CGFloat(blue) / 255.0, alpha: 1.0)
    }
}


extension UIColor {
    static var random: UIColor {
    // Seed (only once)
    srand48(Int(arc4random()))
    return UIColor(red: CGFloat(drand48()), green: CGFloat(drand48()), blue: CGFloat(drand48()), alpha: 1.0)
    
    }
    
}
