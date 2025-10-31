//
//  UIViewController+Extension.swift
//  sketch-book-new
//
//  Created by Odyssey Apps on 11/2/22.
//

import UIKit
import SafariServices
import StoreKit

extension UIViewController{
    @objc func setOpenHomeView(){
//        NotificationCenter.default.addObserver(self, selector:#selector(openHomeView),name: UIApplication.willEnterForegroundNotification, object: nil)
        
    }
    
    @objc func openHomeView() {
        if(self.presentedViewController == nil){
    
            DispatchQueue.main.async {
                let storyBoard = UIStoryboard(name: "Main", bundle: nil)
            let vc = storyBoard.instantiateViewController(withIdentifier: "HomeViewController")
                vc.modalPresentationStyle = .overFullScreen
            self.present(vc, animated: true, completion: nil)
            }
            
            
        }else{
            NotificationCenter.default.post(name: UpdateApp.updateBackground, object: nil)
        }
    }
    
    
    
    
    
    func openIAP(){
        DispatchQueue.main.async {
            let vc = InAppPurchase()
            vc.modalPresentationStyle = .overFullScreen
            self.present(vc, animated: true, completion: nil)
        }
    }
    
}


extension UIViewController{
    func OpenURL(url: String){
        
        DispatchQueue.main.async {
            if let url = URL(string: url) {
                    let config = SFSafariViewController.Configuration()
                    config.entersReaderIfAvailable = true
                    let vc = SFSafariViewController(url: url, configuration: config)
                    self.present(vc, animated: true)
                }
        }
        
    }
    

}

extension UIViewController{
    func maskImage(image: UIImage, withMask maskImage: UIImage, size:CGSize) -> UIImage? {
        
        let imageView  = UIImageView(frame: CGRect(origin: .zero, size: size))
        imageView.contentMode = .scaleToFill
        imageView.image = image
        let maskImageView  = UIImageView(frame: CGRect(origin: .zero, size: size))
        maskImageView.image = maskImage
        maskImageView.contentMode = .scaleToFill
        
        imageView.mask = maskImageView
        
        
        UIGraphicsBeginImageContextWithOptions(imageView.bounds.size, false, UIScreen.main.scale)
        guard let context = UIGraphicsGetCurrentContext() else { return nil }
        imageView.layer.render(in: context)
        let screenshotImage = UIGraphicsGetImageFromCurrentImageContext()
        UIGraphicsEndImageContext()
        return screenshotImage
    }
}
