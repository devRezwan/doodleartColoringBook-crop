//
//  UILabel+Extension.swift
//  sketch-book
//
//  Created by Odyssey Apps on 1/3/23.
//

import UIKit

extension UILabel {
    @IBInspectable var adjustFontSizeToWidth: Bool {
        get {
            return ((self.adjustsFontSizeToFitWidth) != nil)
        }
        set {
            self.numberOfLines = 1
            self.adjustsFontSizeToFitWidth = newValue;
            self.lineBreakMode = .byClipping;
            self.baselineAdjustment = .alignCenters
        }
    }
    
    
    
    
    var adjustFontSizeToLines: Int {
        get {
            return 1
        }
        set {
            self.numberOfLines = newValue
            self.adjustsFontSizeToFitWidth = true;
            self.lineBreakMode = .byClipping;
            self.textAlignment = .center
        }
    }
    
    
    func getFrameWithAlreadySetTextAndFont(text:String, font:UIFont) -> CGRect {
        let label = UILabel()
        label.text = text
        label.font = font
        label.numberOfLines = 0
        label.lineBreakMode = NSLineBreakMode.byWordWrapping
        label.frame.size.width = CGFloat(MAXFLOAT)
        label.frame.size.height = CGFloat(MAXFLOAT)
        label.sizeToFit()
        return label.frame
      }
   
    
}


extension UILabel {
    var spacing: CGFloat {
        get {return 0}
        set {
            let textAlignment = self.textAlignment
            let paragraphStyle = NSMutableParagraphStyle()
            paragraphStyle.lineSpacing = newValue
            let attributedString = NSAttributedString(string: self.text ?? "", attributes: [NSAttributedString.Key.paragraphStyle: paragraphStyle])
            self.attributedText = attributedString
            self.textAlignment = textAlignment
        }
    }
}
