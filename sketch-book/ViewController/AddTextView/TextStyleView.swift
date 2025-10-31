//
//  TextStyleView.swift
//  DrawPad
//
//  Created by PC on 4/21/22.
//  Copyright © 2022 Cloud App. All rights reserved.
//

import Foundation
import UIKit



var autocapitalizationType_G:UITextAutocapitalizationType = .words
var isBold_G = false
var isItalic_G = false
var isUnderline_G = false
var isStrikethrough_G = false




extension AddTextViewController{
    
    func createViewsForFormatView(){
      
        topSection.isUserInteractionEnabled = true
        
        topSection.frame = CGRect(
            x: 15,
            y: 0,
            width: textStyleView.frame.width - 30,
            height: textStyleView.frame.height/2 - 5)
        
        bottomLeftSection.frame = CGRect(
            x: 15,
            y: textStyleView.frame.height/2 + 0,
            width: ((textStyleView.frame.width - 30)/2) - 5,
            height: textStyleView.frame.height/2 - 5)
        
        bottomRightSection.frame = CGRect(
            x: bottomLeftSection.frame.maxX + 10,
            y: textStyleView.frame.height/2 + 0,
            width: ((textStyleView.frame.width - 30)/2) - 5,
            height: textStyleView.frame.height/2 - 5)
        
        
        topSection.backgroundColor = UIColor.SectionColor
        bottomLeftSection.backgroundColor = UIColor.SectionColor
        bottomRightSection.backgroundColor = UIColor.SectionColor
        
        topSection.layer.cornerRadius = 10
        bottomLeftSection.layer.cornerRadius = 10
        bottomRightSection.layer.cornerRadius = 10
        
        topSection.layer.masksToBounds = true
        bottomLeftSection.layer.masksToBounds = true
        bottomRightSection.layer.masksToBounds = true
        
        textStyleView.addSubview(topSection)
        textStyleView.addSubview(bottomLeftSection)
        textStyleView.addSubview(bottomRightSection)
        
       
        
        
        let paddingBetweenButtons : CGFloat = 15
        let numberOfButtons : CGFloat = 4
        let topSectionEachSegmentWidth = (topSection.frame.width - (paddingBetweenButtons*(numberOfButtons+1)))/numberOfButtons
        
        textFormat_boldButton.frame = CGRect(x: paddingBetweenButtons*1, y: 0, width: topSectionEachSegmentWidth, height: topSection.frame.height - 20)
        textFormat_italicsButton.frame = CGRect(x: (paddingBetweenButtons*2)+(topSectionEachSegmentWidth*1), y: 0, width: topSectionEachSegmentWidth, height: topSection.frame.height - 20)
        textFormat_underlineButton.frame = CGRect(x: (paddingBetweenButtons*3)+(topSectionEachSegmentWidth*2), y: 0, width: topSectionEachSegmentWidth, height: topSection.frame.height - 20)
        textFormat_strikeThroughButton.frame = CGRect(x: (paddingBetweenButtons*4)+(topSectionEachSegmentWidth*3), y: 0, width: topSectionEachSegmentWidth, height: topSection.frame.height - 20)
        
        textFormat_boldButton.center.y = topSection.frame.height/2
        textFormat_italicsButton.center.y = topSection.frame.height/2
        textFormat_underlineButton.center.y = topSection.frame.height/2
        textFormat_strikeThroughButton.center.y = topSection.frame.height/2
        
        textFormat_boldButton.backgroundColor = .clear
        textFormat_italicsButton.backgroundColor = .clear
        textFormat_underlineButton.backgroundColor = .clear
        textFormat_strikeThroughButton.backgroundColor = .clear
        
        
        
        let v1 = UIView()
        v1.frame = CGRect(x: 0, y: 0, width: 2, height: topSection.frame.height/2)
        v1.backgroundColor = UIColor.SeparationVerticalColor
        
        let v2 = UIView()
        v2.frame = CGRect(x: 0, y: 0, width: 2, height: topSection.frame.height/2)
        v2.backgroundColor = UIColor.SeparationVerticalColor
        
        let v3 = UIView()
        v3.frame = CGRect(x: 0, y: 0, width: 2, height: topSection.frame.height/2)
        v3.backgroundColor = UIColor.SeparationVerticalColor
        
        
        v1.center.x = textFormat_boldButton.frame.maxX + paddingBetweenButtons/2
        v2.center.x = textFormat_italicsButton.frame.maxX + paddingBetweenButtons/2
        v3.center.x = textFormat_underlineButton.frame.maxX + paddingBetweenButtons/2
        
        v1.center.y = textFormat_boldButton.center.y
        v2.center.y = textFormat_boldButton.center.y
        v3.center.y = textFormat_boldButton.center.y
        
        textFormat_boldButton.setImage(UIImage(named: "text-style-bold"), for: .normal)
        textFormat_italicsButton.setImage(UIImage(named: "text-style-italic"), for: .normal)
        textFormat_underlineButton.setImage(UIImage(named: "text-style-under-line"), for: .normal)
        textFormat_strikeThroughButton.setImage(UIImage(named: "text-style-strike-through"), for: .normal)
        
        
        textFormat_boldButton.contentHorizontalAlignment = .fill
        textFormat_boldButton.contentVerticalAlignment = .fill
        textFormat_boldButton.imageView?.contentMode = .scaleAspectFit
        
        textFormat_italicsButton.contentHorizontalAlignment = .fill
        textFormat_italicsButton.contentVerticalAlignment = .fill
        textFormat_italicsButton.imageView?.contentMode = .scaleAspectFit
        
        textFormat_underlineButton.contentHorizontalAlignment = .fill
        textFormat_underlineButton.contentVerticalAlignment = .fill
        textFormat_underlineButton.imageView?.contentMode = .scaleAspectFit
        
        textFormat_strikeThroughButton.contentHorizontalAlignment = .fill
        textFormat_strikeThroughButton.contentVerticalAlignment = .fill
        textFormat_strikeThroughButton.imageView?.contentMode = .scaleAspectFit
        
        
        
        topSection.addSubview(textFormat_boldButton)
        topSection.addSubview(textFormat_italicsButton)
        topSection.addSubview(textFormat_underlineButton)
        topSection.addSubview(textFormat_strikeThroughButton)
        
        
        topSection.addSubview(v1)
        topSection.addSubview(v2)
        topSection.addSubview(v3)
        
        
        textFormat_boldButton.addTarget(self, action: #selector(boldAction), for: .touchUpInside)
        textFormat_italicsButton.addTarget(self, action: #selector(italicsAction), for: .touchUpInside)
        textFormat_underlineButton.addTarget(self, action: #selector(underlineAction), for: .touchUpInside)
        textFormat_strikeThroughButton.addTarget(self, action: #selector(strikethroughAction), for: .touchUpInside)
        
        
        
        
        textFormat_boldButton.layer.cornerRadius = selectionRadius
        textFormat_italicsButton.layer.cornerRadius = selectionRadius
        textFormat_underlineButton.layer.cornerRadius = selectionRadius
        textFormat_strikeThroughButton.layer.cornerRadius = selectionRadius
        
        
        textFormat_boldButton.layer.masksToBounds = true
        textFormat_italicsButton.layer.masksToBounds = true
        textFormat_underlineButton.layer.masksToBounds = true
        textFormat_strikeThroughButton.layer.masksToBounds = true
        
        
        
        
        
        
        
        
        
        
        let paddingBetweenBottomButtons : CGFloat = 10
        let numberOfBottomButtons : CGFloat = 3
        let bottomSectionEachSegmentWidth = (bottomLeftSection.frame.width - (paddingBetweenBottomButtons*(numberOfBottomButtons+1)))/numberOfBottomButtons
        
        textFormat_allCapsModeButton.frame = CGRect(x: paddingBetweenBottomButtons*1, y: 0, width: bottomSectionEachSegmentWidth, height: bottomLeftSection.frame.height - 15)
        textFormat_wordsCapModeButton.frame = CGRect(x: (paddingBetweenBottomButtons*2)+(bottomSectionEachSegmentWidth*1), y: 0, width: bottomSectionEachSegmentWidth, height: bottomLeftSection.frame.height - 15)
        textFormat_allSmallModeButton.frame = CGRect(x: (paddingBetweenBottomButtons*3)+(bottomSectionEachSegmentWidth*2), y: 0, width: bottomSectionEachSegmentWidth, height: bottomLeftSection.frame.height - 15)
        textFormat_leftAlignmentButton.frame = CGRect(x: paddingBetweenBottomButtons*1, y: 0, width: bottomSectionEachSegmentWidth, height: bottomLeftSection.frame.height - 15)
        textFormat_centerAlignementButton.frame = CGRect(x: (paddingBetweenBottomButtons*2)+(bottomSectionEachSegmentWidth*1), y: 0, width: bottomSectionEachSegmentWidth, height: bottomLeftSection.frame.height - 15)
        textFormat_rightAlignmentButton.frame = CGRect(x: (paddingBetweenBottomButtons*3)+(bottomSectionEachSegmentWidth*2), y: 0, width: bottomSectionEachSegmentWidth, height: bottomLeftSection.frame.height - 15)
        
        textFormat_allCapsModeButton.center.y = bottomLeftSection.frame.height/2
        textFormat_wordsCapModeButton.center.y = bottomLeftSection.frame.height/2
        textFormat_allSmallModeButton.center.y = bottomLeftSection.frame.height/2
        textFormat_leftAlignmentButton.center.y = bottomLeftSection.frame.height/2
        textFormat_centerAlignementButton.center.y = bottomLeftSection.frame.height/2
        textFormat_rightAlignmentButton.center.y = bottomLeftSection.frame.height/2
        
        
        textFormat_allCapsModeButton.backgroundColor = .clear
        textFormat_wordsCapModeButton.backgroundColor = .clear
        textFormat_allSmallModeButton.backgroundColor = .clear
        textFormat_leftAlignmentButton.backgroundColor = .clear
        textFormat_centerAlignementButton.backgroundColor = .clear
        textFormat_rightAlignmentButton.backgroundColor = .clear
        
        
        
        textFormat_allCapsModeButton.setTitle("AA", for: .normal)
        textFormat_wordsCapModeButton.setTitle("Aa", for: .normal)
        textFormat_allSmallModeButton.setTitle("aa", for: .normal)
        textFormat_leftAlignmentButton.setImage(#imageLiteral(resourceName: "text-left-align"), for: .normal)
        textFormat_centerAlignementButton.setImage(#imageLiteral(resourceName: "text-center-align"), for: .normal)
        textFormat_rightAlignmentButton.setImage(#imageLiteral(resourceName: "text-right-align"), for: .normal)
        
        
        textFormat_leftAlignmentButton.contentHorizontalAlignment = .fill
        textFormat_leftAlignmentButton.contentVerticalAlignment = .fill
        textFormat_leftAlignmentButton.imageView?.contentMode = .scaleAspectFit
        
        textFormat_centerAlignementButton.contentHorizontalAlignment = .fill
        textFormat_centerAlignementButton.contentVerticalAlignment = .fill
        textFormat_centerAlignementButton.imageView?.contentMode = .scaleAspectFit
        
        textFormat_rightAlignmentButton.contentHorizontalAlignment = .fill
        textFormat_rightAlignmentButton.contentVerticalAlignment = .fill
        textFormat_rightAlignmentButton.imageView?.contentMode = .scaleAspectFit
        
        
        bottomLeftSection.addSubview(textFormat_allCapsModeButton)
        bottomLeftSection.addSubview(textFormat_wordsCapModeButton)
        bottomLeftSection.addSubview(textFormat_allSmallModeButton)
        bottomRightSection.addSubview(textFormat_leftAlignmentButton)
        bottomRightSection.addSubview(textFormat_centerAlignementButton)
        bottomRightSection.addSubview(textFormat_rightAlignmentButton)
        
        
        
        textFormat_allCapsModeButton.addTarget(self, action: #selector(allCapsModeAction), for: .touchUpInside)
        textFormat_wordsCapModeButton.addTarget(self, action: #selector(wordsCapModeAction), for: .touchUpInside)
        textFormat_allSmallModeButton.addTarget(self, action: #selector(allSmallModeAction), for: .touchUpInside)
        textFormat_leftAlignmentButton.addTarget(self, action: #selector(leftAlignmentAction), for: .touchUpInside)
        textFormat_centerAlignementButton.addTarget(self, action: #selector(centerAlignementAction), for: .touchUpInside)
        textFormat_rightAlignmentButton.addTarget(self, action: #selector(rightAlignmentAction), for: .touchUpInside)
        
        
        switch textView.textAlignment {
        case .left:leftAlignmentAction()
        case .center: centerAlignementAction()
        case .right: rightAlignmentAction()
        case .natural, .justified : print("")
       
        }
        
        
        switch autocapitalizationType {
        case .none: allSmallModeAction()
        case .words: wordsCapModeAction()
        case .sentences: print("")
        case .allCharacters: allCapsModeAction()
        }
        
        
        textFormat_allCapsModeButton.layer.cornerRadius = selectionRadius
        textFormat_wordsCapModeButton.layer.cornerRadius = selectionRadius
        textFormat_allSmallModeButton.layer.cornerRadius = selectionRadius
        textFormat_leftAlignmentButton.layer.cornerRadius = selectionRadius
        textFormat_centerAlignementButton.layer.cornerRadius = selectionRadius
        textFormat_rightAlignmentButton.layer.cornerRadius = selectionRadius
        
        
        textFormat_allCapsModeButton.layer.masksToBounds = true
        textFormat_wordsCapModeButton.layer.masksToBounds = true
        textFormat_allSmallModeButton.layer.masksToBounds = true
        textFormat_leftAlignmentButton.layer.masksToBounds = true
        textFormat_centerAlignementButton.layer.masksToBounds = true
        textFormat_rightAlignmentButton.layer.masksToBounds = true
        
        
        
        let center_textFormat_boldButton_x : CGFloat = textFormat_boldButton.center.x
        let center_textFormat_italicsButton_x : CGFloat = textFormat_italicsButton.center.x
        let center_textFormat_underlineButton_x : CGFloat = textFormat_underlineButton.center.x
        let center_textFormat_strikeThroughButton_x : CGFloat = textFormat_strikeThroughButton.center.x
        
        
        textFormat_boldButton.frame.size.width = topSection.frame.height - 20
        textFormat_italicsButton.frame.size.width = topSection.frame.height - 20
        textFormat_underlineButton.frame.size.width = topSection.frame.height - 20
        textFormat_strikeThroughButton.frame.size.width = topSection.frame.height - 20
        
        textFormat_boldButton.center.x = center_textFormat_boldButton_x
        textFormat_italicsButton.center.x = center_textFormat_italicsButton_x
        textFormat_underlineButton.center.x = center_textFormat_underlineButton_x
        textFormat_strikeThroughButton.center.x = center_textFormat_strikeThroughButton_x
        
    
        if isBold{
            textFormat_boldButton.selectView()
        }
        if isItalic{
            textFormat_italicsButton.selectView()
        }
        
        
        if isUnderline{
            textFormat_underlineButton.selectView()
            textView.attributedText = textView.attributedText.addUnderline()
        }
        if isStrikethrough{
            textFormat_strikeThroughButton.selectView()
            textView.attributedText = textView.attributedText!.addStrikeThrough()
        }
        
    }
}



extension AddTextViewController{
    @objc func boldAction(){
        print("\(#function)")
        isBold.toggle()
        
        if isBold{
            textView.font = textView.font?.bold()
            if isItalic{
                textView.font = textView.font?.boldItalics()
            }
            textFormat_boldButton.selectView()
            
        }else{
            textView.font = UIFont(name: newFontName, size: globalFontSize)
            if isItalic{
                textView.font = textView.font?.italic()
            }
            textFormat_boldButton.deSelectView()

        }
        fitTextView(textView)
        
        
    }
    
    
    
    @objc func italicsAction(){
        print("\(#function)")
        isItalic.toggle()
        if isItalic{
            textView.font = textView.font?.italic()
            if isBold{
                textView.font = textView.font?.boldItalics()
            }
            textFormat_italicsButton.selectView()
          
        }else{
            textView.font = UIFont(name: newFontName, size: globalFontSize)
            if isBold{
                textView.font = textView.font?.bold()
            }
            textFormat_italicsButton.deSelectView()
        }
        
        
        fitTextView(textView)

       
      
    }
    
    @objc func underlineAction(){
        print("\(#function)")
        isUnderline.toggle()
        if isUnderline{
            textFormat_underlineButton.selectView()
            textView.attributedText = textView.attributedText.addUnderline()
        }else{
            textFormat_underlineButton.deSelectView()
            textView.attributedText = textView.attributedText.removeUnderline()
        }
       
       
        
        
    }
    
    @objc func strikethroughAction(){
        print("\(#function)")
        isStrikethrough.toggle()
        if isStrikethrough{
            textFormat_strikeThroughButton.selectView()
            textView.attributedText = textView.attributedText.addStrikeThrough()
        }else{
            textFormat_strikeThroughButton.deSelectView()
            textView.attributedText = textView.attributedText.removeStrikeThrough()
        }
          
    }
    
    
    @objc func allCapsModeAction(){
        print("\(#function)")
        textFormat_allCapsModeButton.layer.borderWidth = selectionBorderWidth
        textFormat_allCapsModeButton.layer.borderColor = UIColor.white.cgColor
        textFormat_wordsCapModeButton.layer.borderWidth = selectionBorderWidth
        textFormat_wordsCapModeButton.layer.borderColor = UIColor.clear.cgColor
        textFormat_allSmallModeButton.layer.borderWidth = selectionBorderWidth
        textFormat_allSmallModeButton.layer.borderColor = UIColor.clear.cgColor
        
        
        textFormat_allCapsModeButton.backgroundColor = UIColor.SelectionColor
        textFormat_wordsCapModeButton.backgroundColor = UIColor.clear
        textFormat_allSmallModeButton.backgroundColor = UIColor.clear
        
        textView.attributedText = textView.attributedText.uppercased()
        textView.autocapitalizationType = .allCharacters
        autocapitalizationType = textView.autocapitalizationType
        fitTextView(textView)
    }
    @objc func wordsCapModeAction(){
        print("\(#function)")
        textFormat_allCapsModeButton.layer.borderWidth = selectionBorderWidth
        textFormat_allCapsModeButton.layer.borderColor = UIColor.clear.cgColor
        textFormat_wordsCapModeButton.layer.borderWidth = selectionBorderWidth
        textFormat_wordsCapModeButton.layer.borderColor = UIColor.white.cgColor
        textFormat_allSmallModeButton.layer.borderWidth = selectionBorderWidth
        textFormat_allSmallModeButton.layer.borderColor = UIColor.clear.cgColor
        
        
        textFormat_allCapsModeButton.backgroundColor = UIColor.clear
        textFormat_wordsCapModeButton.backgroundColor = UIColor.SelectionColor
        textFormat_allSmallModeButton.backgroundColor = UIColor.clear
        textView.autocapitalizationType = .words
        autocapitalizationType = textView.autocapitalizationType
        textView.attributedText = textView.attributedText.wordsUppercased()
        fitTextView(textView)
    }
    @objc func allSmallModeAction(){
        print("\(#function)")
        
        textFormat_allCapsModeButton.layer.borderWidth = selectionBorderWidth
        textFormat_allCapsModeButton.layer.borderColor = UIColor.clear.cgColor
        textFormat_wordsCapModeButton.layer.borderWidth = selectionBorderWidth
        textFormat_wordsCapModeButton.layer.borderColor = UIColor.clear.cgColor
        textFormat_allSmallModeButton.layer.borderWidth = selectionBorderWidth
        textFormat_allSmallModeButton.layer.borderColor = UIColor.white.cgColor
        
        textFormat_allCapsModeButton.backgroundColor = UIColor.clear
        textFormat_wordsCapModeButton.backgroundColor = UIColor.clear
        textFormat_allSmallModeButton.backgroundColor = UIColor.SelectionColor
        
        textView.attributedText = textView.attributedText.lowercased()
        textView.autocapitalizationType = .none
        autocapitalizationType = textView.autocapitalizationType
        fitTextView(textView)
        
    }
    @objc func leftAlignmentAction(){
        print("\(#function)")
        textView.textAlignment = .left
        
        
        textFormat_leftAlignmentButton.layer.borderWidth = selectionBorderWidth
        textFormat_leftAlignmentButton.layer.borderColor = UIColor.white.cgColor
        textFormat_centerAlignementButton.layer.borderWidth = selectionBorderWidth
        textFormat_centerAlignementButton.layer.borderColor = UIColor.clear.cgColor
        textFormat_rightAlignmentButton.layer.borderWidth = selectionBorderWidth
        textFormat_rightAlignmentButton.layer.borderColor = UIColor.clear.cgColor
        
        
        textFormat_leftAlignmentButton.backgroundColor = UIColor.SelectionColor
        textFormat_centerAlignementButton.backgroundColor = UIColor.clear
        textFormat_rightAlignmentButton.backgroundColor = UIColor.clear
        
        
    }
    @objc func centerAlignementAction(){
        print("\(#function)")
        textView.textAlignment = .center
        textFormat_leftAlignmentButton.layer.borderWidth = selectionBorderWidth
        textFormat_leftAlignmentButton.layer.borderColor = UIColor.clear.cgColor
        textFormat_centerAlignementButton.layer.borderWidth = selectionBorderWidth
        textFormat_centerAlignementButton.layer.borderColor = UIColor.white.cgColor
        textFormat_rightAlignmentButton.layer.borderWidth = selectionBorderWidth
        textFormat_rightAlignmentButton.layer.borderColor = UIColor.clear.cgColor
        
        
        textFormat_leftAlignmentButton.backgroundColor = UIColor.clear
        textFormat_centerAlignementButton.backgroundColor = UIColor(named: "SelectionColor")
        textFormat_rightAlignmentButton.backgroundColor = UIColor.clear
        
    }
    @objc func rightAlignmentAction(){
        print("\(#function)")
        textView.textAlignment = .right
        
        textFormat_leftAlignmentButton.layer.borderWidth = selectionBorderWidth
        textFormat_leftAlignmentButton.layer.borderColor = UIColor.clear.cgColor
        textFormat_centerAlignementButton.layer.borderWidth = selectionBorderWidth
        textFormat_centerAlignementButton.layer.borderColor = UIColor.clear.cgColor
        textFormat_rightAlignmentButton.layer.borderWidth = selectionBorderWidth
        textFormat_rightAlignmentButton.layer.borderColor = UIColor.white.cgColor
        
        
        textFormat_leftAlignmentButton.backgroundColor = UIColor.clear
        textFormat_centerAlignementButton.backgroundColor = UIColor.clear
        textFormat_rightAlignmentButton.backgroundColor = UIColor.SelectionColor
        
    }
    
    func refreshText(){
        DispatchQueue.main.async {
            if self.isUnderline{
                self.textView.attributedText = self.textView.attributedText.addUnderline()
            }
            if self.isStrikethrough{
                self.textView.attributedText = self.textView.attributedText!.addStrikeThrough()
            }
        }
        
    }
    
    
    
}


extension UIButton{
    func selectView(){
        self.layer.borderWidth = 1
        self.layer.borderColor = UIColor.white.cgColor
        self.backgroundColor = UIColor.SelectionColor
    }
    func deSelectView(){
        self.layer.borderWidth = 0
        self.layer.borderColor = UIColor.clear.cgColor
        self.backgroundColor = .clear
    }
}
