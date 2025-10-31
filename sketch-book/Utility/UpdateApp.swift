//
//  UpdateApp.swift
//  QRcode
//
//  Created by Rafsan on 9/26/22.
//  Copyright © 2022 Odyssey Apps Ltd. All rights reserved.
//

import Foundation
import UIKit
import StoreKit

class UpdateApp{
    static let update = Notification.Name(rawValue: "isupdate")
    
    static let updateBackground = Notification.Name(rawValue: "isupdateBackground")
    
    class func isUpdateAvailable() throws -> Bool {
        guard let info = Bundle.main.infoDictionary,
              let currentVersion = info["CFBundleShortVersionString"] as? String,
              let identifier = info["CFBundleIdentifier"] as? String,
              let url = URL(string: "http://itunes.apple.com/lookup?bundleId=\(identifier)") else {
            throw VersionError.invalidBundleInfo
        }
        let data = try Data(contentsOf: url)
        guard let json = try JSONSerialization.jsonObject(with: data, options: [.allowFragments]) as? [String: Any] else {
            throw VersionError.invalidResponse
        }
        if let result = (json["results"] as? [Any])?.first as? [String: Any],
        //  let version = "1.5.8" as? String
            let version = result["version"] as? String
        {    // print("------------>update :  \(version)")
            
            
            
            print("🍉 = current = \(currentVersion)")
            print("🍉 = store = \(version)")
            
            UserDefaults.standard.set(version, forKey: "storeApp")
            UserDefaults.standard.set(currentVersion, forKey: "currentApp")
            
            let currentVersionArray = currentVersion.split(separator: ".")
            let storeVersionArray = version.split(separator: ".")
            
            
            let storeFirstDigit = storeVersionArray[0]
            let storeSecondDigit = storeVersionArray[1]
            let storeThirdDigit = storeVersionArray.count < 3 ? "0" : storeVersionArray[2]
            
            let currentFirstDigit = currentVersionArray[0]
            let currentSecondDigit = currentVersionArray[1]
            let currentThirdDigit = currentVersionArray.count < 3 ? "0" : currentVersionArray[2]
            
            if let disabledAppUpdate_version = UserDefaults.standard.string(forKey: "disabledAppUpdate-version"){
                print("♓️♓️♓️ 1 disabledAppUpdate_version = \(disabledAppUpdate_version)")
                let disabledVersionArray = disabledAppUpdate_version.split(separator: ".")
                
                let disabledFirstDigit = disabledVersionArray[0]
                let disabledSecondDigit = disabledVersionArray[1]
                let disabledThirdDigit = disabledVersionArray.count < 3 ? "0" : disabledVersionArray[2]
                
                
                if UserDefaults.standard.bool(forKey: "disabledAppUpdate"){
                    
                    if storeFirstDigit > disabledFirstDigit{
                        UserDefaults.standard.set(false, forKey: "disabledAppUpdate")
                    }
                    else{
                        if storeSecondDigit > disabledSecondDigit{
                            UserDefaults.standard.set(false, forKey: "disabledAppUpdate")
                        }
                        else{
                            if storeThirdDigit > disabledThirdDigit{
                                UserDefaults.standard.set(false, forKey: "disabledAppUpdate")
                            }
                        }
                    }
                    
                }
                
            }
            
             
            let a = (currentFirstDigit < storeFirstDigit)
            let b = (currentSecondDigit < storeSecondDigit)
            let c = (currentThirdDigit < storeThirdDigit)
            
            if currentFirstDigit > storeFirstDigit{
                return false
            }
            
            if a{ return true }
            
            if currentSecondDigit == storeSecondDigit{
                if c{return true}
            }
            
            if b{ return true}
            
            return false
        }
        
        throw VersionError.invalidResponse
    }
}


enum VersionError: Error {
    case invalidResponse, invalidBundleInfo
}


extension Alert{
    class func appUpdate( vc:UIViewController) {
        let message = "A new version of Doodle Art is now available in App Store with more exciting features and improved performance.".localize() +
        "\n" +
        "Please update to the latest version.".localize()
        DispatchQueue.main.async {
            let alert = UIAlertController(title: "".localize(),
                                          message: message,
                                          preferredStyle: .alert)
            
            alert.addAction(UIAlertAction(title: "Update".localize(), style: .default, handler: { _ in
                print("--- 1")
                let appId : Int = 993420685
                DispatchQueue.main.async {
                    let skVc = SKStoreProductViewController()
                    skVc.loadProduct(withParameters: [SKStoreProductParameterITunesItemIdentifier : NSNumber(value: appId)], completionBlock: nil)
                    vc.present(skVc, animated: true)
                }
                
                
                
                
            }))
            
//            alert.addAction(UIAlertAction(title: "Don't show this again".localize(), style: .default, handler: { _ in
//                
//                let storeApp =  UserDefaults.standard.string(forKey: "storeApp")
//                UserDefaults.standard.set(storeApp, forKey: "updateApp")
//                
//                
//            }))
            alert.addAction(UIAlertAction(title: "Remind me later".localize(), style: .default, handler: nil))
            
            let storeApp =  UserDefaults.standard.string(forKey: "storeApp")
            
            if let updateApp = UserDefaults.standard.string(forKey: "updateApp"){
                if updateApp != storeApp{
                    vc.present(alert, animated: true, completion: nil)
                }
                
            }else{
                vc.present(alert, animated: true, completion: nil)
            }
            
            
        }
        
    }
}
