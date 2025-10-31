//
//  AppDelegate.swift
//  sketch-book-new
//
//  Created by Odyssey Apps on 10/31/22.
//

import UIKit
import StoreKit

import SwiftyStoreKit
import StoreKit
import Firebase

//import UnityAds
//import AppLovinSDK
import CoreData
import IronSource


@main
class AppDelegate: UIResponder, UIApplicationDelegate {
    
    var window: UIWindow?
    var isStorActive = true
    weak var timer: Timer?
    
    
    
    


    // Core Data stack
    @objc  lazy var persistentContainer: NSPersistentContainer = {
        let container = NSPersistentContainer(name: "ColoringBook") // এখানে আপনার .xcdatamodeld নাম দিন
        container.loadPersistentStores(completionHandler: { (storeDescription, error) in
            if let error = error as NSError? {
                fatalError("Unresolved error \(error), \(error.userInfo)")
            }
        })
        return container
    }()
    
    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
      
      
        // print("-----> \(GADMobileAds.sharedInstance().sdkVersion)")
        // UserDefaults.standard.set(true, forKey:InAppPurchase.Key.Pro)
        
//        let value = UIDevice().checkIfHasDynamicIsland()
//        print("value: ----> ", value)
        FirebaseApp.configure()
        
        let appKey = "8545d445"
        
        // Initialize the LevelPlay SDK
        IronSource.initWithAppKey(appKey, adUnits: [IS_INTERSTITIAL])
        IronSource.setAdaptersDebug(true)
        
        
        SwiftyStoreKit.completeTransactions(atomically: true) { purchases in
            for purchase in purchases {
                switch purchase.transaction.transactionState {
                case .purchased, .restored:
                    if purchase.needsFinishTransaction {
                        // Deliver content from server, then:
                        SwiftyStoreKit.finishTransaction(purchase.transaction)
                    }
                // Unlock content
                case .failed, .purchasing, .deferred:
                    break // do nothing
                }
            }
        }
        
        setSubscription() 
      
