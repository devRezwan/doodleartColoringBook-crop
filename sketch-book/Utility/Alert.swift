//
//  Alert.swift
//  sketch-book
//
//  Created by Odyssey Apps on 11/2/22.
//

import UIKit
import StoreKit

class Alert{
    
    class func message(vc:UIViewController, message:String){
        DispatchQueue.main.async {
            let alert = UIAlertController(title: "", message: message, preferredStyle: .alert)
            vc.present(alert, animated: true)
            DispatchQueue.main.asyncAfter(deadline: .now()+1) {
                vc.dismiss(animated: true)
            }
        }
        
    }
    
    
    
    class func deleteColorSet(vc:UIViewController, yesAction: @escaping()->Void){
        DispatchQueue.main.async {
            let alert = UIAlertController(title: "".localize(), message: "Are you sure you want to delete this color palette?".localize(), preferredStyle: .alert)
            
            alert.addAction(UIAlertAction(title: "Yes".localize(), style: .default, handler: { _ in
                yesAction()
            }))
            alert.addAction(UIAlertAction(title: "No".localize(), style: .default))
            vc.present(alert, animated: true)
        }
        
    }
    
    
    
    class func emptyEdit(vc:UIViewController, cancelAction: @escaping()->Void){
        DispatchQueue.main.async {
            let alert = UIAlertController(title: "".localize(), message: "There is no Text, Quote or Sticker to edit.".localize(), preferredStyle: .alert)
            
            alert.addAction(UIAlertAction(title: "OK", style: .cancel, handler: { _ in
                cancelAction()
            }))
            vc.present(alert, animated: true)
        }
        
    }
    
