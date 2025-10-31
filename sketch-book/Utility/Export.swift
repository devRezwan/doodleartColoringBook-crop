//
//  Export.swift
//  sketch-book
//
//  Created by Odyssey Apps on 11/20/22.
//

import Foundation
import UIKit
import Photos




extension UIViewController{
    func saveImage(image:UIImage){
        DispatchQueue.main.async {
            UIImageWriteToSavedPhotosAlbum(image, self, #selector(self.image(_:didFinishSavingWithError:contextInfo:)), nil)
        }
    }
    
    @objc  func image(_ image: UIImage, didFinishSavingWithError error: Error?, contextInfo: UnsafeRawPointer) {
        if let error = error {
            DispatchQueue.main.async {
                Alert.galleryPermission(vc: self)
            }
        } else {
            DispatchQueue.main.async { [self] in
                Alert.saved(vc: self)
            }
        }
    }
    
    
    func shareImage(image:UIImage){
        
        
        let controller = UIActivityViewController(activityItems: [image], applicationActivities: nil)
        controller.popoverPresentationController?.sourceView = self.view
        controller.popoverPresentationController?.sourceRect = CGRect(x: self.view.frame.midX, y: self.view.frame.midY, width: 0, height: 0)
        DispatchQueue.main.async {
            self.present(controller, animated: true, completion: nil)
        }
        
        
        controller.completionWithItemsHandler = {(activityType: UIActivity.ActivityType?, completed: Bool, returnedItems: [Any]?, error: Error?) in
            if !completed {
                // User canceled
                print("canceled---->")
                
                return
            }
            // User completed activity
             print("share---->")
            
        }
    }
    
    
}



