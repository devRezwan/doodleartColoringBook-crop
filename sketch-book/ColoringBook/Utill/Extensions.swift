//
//  Extensions.swift
//  doodleart
//
//  Created by Rezwan on 10/8/25.
//



import Foundation
import UIKit

extension UIColor {
    public convenience init?(hexString: String) {
        let r, g, b: CGFloat
        
        if hexString.hasPrefix("#") {
            let start = hexString.index(hexString.startIndex, offsetBy: 1)
            let hexColor = hexString.substring(from: start)
            
            if hexColor.count == 6 {
                let scanner = Scanner(string: hexColor)
                var hexNumber: UInt64 = 0
                
                if scanner.scanHexInt64(&hexNumber) {
                    r = CGFloat((hexNumber & 0xff0000) >> 16) / 255//16~24
                    g = CGFloat((hexNumber & 0x00ff00) >> 8) / 255//8~16
                    b = CGFloat(hexNumber & 0x0000ff) / 255// ~8
                    //a = CGFloat(hexNumber & 0x000000ff) / 255
                    
                    self.init(red: r, green: g, blue: b, alpha: 1.0)
                    return
                }
            }
        }
        
        return nil
    }
}
extension UIColor {
    func toHexString() -> String {
        var r:CGFloat = 0
        var g:CGFloat = 0
        var b:CGFloat = 0
        var a:CGFloat = 0
        
        getRed(&r, green: &g, blue: &b, alpha: &a)
        
        let rgb:Int = (Int)(r*255)<<16 | (Int)(g*255)<<8 | (Int)(b*255)<<0
        
        return String(format:"#%06x", rgb)
    }
}

extension UIColor {
    
    func lighter(by percentage:CGFloat=30.0) -> UIColor? {
        return self.adjust(by: abs(percentage) )
    }
    
    func darker(by percentage:CGFloat=30.0) -> UIColor? {
        return self.adjust(by: -1 * abs(percentage) )
    }
    func adjust(by percentage:CGFloat=30.0) -> UIColor? {
        var r:CGFloat=0, g:CGFloat=0, b:CGFloat=0, a:CGFloat=0;
        if(self.getRed(&r, green: &g, blue: &b, alpha: &a)){
            return UIColor(red: min(r + percentage/100, 1.0),
                           green: min(g + percentage/100, 1.0),
                           blue: min(b + percentage/100, 1.0),
                           alpha: 0.5)
        }else{
            return nil
        }
    }
}

extension UIView{
//    func renderBitmap(size:CGSize)-> UIImage? {
//        var data:[UInt8]?
//          
//           
//           let width = UInt(size.width)
//           let height = UInt(size.height)
//           
//           if  data == nil {
//               data = [UInt8](repeating: UInt8(255), count: Int(width * height) * 4)
//           }
//
//           var p = 0.0
//           var q = 0.0
//           var t = 0.0
//
//           var i = 0
//           //_ = 255
//           var double_v:Double = 0
//           var double_s:Double = 0
//           let widthRatio:Double = 360 / Double(size.width)
//           var d = data!
//           for hi in 0..<Int(size.width) {
//               let double_h:Double = widthRatio * Double(hi) / 60
//               let sector:Int = Int(floor(double_h))
//               let f:Double = double_h - Double(sector)
//               let f1:Double = 1.0 - f
//               double_v = Double(1)
//               double_s = Double(1)
//               p = double_v * (1.0 - double_s) * 255
//               q = double_v * (1.0 - double_s * f) * 255
//               t = double_v * ( 1.0 - double_s  * f1) * 255
//               let v255 = double_v * 255
//               i = hi * 4
//               switch(sector) {
//               case 0:
//                   d[i+1] = UInt8(v255)
//                   d[i+2] = UInt8(t)
//                   d[i+3] = UInt8(p)
//               case 1:
//                   d[i+1] = UInt8(q)
//                   d[i+2] = UInt8(v255)
//                   d[i+3] = UInt8(p)
//               case 2:
//                   d[i+1] = UInt8(p)
//                   d[i+2] = UInt8(v255)
//                   d[i+3] = UInt8(t)
//               case 3:
//                   d[i+1] = UInt8(p)
//                   d[i+2] = UInt8(q)
//                   d[i+3] = UInt8(v255)
//               case 4:
//                   d[i+1] = UInt8(t)
//                   d[i+2] = UInt8(p)
//                   d[i+3] = UInt8(v255)
//               default:
//                   d[i+1] = UInt8(v255)
//                   d[i+2] = UInt8(p)
//                   d[i+3] = UInt8(q)
//               }
//           }
//           var sourcei = 0
//           for v in 1..<Int(size.height) {
//               for s in 0..<Int(size.width) {
//                   sourcei = s * 4
//                   i = (v * Int(width) * 4) + sourcei
//                   d[i+1] = d[sourcei+1]
//                   d[i+2] = d[sourcei+2]
//                   d[i+3] = d[sourcei+3]
//               }
//           }
//           let colorSpace = CGColorSpaceCreateDeviceRGB()
//           let bitmapInfo = CGBitmapInfo(rawValue: CGImageAlphaInfo.premultipliedFirst.rawValue)
//
//           let provider = CGDataProvider(data: Data(bytes: d, count: d.count * MemoryLayout<UInt8>.size) as CFData)
//           let cgimg = CGImage(width: Int(width), height: Int(height), bitsPerComponent: 8, bitsPerPixel: 32, bytesPerRow: Int(width) * Int(MemoryLayout<UInt8>.size * 4),
//               space: colorSpace, bitmapInfo: bitmapInfo, provider: provider!, decode: nil, shouldInterpolate: true, intent: CGColorRenderingIntent.defaultIntent)
//           
//           
//           return UIImage(cgImage: cgimg!)
//           
//       }
}


//extension UIColor{
//    
//    static let hue = [#colorLiteral(red: 1, green: 0, blue: 0, alpha: 1).cgColor , #colorLiteral(red: 1, green: 0.2509803922, blue: 0, alpha: 1).cgColor , #colorLiteral(red: 1, green: 0.5019607843, blue: 0, alpha: 1).cgColor , #colorLiteral(red: 1, green: 0.7490196078, blue: 0, alpha: 1).cgColor ]
//    static let saturation = [#colorLiteral(red: 0.4941176772, green: 0.4941176772, blue: 0.4941176772, alpha: 1).cgColor, #colorLiteral(red: 0.9646686912, green: 0.05819087476, blue: 0.007739581168, alpha: 1).cgColor ]
//    static let lightness = [UIColor.black.cgColor,UIColor.white.cgColor]
//    
//    static let RGB_R = [UIColor.black.cgColor,UIColor.red.cgColor]
//    static let RGB_G = [UIColor.black.cgColor,UIColor.green.cgColor]
//    static let RGB_B = [UIColor.black.cgColor,UIColor.blue.cgColor]
//    
//}


//extension String{
//    func localize()->String{
//        return NSLocalizedString("\(self)", comment: "title")
//    }
//}
