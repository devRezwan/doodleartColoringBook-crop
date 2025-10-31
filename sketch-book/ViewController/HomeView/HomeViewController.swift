//
//  HomeViewController.swift
//  sketch-book-new
//
//  Created by Odyssey Apps on 11/2/22.
//

import UIKit
import AppTrackingTransparency
import AdSupport
import SafariServices
import StoreKit

import UserMessagingPlatform


class HomeViewController: UIViewController {
    
    
    @IBOutlet weak var sketchBookButton: UIButton!
    
    @IBOutlet weak var colorStoryButton: UIButton!
    
    @IBOutlet weak var sketcBookTitle: UILabel!
    
    @IBOutlet weak var colorStoryTitle: UILabel!
    @IBOutlet weak var viewHeightRatio: NSLayoutConstraint!
    let isDEBUG = false
    var colorStoryisEnabled = false
    
    
    override func viewDidLoad(){
        super.viewDidLoad()
        DispatchQueue.main.asyncAfter(deadline: .now()+0.2){
            self.viewDidLoad2()
        }
       
    }
    
    
     func viewDidLoad2(){
     
        
        colorStoryisEnabled = false
        colorStoryButton.isUserInteractionEnabled = false
        DispatchQueue.main.asyncAfter(deadline: .now()+1.5) {
            self.colorStoryisEnabled = true
            self.colorStoryButton.isUserInteractionEnabled = true
        }
        
        sketchBookButton.layer.shadowOffset = CGSize(width: 2, height: 2)
        sketchBookButton.layer.shadowColor = UIColor.black.cgColor
        sketchBookButton.layer.shadowOpacity = 0.5
        
        colorStoryButton.layer.shadowOffset = CGSize(width: 2, height: 2)
        colorStoryButton.layer.shadowColor = UIColor.black.cgColor
        colorStoryButton.layer.shadowOpacity = 0.5
        if Devices.isPad{
            sketcBookTitle.font = .systemFont(ofSize: 17)
            colorStoryTitle.font = .systemFont(ofSize: 17)
            sketchBookButton.transform = CGAffineTransform(scaleX: 0.9, y: 0.9)
            colorStoryButton.transform = CGAffineTransform(scaleX: 0.9, y: 0.9)
            viewHeightRatio = viewHeightRatio.setMultiplier(multiplier: 1/3.5)
        }
        
        
        if UserDefaults.standard.bool(forKey: "EUAlert"){
            NotificationCenter.default.addObserver(
                self,
                selector: #selector(isUpdate),
                name: UpdateApp.update,
                object: nil)
        }
        
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(checkAppbackgroundUpdate),
            name: UpdateApp.updateBackground,
            object: nil)
        
        
        if UserDefaults.standard.bool(forKey: "EUAlert"){
            isAppUpdate = true
            self.checkAppUpdate()
        }
        
        setSketchBookAlert()
        