        /*
        let initConfig = ALSdkInitializationConfiguration(sdkKey: "H1DpgrnqLbormWkgCWTWzSgSaRJ-teZ9foyKdk8zJxo3RWle1D9-grQFGlE7NoH1aDMCyUAFQzJsT3VUHeSyUu") { builder in
            builder.mediationProvider = ALMediationProviderMAX
            
            // builder.isTestModeEnabled = true // টেস্ট মোড চালু করতে
          }

          // Initialize the SDK with the configuration
          ALSdk.shared().initialize(with: initConfig) { sdkConfig in
              print("AppLovin SDK Initialized")
          }
        
      
        
        
//        // Meta
//        FBAdSettings.setAdvertiserTrackingEnabled(true)
//        
        // Unity
        let gdprMetaData = UADSMetaData()
        gdprMetaData.set("gdpr.consent", value: true)
        gdprMetaData.commit()
        
        let ccpaMetaData = UADSMetaData()
        ccpaMetaData.set("privacy.consent", value: true)
        ccpaMetaData.commit()
        
        
        // AppLovin
        ALPrivacySettings.setHasUserConsent(true)
        ALPrivacySettings.setDoNotSell(true)
        
        //AdMob
        // Nothing needs to be initialized.
        
        //Chartboost
//        Chartboost.addDataUseConsent(.GDPR(.nonBehavioral))
        
        */
        return true
    }
    
    func setSubscription() {
        var isPurchased1 : Bool = false
        var isPurchased2 : Bool = false
        
        var isExpired1 : Bool = false
        var isExpired2 : Bool = false
        
        var expiredDate1 : Date = Date()
        var expiredDate2 : Date = Date()
        
        
        let appleValidator = AppleReceiptValidator(service: .production, sharedSecret: "13337ee1fa244590a9b2d1ca8f450fa9")
        SwiftyStoreKit.verifyReceipt(using: appleValidator) { result in
            switch result {
            case .success(let receipt):
                let productId = MONTH_KEY
                // Verify the purchase of a Subscription
                let purchaseResult = SwiftyStoreKit.verifySubscription(
                    ofType: .autoRenewable, // or .nonRenewing (see below)
                    productId: productId,
                    inReceipt: receipt)
                
                let productId2 = YEAR_KEY
                let purchaseResult2 = SwiftyStoreKit.verifySubscription(
                    ofType: .autoRenewable, // or .nonRenewing (see below)
                    productId: productId2,
                    inReceipt: receipt)
                
                switch purchaseResult {
                case .purchased(let expiryDate, let items):
                    print("------>\(productId) is valid until \(expiryDate)\n\(items)\n")
                    isPurchased1 = true
                case .expired(let expiryDate, let items):
                    
                    isExpired1 = true
                    expiredDate1 = expiryDate
                    
                    
                    print("----->\(productId) is expired since \(expiryDate)\n\(items)\n")
                case .notPurchased:
                    print("------>The user has never purchased \(productId)")
                    isPurchased1 = false
                }
                
                
                switch purchaseResult2 {
                case .purchased(let expiryDate, let items):
                    print("------>\(productId2) is valid until \(expiryDate)\n\(items)\n")
                    isPurchased2 = true
                case .expired(let expiryDate, let items):
                    
                    isExpired2 = true
                    expiredDate2 = expiryDate
                    
                    
                    print("----->\(productId) is expired since \(expiryDate)\n\(items)\n")
                case .notPurchased:
                    print("------>The user has never purchased \(productId2)")
                    isPurchased2 = false
                }
                
            case .error(let error):
                print("------>Receipt verification failed: \(error)")
            }

        }
        
        
        
        if isPurchased1 && isPurchased2{
            if isExpired1 && isExpired2{
                if expiredDate1 > expiredDate2{
                    if expiredDate1 < Date(){
                        UserDefaults.standard.set(false, forKey: "Pro_Version")
                        print("isSubscription ---> FALSE from complete || verifyReceipt1")
                    }
                }
                else{
                    if expiredDate2 < Date(){
                        UserDefaults.standard.set(false, forKey: "Pro_Version")
                        print("isSubscription ---> FALSE from complete || verifyReceipt2")
                    }
                }
            }
            else if isExpired1 && !isExpired2{
                if expiredDate1 < Date(){
                    UserDefaults.standard.set(false, forKey: "Pro_Version")
                    print("isSubscription ---> FALSE from complete || verifyReceipt3")
                }
            }
            else if !isExpired1 && isExpired2 {
                if expiredDate2 < Date(){
                    UserDefaults.standard.set(false, forKey: "Pro_Version")
                    print("isSubscription ---> FALSE from complete || verifyReceipt4")
                }
            }
            else{
                
            }
        }
        else if isPurchased1 || isPurchased2{
            if isPurchased1{
                if isExpired1{
                    UserDefaults.standard.set(false, forKey: "Pro_Version")
                    print("isSubscription ---> FALSE from complete || verifyReceipt5")
                }
                else{
                   
                }
            }
            else{
                if isExpired2{
                    UserDefaults.standard.set(false, forKey: "Pro_Version")
                    print("isSubscription ---> FALSE from complete || verifyReceipt6")
                    
                }
                else{
                    
                }
            }
        }
    }
    
    // MARK: UISceneSession Lifecycle
    
    @available(iOS 13.0, *)
    func application(_ application: UIApplication, configurationForConnecting connectingSceneSession: UISceneSession, options: UIScene.ConnectionOptions) -> UISceneConfiguration {
        return UISceneConfiguration(name: "Default Configuration", sessionRole: connectingSceneSession.role)
    }
    @available(iOS 13.0, *)
    
    func application(_ application: UIApplication, didDiscardSceneSessions sceneSessions: Set<UISceneSession>) {
        
    }
    
//    func application(_ application: UIApplication, supportedInterfaceOrientationsFor window: UIWindow?) -> UIInterfaceOrientationMask {
//        return [.all]
//    }

    var orientationLock = UIInterfaceOrientationMask.portrait

    func application(_ application: UIApplication, supportedInterfaceOrientationsFor window: UIWindow?) -> UIInterfaceOrientationMask {
        return self.orientationLock
    }

    
    
    
    
    func applicationDidEnterBackground(_ application: UIApplication) {
        isStorActive = true
        if let t = timer{
            t.invalidate()
            timer = nil
        }
        
       
        
    }
    
    
    
    func applicationDidBecomeActive(_ application: UIApplication) {
        timer = Timer.scheduledTimer(timeInterval: 90, target:self, selector: #selector(setCalculationLs(_:)), userInfo: nil, repeats: false)
     
        
        
        
    }
    
    
    
    @objc func setCalculationLs(_ timer: Timer) {
        if #available(iOS 10.3, *) {
            timer.invalidate()
            if isStorActive{
                isStorActive = false
                if UserDefaults.standard.bool(forKey: "SketchBookAlertVC"){
                    SKStoreReviewController.requestReview()
                }else{
                    NotificationCenter.default.post(name: Notification.Name("SketchBookAlert"), object: nil)
                }
             }
        }
    }
    
 
    
}



struct AppUtility {

    static func lockOrientation(_ orientation: UIInterfaceOrientationMask) {

        if let delegate = UIApplication.shared.delegate as? AppDelegate {
            delegate.orientationLock = orientation
        }
    }

    static func lockOrientation(_ orientation: UIInterfaceOrientationMask, andRotateTo rotateOrientation:UIInterfaceOrientation) {

        self.lockOrientation(orientation)

        UIDevice.current.setValue(rotateOrientation.rawValue, forKey: "orientation")
        UINavigationController.attemptRotationToDeviceOrientation()
    }
}
