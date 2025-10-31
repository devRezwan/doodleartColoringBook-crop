//
//  Constant.swift
//  sketch-book-new
//
//  Created by Odyssey Apps on 11/1/22.
//

import Foundation
import UIKit

let appDelegate             = UIApplication.shared.delegate as! AppDelegate

var exportSize = 3500


enum AdMob{
    
    // MARK: TEST ID
    /*
    // Eraser Alert Eraser Button
    static let clearAdId = "ca-app-pub-3940256099942544/4411468910"
    // Background Edit Done Button
    static let backgroundEditAdId = "ca-app-pub-3940256099942544/4411468910"
    */
    
    // MARK: ORIGINAL ID
    
     
//     // Eraser Alert Eraser Button
//     static let clearAdId = "ca-app-pub-9079664095868787/9470867778"
//     
//     // Background Edit Done Button
//     static let backgroundEditAdId = "ca-app-pub-9079664095868787/8236015024"
     
     
}

//class AppLovin{
//    // Eraser Alert Eraser Button
//    static let clearAdId = "af583a9aa324158e"
//    
//    // Background Edit Done Button
//    static let backgroundEditAdId = "af583a9aa324158e"
//}


@objc class Unity : NSObject{
    // Eraser Alert Eraser Button
    static let clearAdId = "wmgt0712uuux8ju4"
    
    // Background Edit Done Button
    static let backgroundEditAdId = "wmgt0712uuux8ju4"
    
    
    // taping op coloring image(ColoringBook)
    @objc static let ImageSelection = "wmgt0712uuux8ju4"
    
    
    // before save & share(ColoringBook)
    @objc static let ColoringDone = "wmgt0712uuux8ju4"
}



struct Devices {
    static var openColorPicker = false
    
    static let Height                        = UIScreen.main.bounds.size.height
    static let Width                         = UIScreen.main.bounds.size.width
    static let topSafeArea                   = UIApplication.shared.keyWindow?.safeAreaInsets.top ?? 0.0
    static let bottomSafeArea                = UIApplication.shared.keyWindow?.safeAreaInsets.bottom ?? 0.0
    
    static let leftSafeArea                   = UIApplication.shared.keyWindow?.safeAreaInsets.left ?? 0.0
    static let rightSafeArea                = UIApplication.shared.keyWindow?.safeAreaInsets.right ?? 0.0
    static let isIphone                      = UIDevice.current.userInterfaceIdiom == .phone
    static let isPad                         = UIDevice.current.userInterfaceIdiom == .pad
    static let isIphoneX                     = topSafeArea > 20
    
   
    
}


extension UIDevice {
    func checkIfHasDynamicIsland() -> Bool {
        if let simulatorModelIdentifier = ProcessInfo().environment["SIMULATOR_MODEL_IDENTIFIER"] {
            let nameSimulator = simulatorModelIdentifier
            return nameSimulator == "iPhone15,2" || nameSimulator == "iPhone15,3" ? true : false
        }
        
        var sysinfo = utsname()
        uname(&sysinfo) // ignore return value
        let name =  String(bytes: Data(bytes: &sysinfo.machine, count: Int(_SYS_NAMELEN)), encoding: .ascii)!.trimmingCharacters(in: .controlCharacters)
        return name == "iPhone15,2" || name == "iPhone15,3" ? true : false
    }
}


class Limit: NSObject{
    
    static let infinity = 10000
    static let  openFont = 10
    static let  openTextColor = 20
    static let  openTextBg = 20
    
    static let  openQuotes = 20
    static let  openQuotesColor = 20
    
    static let  openGradient = 10
    static let  openPattern = 20
    static let  openBackgroundColor = 10
    
    static let  openShape = 10
    static let  openColorPalet = 3
}

func isPurchase(_ id:String! = nil)->Bool{
    //return true
    
    if id == nil{
        return UserDefaults.standard.bool(forKey: MONTH_KEY) || UserDefaults.standard.bool(forKey: YEAR_KEY)
    }else{
        return UserDefaults.standard.bool(forKey: MONTH_KEY) || UserDefaults.standard.bool(forKey: id)
    }
    
}

class TextColor: NSObject{
    
    static let  backgroundColor = DataAssets.TEXT_BACKGROUND_COLORS
    static var  backgroundColorIndex = 0
    
}





class AppImage{
    static var colorSelect:UIImage = {
        let view = UIView(frame: CGRect(origin: .zero, size: CGSize(width: 50, height: 50)))
        let borderView = UIView(frame: CGRect(origin: .zero, size: CGSize(width: 40, height: 40)))
        view.addSubview(borderView)
        borderView.layer.borderWidth = 6
        borderView.layer.borderColor = UIColor.colorListBg.cgColor
        borderView.layer.cornerRadius = 20
        borderView.center = view.center
        
        
        return view.image()!
        
    }()
}



extension NSLayoutConstraint {
    /**
     Change multiplier constraint

     - parameter multiplier: CGFloat
     - returns: NSLayoutConstraint
    */
    func setMultiplier(multiplier:CGFloat) -> NSLayoutConstraint {

        NSLayoutConstraint.deactivate([self])

        let newConstraint = NSLayoutConstraint(
            item: firstItem,
            attribute: firstAttribute,
            relatedBy: relation,
            toItem: secondItem,
            attribute: secondAttribute,
            multiplier: multiplier,
            constant: constant)

        newConstraint.priority = priority
        newConstraint.shouldBeArchived = self.shouldBeArchived
        newConstraint.identifier = self.identifier

        NSLayoutConstraint.activate([newConstraint])
        return newConstraint
    }
}
