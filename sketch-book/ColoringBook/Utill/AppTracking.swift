//
//  AppTracking.swift
//  doodleart
//
//  Created by Rezwan on 10/6/25.
//

import Foundation
import AppTrackingTransparency
import AdSupport

import UIKit

import SafariServices
import StoreKit



var APP_LAUNCH_COUNTER : Int = 0
var isAppTrackingCalled : Bool = false



@objcMembers
class AppTracking : NSObject{
    
    class func getAppLaunchCounter() -> Int {
        if #available(iOS 14.0, *) {
            return APP_LAUNCH_COUNTER
        } else {
            return 0
        }
    }
    
    class func isCalled() -> Bool{
        if #available(iOS 14.0, *) {
            return UserDefaults.standard.bool(forKey: "isAppTrackingCalled")
        } else {
            return true
        }
    }
    
    class func requestIDFA(completion: @escaping (Bool) -> Void){
        if #available(iOS 14.0, *) {
            ATTrackingManager.requestTrackingAuthorization(completionHandler: { status in
               
                    DispatchQueue.main.async {
                        UserDefaults.standard.set(true, forKey: "isAppTrackingCalled")
                    }
                    if status == .authorized{
                        completion(true)
                    }
                    else{
                        completion(false)
                    }
                
            })
        } else {
            UserDefaults.standard.set(true, forKey: "isAppTrackingCalled")
            completion(true)
        }
    }
    
    
    
    
    
}



