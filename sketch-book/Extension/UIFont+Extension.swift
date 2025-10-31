//
//  UIFont+Extension.swift
//  sketch-book
//
//  Created by Odyssey Apps on 11/15/22.
//

import UIKit

func FontList() -> [String] {
   
    
    var familyNames = UIFont.familyNames
    familyNames = familyNames.sorted(by: { $0 < $1 })
    familyNames = familyNames.filter(){$0 != "Bodoni Ornaments"}
    familyNames = familyNames.filter(){$0 != "Damascus"}
    
    for name in familyNames{
       // print("---->\(name) = isBold: \(UIFont(name: name, size: 20)?.bold().getTraitForBoldItalics().0) & isItalics: \(UIFont(name: name, size: 20)?.italic().getTraitForBoldItalics().1)")
    }
        return familyNames
}

extension UIFont {
    func withTraits(traits:UIFontDescriptor.SymbolicTraits) -> UIFont {
        let descriptor = fontDescriptor.withSymbolicTraits(traits)
        if descriptor != nil{
            return UIFont(descriptor: descriptor!, size: globalFontSize) //size 0 means keep the size as it is
        }else{
            return self
        }
    }
    
    func bold(fontSize:CGFloat = globalFontSize) -> UIFont {
        return withTraits(traits: .traitBold).withSize(fontSize)
    }
    
    func italic(fontSize:CGFloat = globalFontSize) -> UIFont {
        return withTraits(traits: .traitItalic).withSize(fontSize)
    }
    
    func boldItalics(fontSize:CGFloat = globalFontSize) -> UIFont {
        return withTraits(traits: [ .traitBold, .traitItalic ]).withSize(fontSize)
    }
    
    /// This function is used to know if a text font has bold and italics traits present or not
    /// - Returns: first -> isBold, last -> isItalics
    func getTraitForBoldItalics() -> (Bool,Bool){
        let font = CTFontCreateWithName(self.fontName as CFString, self.pointSize, nil)
        let traits = CTFontGetSymbolicTraits(font)
        let isItalic = (traits.rawValue & CTFontSymbolicTraits.italicTrait.rawValue) == CTFontSymbolicTraits.italicTrait.rawValue
        let isBold = (traits.rawValue & CTFontSymbolicTraits.boldTrait.rawValue) == CTFontSymbolicTraits.boldTrait.rawValue
        return (isBold,isItalic)
        
    }
    
}
