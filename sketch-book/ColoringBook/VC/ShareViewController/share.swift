//
//  FaceBook.swift
//  ColoringBook
//
//  Created by Odyssey Apps on 10/18/17.
//  Copyright © 2017 Odyssey. All rights reserved.
//

import Foundation
import FacebookShare
import FBSDKCoreKit
import FacebookCore
extension  SharingViewController{
    
    @objc func uploadToFB(){
        
        let photo = SharePhoto(image:  self.coloredImageView.image! , userGenerated: true)
        photo.isUserGenerated = true
        let appName = "fb"
        let appScheme = "\(appName)://"
        let appUrl = URL(string: appScheme)
        
        if UIApplication.shared.canOpenURL(appUrl! as URL){
            
            let content = SharePhotoContent()
            content.photos = [photo]
            
            let dialog = ShareDialog(fromViewController: self, content: content, delegate: nil)
            dialog.show()
            
            
            
            
        } else {
            
            
            let appId : Int = 284882215

//            DispatchQueue.main.async {
//                let vc = SKStoreProductViewController()
//                vc.loadProduct(withParameters: [SKStoreProductParameterITunesItemIdentifier : NSNumber(value: appId)], completionBlock: nil)
//                self.present(vc, animated: true)
//            }
            
        }
        
    }
    
    @objc  func uploadToMessenger(){
       
        let appName = "fb-messenger"
        let appScheme = "\(appName)://"
        let appUrl = URL(string: appScheme)
        
        if UIApplication.shared.canOpenURL(appUrl! as URL){
         let shareImage = SharePhoto()
             shareImage.image = self.coloredImageView.image //Image from your imageview
             shareImage.isUserGenerated = true

             let content = SharePhotoContent()
             content.photos = [shareImage]

             let sharedDialoge = ShareDialog()
             sharedDialoge.shareContent = content

             sharedDialoge.fromViewController = self
             sharedDialoge.mode = .automatic


             if(sharedDialoge.canShow)
             {
               sharedDialoge.show()
             }
            
               
            
        } else {
            
            
            let appId : Int = 454638411

//            DispatchQueue.main.async {
//                let vc = SKStoreProductViewController()
//                vc.loadProduct(withParameters: [SKStoreProductParameterITunesItemIdentifier : NSNumber(value: appId)], completionBlock: nil)
//                self.present(vc, animated: true)
//            }
            
        }

        
        
        
        
        
        
        
        
    }
    @objc func airdrop(){
        print("✯s = \(self.coloredImageView.image!.size)")
        let i = self.coloredImageView.image!
        print("✯s2 = \(i.size)")
        let imageData = i.jpegData(compressionQuality: 1.0)
        if let img = UIImage(data: imageData!){
            print("✯s✯s = \(img.size)")
        }
        let controller = UIActivityViewController(activityItems: [imageData], applicationActivities: nil)
        controller.excludedActivityTypes = [UIActivity.ActivityType.print, UIActivity.ActivityType.assignToContact]
        
        
        //for iPad
        controller.popoverPresentationController?.sourceView = self.view
        controller.popoverPresentationController?.sourceRect = CGRect(x: self.view.frame.midX, y: self.view.frame.midY, width: 0, height: 0)
        
        
        self.present(controller, animated: true, completion: nil)
    }
    
    @objc func uploadToInstagram(){
        
        DispatchQueue.main.async {
            
            
            
            if let storiesUrl = URL(string: "instagram-stories://share?source_application=2287698824845591") {
                if UIApplication.shared.canOpenURL(storiesUrl) {
                    guard let image = self.coloredImageView.image else { return }
                    guard let imageData = image.pngData() else { return }
                    let pasteboardItems: [String: Any] = [
                      // "com.instagram.sharedSticker.stickerImage": imageData,
                        "com.instagram.sharedSticker.backgroundImage": imageData,
                        "com.instagram.sharedSticker.backgroundTopColor": "#636e72",
                        "com.instagram.sharedSticker.backgroundBottomColor": "#b2bec3"
                    ]
                    let pasteboardOptions = [
                        UIPasteboard.OptionsKey.expirationDate: Date().addingTimeInterval(300)
                    ]
                    UIPasteboard.general.setItems([pasteboardItems], options: pasteboardOptions)
                    UIApplication.shared.open(storiesUrl, options: [:], completionHandler: nil)
                } else {

                    let appId : Int = 389801252

//                    DispatchQueue.main.async {
//                        let vc = SKStoreProductViewController()
//                        vc.loadProduct(withParameters: [SKStoreProductParameterITunesItemIdentifier : NSNumber(value: appId)], completionBlock: nil)
//                        self.present(vc, animated: true)
//                    }
                    
                }
            }
        }
        
        
        
        
        
        
        
        
    }
    
    
}