        showATT()
        
    }
    
    func showATT(){
        DispatchQueue.main.asyncAfter(deadline: .now()+0.5) {
            if #available(iOS 14, *) {
                ATTrackingManager.requestTrackingAuthorization { status in }
            }
        }
        
    }
    
    
    @IBAction func backAction(_ sender: UIButton) {
        self.checkEuPermission {_ in
            UserDefaults.standard.setValue(true, forKey: "EUAlert")
            
            DispatchQueue.main.asyncAfter(deadline: .now()+0.2){
                AppUtility.lockOrientation(.landscape, andRotateTo: .landscapeLeft)
                DispatchQueue.main.async {
                    let storyBoard = UIStoryboard(name: "Main", bundle: nil)
                    let vc = storyBoard.instantiateViewController(withIdentifier: "DrawViewController")
                    vc.modalPresentationStyle = .overFullScreen
                    self.present(vc, animated: true) {
                       
                        if !UserDefaults.standard.bool(forKey: "DrawHelpView"){
                            NotificationCenter.default.post(
                                name: NSNotification.Name.init("DrawHelpView"),
                                object: nil)
                        }
                    }
                }
            }
            
            
            
            //                    DispatchQueue.main.async {
            //                        self.dismiss(animated: true) {
            //                            if !UserDefaults.standard.bool(forKey: "DrawHelpView"){
            //                                NotificationCenter.default.post(
            //                                    name: NSNotification.Name.init("DrawHelpView"),
            //                                    object: nil)
            //                            }
            //
            //                        }
            //
            //                    }
            
            
            
        }
        
        
    }
    
    
    func checkEuPermission(action:@escaping (Bool)->Void){
        if #available(iOS 14, *) {
            if ATTrackingManager.trackingAuthorizationStatus == .authorized{
                self.checkEuPermission2 { s in
                    action(s)
                }
            }else{
                action(false)
            }
            
        } else {
            self.checkEuPermission2 { s in
                action(s)
            }
        }
    }
    
    func checkEuPermission2(action:@escaping (Bool)->Void){
        let parameters = RequestParameters()
        if isDEBUG{
            let debugSettings = DebugSettings()
            debugSettings.testDeviceIdentifiers = [ASIdentifierManager.shared().advertisingIdentifier.uuidString]
            debugSettings.geography = .EEA
            parameters.debugSettings = debugSettings
            
        }else{
            
            // Set tag for under age of consent. false means users are not under age
            parameters.isTaggedForUnderAgeOfConsent = false
        }
        
        
        // Request an update for the consent information.
        ConsentInformation.shared.requestConsentInfoUpdate(with: parameters) {
            [weak self] requestConsentError in
            guard let self else {
                action(false)
                return }
            
            if let consentError = requestConsentError {
                // Consent gathering failed.
                action(false)
                return print("Error: \(consentError.localizedDescription)")
            }
            
            ConsentForm.loadAndPresentIfRequired(from: self) {
                [weak self] loadAndPresentError in
                guard let self else {
                    action(false)
                    return }
                
                if let consentError = loadAndPresentError {
                    // Consent gathering failed.
                    action(false)
                    return print("Error: \(consentError.localizedDescription)")
                }
                
                // Consent has been gathered.
                if ConsentInformation.shared.canRequestAds {
                    print("---")
                    action(true)
                }
            }
        }
        
        
    }
    
    
    
    @IBAction func colorStoryAction(_ sender: Any) {
        self.startColorStory()
        
    }
    
    
    
    func startColorStory(){
        
        AppUtility.lockOrientation(.portrait, andRotateTo: .portrait)
        
        DispatchQueue.main.async {
            let storyBoard = UIStoryboard(name: "Main", bundle: nil)
        let vc = storyBoard.instantiateViewController(withIdentifier: "NewViewController")
            vc.modalPresentationStyle = .overFullScreen
        self.present(vc, animated: true, completion: nil)
        }
        
        
//        let appStoreUrl =  "http://itunes.apple.com/US/app/id1316861057"
//        if #available(iOS 13, *) {
//            DispatchQueue.main.async {
//                let vc = SKStoreProductViewController()
//                vc.modalPresentationStyle = .fullScreen
//                vc.loadProduct(withParameters: [SKStoreProductParameterITunesItemIdentifier : NSNumber(value: 1316861057)], completionBlock: nil)
//                self.present(vc, animated: true)
//            }
//        } else {
//            self.OpenURL(url: appStoreUrl)
//        }
    }
    
}




var isAppUpdate : Bool = false

extension UIViewController{
    
    @objc func isUpdate(){
        // print("-----> is update1 ")
        Alert.appUpdate(vc: self)
        
    }
    
    @objc func checkAppbackgroundUpdate(){
        //  print("-----> is update2 ")
        checkAppUpdate()
        
        
    }
    
    
    
    func checkAppUpdate(){
        DispatchQueue.global().async {
            do {
                let update = try UpdateApp.isUpdateAvailable()
                DispatchQueue.main.async {
                    // show alert
                    if update{
                        print("🏁 Showing update alert")
                        NotificationCenter.default.post(name: UpdateApp.update, object: nil)
                    }
                    
                }
            } catch {
                print(error)
            }
        }
    }
}

