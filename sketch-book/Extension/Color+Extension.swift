//
//  Color+Extension.swift
//  sketch-book-new
//
//  Created by Odyssey Apps on 11/1/22.
//

import Foundation
import UIKit

class SelectColor{
    static var color:UIColor = .clear
    
}


extension UIColor{
    static let brushBackground = UIColor(red: 0, green: 118/255, blue: 183/255, alpha: 1)
    static let menu = UIColor(red: 0, green: 118/255, blue: 183/255, alpha: 1)
    static let colorListBg = UIColor(red: 217/255, green: 218/255, blue: 219/255, alpha: 1)
    static let canvasBg = UIColor(red: 226/255, green: 227/255, blue: 231/255, alpha: 1)
    static let menuSelect = UIColor(red: 0, green: 175/255, blue: 234/255, alpha: 1.0)
    
    
    static let SeparationVerticalColor = UIColor(red: 115/255 ,green: 186/255 ,blue: 244/255 ,alpha: 1)
    static let SelectionColor = UIColor(red: 48/255 ,green: 81/255 ,blue: 114/255 ,alpha: 1)
    static let SectionColor = UIColor(red: 59/255 ,green: 97/255 ,blue: 143/255 ,alpha: 1)
    
    
    func image(size:CGSize = CGSize(width: 1, height: 1))->UIImage?{
        return UIImage(color: self, size: size)
    }
}

extension UIColor {
    convenience init(hue: CGFloat, saturation: CGFloat, lightness: CGFloat, alpha: CGFloat = 1) {
        precondition(0...1 ~= hue &&
                     0...1 ~= saturation &&
                     0...1 ~= lightness &&
                     0...1 ~= alpha, "input range is out of range 0...1")
        
        //From HSL TO HSB ---------
        var newSaturation: CGFloat = 0.0
        
        let brightness = lightness + saturation * min(lightness, 1-lightness)
        
        if brightness == 0 { newSaturation = 0.0 }
        else {
            newSaturation = 2 * (1 - lightness / brightness)
        }
        //---------
        
        self.init(hue: hue, saturation: newSaturation, brightness: brightness, alpha: alpha)
    }
}


extension UIColor{
    
    static let hue = [#colorLiteral(red: 1, green: 0, blue: 0, alpha: 1).cgColor , #colorLiteral(red: 1, green: 0.2509803922, blue: 0, alpha: 1).cgColor , #colorLiteral(red: 1, green: 0.5019607843, blue: 0, alpha: 1).cgColor , #colorLiteral(red: 1, green: 0.7490196078, blue: 0, alpha: 1).cgColor ]
    static let saturation = [#colorLiteral(red: 0.4941176772, green: 0.4941176772, blue: 0.4941176772, alpha: 1).cgColor, #colorLiteral(red: 0.9646686912, green: 0.05819087476, blue: 0.007739581168, alpha: 1).cgColor ]
    static let lightness = [UIColor.black.cgColor,UIColor.white.cgColor]
    
    static let RGB_R = [UIColor.black.cgColor,UIColor.red.cgColor]
    static let RGB_G = [UIColor.black.cgColor,UIColor.green.cgColor]
    static let RGB_B = [UIColor.black.cgColor,UIColor.blue.cgColor]
    
}

extension UIColor{
    func hexString()->String{
        let hsvColor = HSVColor(color: self, colorSpace: .sRGB)
        return hsvColor.rgbColor.hexString
    }
   
}





extension String{
    func hexStringToUIColor () -> UIColor {
        var cString:String = self.trimmingCharacters(in: .whitespacesAndNewlines).uppercased()

        if (cString.hasPrefix("#")) {
            cString.remove(at: cString.startIndex)
        }

        if ((cString.count) != 6) {
            return UIColor.gray
        }

        var rgbValue:UInt64 = 0
        Scanner(string: cString).scanHexInt64(&rgbValue)

        return UIColor(
            red: CGFloat((rgbValue & 0xFF0000) >> 16) / 255.0,
            green: CGFloat((rgbValue & 0x00FF00) >> 8) / 255.0,
            blue: CGFloat(rgbValue & 0x0000FF) / 255.0,
            alpha: CGFloat(1.0)
        )
    }
    
    
    
    func isvalidColor()->Bool{
        guard let regex = try? NSRegularExpression(pattern: "^#?[0-9a-fA-F]{3,6}") else { return false }
        guard regex.numberOfMatches(in: self, range: NSMakeRange(0, self.count)) == 1 else { return false }
        
        return true
    }
}

