//
//  Alert.swift
//  doodleart
//
//  Created by Rezwan on 10/6/25.
//


import Foundation
import UIKit
extension Alert{
    
    class func offline(vc:UIViewController ,  completion: (() -> Void)? = nil){
        let alertController = UIAlertController(title: "USE OFFLINE?".localize(),
                                                message: "Offline usage is for Premium Version only. You can use this app free in online mode or get the Premium Version please.".localize(),
                                                preferredStyle: .alert)
        alertController.addAction(UIAlertAction(title: "Get Premium Version".localize(),
                                                style: .default,
                                                handler: { action in
                                                    completion!()}))
        alertController.addAction(UIAlertAction(title: NSLocalizedString("Cancel", comment: "title"),
                                                style: .default,
                                                handler: nil))
        vc.present(alertController, animated: true, completion: nil)
        
        
    }
    
    class func dailyLimit(vc:UIViewController ,  completion: (() -> Void)? = nil){
        let alertController = UIAlertController(title: "",
                                                message: "You've reached your daily limit of free image. Purchase the Pro Version or try again tomorrow.".localize(),
                                                preferredStyle: .alert)
        alertController.addAction(UIAlertAction(title: "Pro Version".localize(),
                                                style: .default,
                                                handler: { action in
                                                    completion!()}))
        
        alertController.addAction(UIAlertAction(title: "OK".localize(),
                                                style: .default,
                                                handler: nil))
        vc.present(alertController, animated: true, completion: nil)
        
        
    }
    
    
    
    class func info(title:String , message: String, vc:UIViewController) {
        let alertController = UIAlertController(title: title,
                                                message: message,
                                                preferredStyle: .alert)
        alertController.addAction(UIAlertAction(title: "Ok".localize(),
                                                style: .default,
                                                handler: nil))
        vc.present(alertController, animated: true, completion: nil)
    }
    
    
    class func showSetting( message: String, vc:UIViewController) {
        let alertController = UIAlertController(title: "Access Restricted".localize(),
                                                message: message,
                                                preferredStyle: .alert)
        
        alertController.addAction(UIAlertAction(title: "Cancel".localize(), style: .default))
        alertController.addAction(UIAlertAction(title: "Settings".localize(), style: .default, handler: { _ in
            guard let settingsUrl = URL(string: UIApplication.openSettingsURLString) else {
                return
            }
            
            if UIApplication.shared.canOpenURL(settingsUrl) {
                UIApplication.shared.open(settingsUrl)
            }
        }))
        
        vc.present(alertController, animated: true, completion: nil)
    }
    
    
    
    
}
