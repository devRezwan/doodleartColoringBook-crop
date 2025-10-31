//
//  Custom.swift
//  doodleart
//
//  Created by Rezwan on 10/6/25.
//


import Foundation
import UIKit

class Custom
{
    static func setCornerTo(_ image : UIImageView) //-> UIImageView
    {
        image.layer.cornerRadius = 5
        image.clipsToBounds = true
    }
    static func setCornerTo(_ view : UIView , withRadius radius : CGFloat) //-> UIImageView
    {
        view.layer.cornerRadius = radius
        view.clipsToBounds = true
    }
    static func setCornerTo(_ button : UIButton , withRadius radius : CGFloat) //-> UIImageView
    {
        button.layer.cornerRadius = radius
        button.clipsToBounds = true
    }
    static func setCornerTo(_ label : UILabel , withRadius radius : CGFloat) //-> UIImageView
    {
        label.layer.cornerRadius = radius
        label.clipsToBounds = true
    }
    
    
}

extension UIView
{
    func setBackgroundImage(_ imageData : Data,_ size : CGSize , _ rectangle : CGRect)
    {
        UIGraphicsBeginImageContext(size)
        UIImage(data: imageData)?.draw(in: rectangle)
        let image = UIGraphicsGetImageFromCurrentImageContext()
        UIGraphicsEndImageContext();
        self.backgroundColor = UIColor(patternImage: image! )
    }
    func setCorner(withRadius radius : CGFloat)
    {
        self.layer.cornerRadius = radius
        self.clipsToBounds = true
    }
}


extension UIView {
    
    /**
     Rotate a view by specified degrees
     
     - parameter angle: angle in degrees
     */
    
    
}
