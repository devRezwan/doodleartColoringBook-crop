//
//  String+Extension.swift
//  sketch-book-new
//
//  Created by Odyssey Apps on 11/2/22.
//

import Foundation
import UIKit


extension String{
    func localize() -> String{
        return NSLocalizedString(self, comment: "ANYTHING")
    }
}


extension NSAttributedString {
    
    func uppercased() -> NSAttributedString {
        
        let result = NSMutableAttributedString(attributedString: self)
        
        result.enumerateAttributes(in: NSRange(location: 0, length: length), options: []) {_, range, _ in
            result.replaceCharacters(in: range, with: (string as NSString).substring(with: range).uppercased())
        }
        
        return result
    }
    
    
    func lowercased() -> NSAttributedString {
        
        let result = NSMutableAttributedString(attributedString: self)
        
        result.enumerateAttributes(in: NSRange(location: 0, length: length), options: []) {_, range, _ in
            result.replaceCharacters(in: range, with: (string as NSString).substring(with: range).lowercased())
        }
        
        return result
    }
    
    
    func wordsUppercased() -> NSAttributedString {
        
        let result = NSMutableAttributedString(attributedString: self)
        
        result.enumerateAttributes(in: NSRange(location: 0, length: length), options: []) {_, range, _ in
            result.replaceCharacters(in: range, with: (string as NSString).substring(with: range).capitalized)
        }
        
        return result
    }
    
    func addStrikeThrough() -> NSAttributedString {
        
        let result = NSMutableAttributedString(attributedString: self)
        
        result.addAttribute(NSAttributedString.Key.strikethroughStyle, value: 1, range: NSRange(location: 0, length: self.length))
        
        return result
        
        
    }
    
    func removeStrikeThrough() -> NSAttributedString {
        
        let result = NSMutableAttributedString(attributedString: self)
        
        result.removeAttribute(NSAttributedString.Key.strikethroughStyle, range: NSRange(location: 0, length: self.length))
        
        return result
        
        
    }
    
    func addBold(font : UIFont) -> NSAttributedString {
        
        let result = NSMutableAttributedString(attributedString: self)
        
        result.addAttribute(NSAttributedString.Key.font, value: font.bold(), range: NSRange(location: 0, length: self.length))
        
        return result
        
        
    }
    
    func removeBold(font : UIFont) -> NSAttributedString {
        
        let result = NSMutableAttributedString(attributedString: self)
        
        result.removeAttribute(NSAttributedString.Key.font, range: NSRange(location: 0, length: self.length))
        result.addAttribute(NSAttributedString.Key.font, value: font, range: NSRange(location: 0, length: self.length))
        
        return result
        
        
    }
    
    func addItalics(font : UIFont) -> NSAttributedString {
        
        let result = NSMutableAttributedString(attributedString: self)
        
        result.addAttribute(NSAttributedString.Key.font, value: font.italic(), range: NSRange(location: 0, length: self.length))
        
        return result
        
        
    }
    
    func removeItalics(font : UIFont) -> NSAttributedString {
        
        let result = NSMutableAttributedString(attributedString: self)
        
        result.removeAttribute(NSAttributedString.Key.font, range: NSRange(location: 0, length: self.length))
        result.addAttribute(NSAttributedString.Key.font, value: font, range: NSRange(location: 0, length: self.length))
        
        return result
        
        
    }
    
    func boldItalics(font : UIFont) -> NSAttributedString {
        let result = NSMutableAttributedString(attributedString: self)
        
        result.addAttribute(NSAttributedString.Key.font, value: font.boldItalics(), range: NSRange(location: 0, length: self.length))
        
        return result
    }
    
    func addUnderline() -> NSAttributedString {
        
        let result = NSMutableAttributedString(attributedString: self)
        
        result.addAttribute(NSAttributedString.Key.underlineStyle, value: NSUnderlineStyle.single.rawValue, range: NSRange(location: 0, length: self.length))
        
        return result
        
        
    }
    
    
    func removeUnderline() -> NSAttributedString {
        
        let result = NSMutableAttributedString(attributedString: self)
        
        result.removeAttribute(NSAttributedString.Key.underlineStyle, range: NSRange(location: 0, length: self.length))
        
        return result
        
        
    }
    
    
}