    class func clearAll(vc:UIViewController, action: @escaping()->Void, cancelAction: @escaping()->Void){
        DispatchQueue.main.async {
            let alert = UIAlertController(title: "Erase Everything?".localize(), message: "Are you sure you want to erase everything?".localize(), preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: "Erase", style: .default, handler: { _ in
                action()
            }))
            alert.addAction(UIAlertAction(title: "Cancel", style: .cancel, handler: { _ in
                cancelAction()
            }))
            vc.present(alert, animated: true)
        }
        
    }
    
    
    
    class func export(vc:UIViewController, actionshare: @escaping()->Void, actionsave: @escaping()->Void, cancelAction: @escaping()->Void){
        DispatchQueue.main.async {
            let alert = UIAlertController(title: nil, message: nil, preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: "Save to Photos", style: .default, handler: { _ in
                actionsave()
            }))
            alert.addAction(UIAlertAction(title: "Share", style: .default, handler: { _ in
                actionshare()
            }))
            alert.addAction(UIAlertAction(title: "Home", style: .default, handler: { _ in
                vc.dismiss(animated: false)
                //{
                    AppUtility.lockOrientation(.portrait, andRotateTo: .portrait)
               // }
              
            }))
           
            alert.addAction(UIAlertAction(title: "Cancel", style: .cancel, handler: { _ in
                cancelAction()
            }))
            vc.present(alert, animated: true)
        }
        
    }
    
    
    
    class func importImage(vc:UIViewController, actionGallery: @escaping()->Void, actionCamera: @escaping()->Void, cancelAction: @escaping()->Void){
        DispatchQueue.main.async {
            let alert = UIAlertController(title: nil, message: nil, preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: "Gallery".localize(), style: .default, handler: { _ in
                actionGallery()
            }))
            alert.addAction(UIAlertAction(title: "Camera".localize(), style: .default, handler: { _ in
                actionCamera()
            }))
            alert.addAction(UIAlertAction(title: "Cancel".localize(), style: .cancel, handler: { _ in
                cancelAction()
            }))
            vc.present(alert, animated: true)
        }
        
    }
    
    
    class func brush(vc:UIViewController, actionCurve: @escaping()->Void, actionBrush: @escaping()->Void, cancelAction: @escaping()->Void){
        DispatchQueue.main.async {
            let alert = UIAlertController(title: nil, message: nil, preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: "Curve".localize(), style: .default, handler: { _ in
                actionCurve()
            }))
            alert.addAction(UIAlertAction(title: "Brush".localize(), style: .default, handler: { _ in
                actionBrush()
            }))
            alert.addAction(UIAlertAction(title: "Cancel".localize(), style: .cancel, handler: { _ in
                cancelAction()
            }))
            vc.present(alert, animated: true)
        }
        
    }
    
    
    
    class func cameraPermission(vc:UIViewController){
        DispatchQueue.main.async {
            let title = "Access Restricted".localize()
            let message = "Permission to access camera is required to take photos. Please go to Settings —> Doodle Art, and allow Doodle Art to access the camera.".localize()
            
            let alertController = UIAlertController(title: title,message: message,preferredStyle: .alert)
            let cancelAcion = UIAlertAction(title: "Cancel".localize(), style: .default)
            let defaultAction = UIAlertAction(title: "Settings".localize(),style: .default,handler: { _ in
                alertController.dismiss(animated: true, completion: nil)
                openSetting(vc: vc)
            })
            
            
            
            alertController.addAction(cancelAcion)
            alertController.addAction(defaultAction)
            
            vc.present(alertController, animated: true, completion: nil)
        }
        
    }
    
    
    
    
    
    class func galleryPermission(vc:UIViewController){
        DispatchQueue.main.async {
            let title = "Access Restricted".localize()
            let message = "Doodle Art cannot access your photo library without your allowance. Please go to Settings —> Doodle Art —> Photos, and allow Doodle Art to access your photo library.".localize()
            
            
            let alertController = UIAlertController(title: title, message:message,preferredStyle: .alert)
            let cancelAcion = UIAlertAction(title: "Cancel".localize(), style: .default)
            let defaultAction = UIAlertAction(title: "Settings".localize(),style: .default,handler: { _ in
                alertController.dismiss(animated: true, completion: nil)
                openSetting(vc: vc)
                
            })
            
            alertController.addAction(cancelAcion)
            alertController.addAction(defaultAction)
            
            vc.present(alertController, animated: true, completion: nil)
        }
    }
    
    class func openSetting(vc:UIViewController){
        DispatchQueue.main.async {
            let message = "If you give access now, all your progress here will be lost. Are you sure you want to do it now?".localize()
            let alert = UIAlertController(title: "",message:message,preferredStyle: .alert)
            
            let yesAction = UIAlertAction(title: "Yes".localize(), style: .default) { _ in
                UIApplication.shared.openURL(NSURL(string:UIApplication.openSettingsURLString)! as URL)
            }
            let noAction = UIAlertAction(title: "No".localize(), style: .default, handler: nil)
            alert.addAction(yesAction)
            alert.addAction(noAction)
            vc.present(alert, animated: true, completion: nil)
        }
    }
    
    
    class func saved(vc:UIViewController){
        let ac = UIAlertController(title: "Saved!".localize(), message: "Image has been saved to your photos.".localize(), preferredStyle: .alert)
        ac.addAction(UIAlertAction(title: "OK", style: .default, handler: { _ in
            
            if UserDefaults.standard.bool(forKey: "SketchBookAlertVC"){
                DispatchQueue.main.async {
                    SKStoreReviewController.requestReview()
                }
            }else{
                DispatchQueue.main.async {
                    vc.showSketchBookAlert()
                }
            }
            
            
        }))
        vc.present(ac, animated: true)
    }
    
    
    class func alertWithMessage(_ vc:UIViewController, message: String, completion: @escaping () ->()) {
        
        DispatchQueue.main.async {
            let alertController = UIAlertController(title: "", message: message, preferredStyle: UIAlertController.Style.alert)
            let alertAction = UIAlertAction(title: "OK".localize(), style: .default) { action in
                completion()
            }
            
            alertController.addAction(alertAction)
            vc.present(alertController, animated: true)
        }
        
    }
    
}
