//
//  UIView+Extension.swift
//  sketch-book
//
//  Created by Odyssey Apps on 11/2/22.
//

import UIKit


extension UIView {
    
    class func image(view: UIView) -> UIImage? {
         UIGraphicsBeginImageContextWithOptions(CGSize(width: view.frame.size.width,
                                                      height: view.frame.height), false, 0)
        
        view.drawHierarchy(in: CGRect(origin: .zero, size: view.bounds.size), afterScreenUpdates: true)
        let image: UIImage = UIGraphicsGetImageFromCurrentImageContext()!
        UIGraphicsEndImageContext()
        return image
    }
    
    func image() -> UIImage? {
        return UIView.image(view: self)
    }
    
    func shadoW(){
        layer.shadowColor = UIColor.black.cgColor
        layer.shadowOpacity = 0.5
        layer.shadowOffset = CGSize(width: 2, height: 2)
        layer.shadowRadius = 5
        
    }
    
   
}

