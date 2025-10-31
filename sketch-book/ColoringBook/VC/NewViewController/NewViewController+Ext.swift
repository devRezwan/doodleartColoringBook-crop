//
//  NewViewController+Ext.swift
//  ColoringBook
//
//  Created by Udoy Odyssey on 12/20/23.
//  Copyright © 2023 Odyssey. All rights reserved.
//

import QuartzCore
import UIKit
import FSPagerView
import StoreKit
import MessageUI
import IronSource
import CoreImage
import SafariServices

import AVKit
import AVFoundation


extension NewViewController{
    func createWarningAlert(){
        DispatchQueue.main.async{
            let alert = UIAlertController(title: nil, message: "Are you sure you want to delete this artwork?".localize(), preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: "Yes".localize(), style: .default, handler: { action in
                self.deleteMyArwork()
            }))
            alert.addAction(UIAlertAction(title: "No".localize(), style: .default, handler: nil))
            self.present(alert, animated: true, completion: nil)
        }
        
        
    }
    
    func deleteMyArwork(){
        
        let context = ( UIApplication.shared.delegate as! AppDelegate ).persistentContainer.viewContext
        let data = context.object(with: myArtWork[scrollView.currentIndex].objectID) as? Artwork
        context.delete(data!)
        
        
        do
        {
            try context.save()
            let database = DataMGMT.extractData()
            
            startingImages = database.images
            myArtWork = database.artworks
            colorsNPointsArrayForStartingImages = database.colorsNPointsArray
            self.scrollView.reloadData()
            
            
            
        }
        catch _ as NSError
        {
            // failure
            //print(error)
        }
        
        if myArtWork.count != 0
        {
            self.emptyLabel.isHidden = true
        }else{
            self.emptyLabel.isHidden = false
        }
        
        
    }
    
    func noInternetConnectionAlert(){
        DispatchQueue.main.async {
            let alert = UIAlertController(title: "No Internet Connection!".localize(), message: "Make sure your device is connected to the internet".localize(), preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: "OK".localize(), style: .cancel, handler: nil))
            self.present(alert, animated: true, completion: nil)
        }
        
        
    }
    
    func showActivityIndicator(){
        var uiView = UIView()
        if var topController = UIApplication.shared.keyWindow?.rootViewController
        {
            while let presentedViewController = topController.presentedViewController
            {
                topController = presentedViewController
            }
            
            // topController should now be your topmost view controller
            uiView = topController.view
        }
        
        container.frame = uiView.frame
        container.center = uiView.center
        container.backgroundColor = UIColor.white.withAlphaComponent(0.3) //UIColorFromHex(rgbValue: 0xffffff, alpha: 0.3)
        
        loadingView.frame = CGRect(x: 0, y: 0, width: 80, height: 80)
        loadingView.center = uiView.center
        loadingView.backgroundColor = UIColor(red:0.27, green:0.27, blue:0.27, alpha:0.7)//UIColorFromHex(rgbValue: 0x444444, alpha: 0.7)
        loadingView.clipsToBounds = true
        loadingView.layer.cornerRadius = 10
        
        activityIndicator.frame = CGRect(x: 0.0, y: 0.0, width: 40.0, height: 40.0)
        activityIndicator.style = UIActivityIndicatorView.Style.whiteLarge
        activityIndicator.center = CGPoint(x: loadingView.frame.size.width / 2, y: loadingView.frame.size.height / 2)
        
        loadingView.addSubview(activityIndicator)
        container.addSubview(loadingView)
        uiView.addSubview(container)
        activityIndicator.startAnimating()
    }
    
    func hideActivityIndicator(){
        activityIndicator.stopAnimating()
        container.removeFromSuperview()
    }
}




extension UIViewController{
    func openURL(_ webUrl:String){
        self.present(SFSafariViewController(url: URL(string: webUrl)!),
                        animated: true,
                        completion: nil)
    }
}



extension NewViewController : LPMInterstitialAdDelegate {
    
    /// Create & Load Advertisement function
    func createAndLoadInterstital(adDestination : AdDestination){
        if !isAdLoading{
            isAdLoading = true
            DispatchQueue.main.asyncAfter(deadline: .now() + 5.0) { [self] in
                interstitialAd = LPMInterstitialAd(adUnitId: InterstitialAds.getAdId(for: adDestination))
                
//                interstitialAd?.delegate = self
//                interstitialAd?.load()
//                    
//                    interstitialAd?.load()
                
                interstitialAd.setDelegate(self)
                    
                    print("-------------------lod 1")
                
            }
        }
        
         
        
    }
    

    
    func loadRewardedAd() {
        createAndLoadInterstital(adDestination: .NewViewController_AfterSelectingArtWork)
    }
    func showRewardedAd(){
        showInterstitial()
    }
    
    

    

    
    
    
    
    /// Show Advertisement function
    func showInterstitial(){
        if self.interstitialAd.isAdReady() {
            self.interstitialAd.showAd(viewController: self, placementName: nil)
            
        } else {
          print("Ad wasn't ready")
            didDismissInterstitial()
            createAndLoadInterstital(adDestination: .NewViewController_AfterSelectingArtWork)
        }
    }
    
    /// After dismissing advertisement function
    func didDismissInterstitial(){
        DispatchQueue.main.async {
            
            self.performSegue(withIdentifier: "toColor", sender: self)
            self.reloadHome(sender: self.button1)
            
            
            if !ColoringBookAuthority.isAdReady{
                ColoringBookAuthority.isAdReady = true
            }
            
        }
        
    }
    

    // MARK: -- LPMInterstitialAdDelegate methods
            func didLoadAd(with adInfo: LPMAdInfo) {
                print("✅ Interstitial loaded: \(adInfo)")
            }

            func didFailToLoadAd(withAdUnitId adUnitId: String, error: Error) {
                print("❌ Failed to load interstitial (unitId: \(adUnitId)): \(error.localizedDescription)")
                self.createAndLoadInterstital(adDestination: .NewViewController_AfterSelectingArtWork)
            }

            func didChangeAdInfo(_ adInfo: LPMAdInfo) {
                print("🔄 Ad info changed: \(adInfo)")
            }

            func didDisplayAd(with adInfo: LPMAdInfo) {
                print("📱 Ad displayed: \(adInfo)")
            }

            func didFailToDisplayAd(with adInfo: LPMAdInfo, error: Error) {
                print("❌ Failed to display ad: \(error.localizedDescription) | adInfo: \(adInfo)")
            }

           

            func didCloseAd(with adInfo: LPMAdInfo) {
                print("🚪 Ad closed: \(adInfo)")
                didDismissInterstitial()
                self.createAndLoadInterstital(adDestination: .NewViewController_AfterSelectingArtWork)
                loadRewardedAd()
                
                NotificationCenter.default.post(name: NSNotification.Name.init("rr"), object: nil)
                isAdLoading = false
                self.createAndLoadInterstital(adDestination: .NewViewController_AfterSelectingArtWork)
            }
        
    
    

    
    
    
}


extension  NewViewController{
    func unlockView24(){
        self.scrollView.reloadData()
    }
}


