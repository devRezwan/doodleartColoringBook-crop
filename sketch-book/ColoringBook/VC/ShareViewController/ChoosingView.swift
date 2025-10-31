//
//  ChoosingView.swift
//  ColoringBook
//
//  Created by odysseyMacPro1 on 2/22/22.
//  Copyright © 2022 Odyssey. All rights reserved.
//

import UIKit

class ChoosingView: UIView {

    var segment1 = UIButton()
    var segment2 = UIButton()
    
    var selectedColor = UIColor.white
    var notSelectedColor = UIColor(red: 192/255, green: 192/255, blue: 192/255, alpha: 1.0)
    

    override init(frame: CGRect) {
        super.init(frame: frame)
        self.newInit(frame: frame)
    }
    
    
    func newInit(frame: CGRect) {
        self.frame = frame
        segment1.frame = CGRect(x: 0, y: 0, width: frame.width/2, height: frame.height)
        segment2.frame = CGRect(x: frame.width/2, y: 0, width: frame.width/2, height: frame.height)
        
        self.backgroundColor = UIColor(red: 192/255, green: 192/255, blue: 192/255, alpha: 1.0)
        self.setCorner(withRadius: 10)//frame.height/2)
        segment1.setTitle("Texture".localize(), for: .normal)
        segment1.setTitleColor(.black, for: .normal)
        segment2.setTitle("Vignette".localize(), for: .normal)
        segment2.setTitleColor(.black, for: .normal)
        
        segment1.layer.borderColor = notSelectedColor.cgColor
        segment1.layer.borderWidth = 5
        segment2.layer.borderColor = notSelectedColor.cgColor
        segment2.layer.borderWidth = 5
        
        self.addSubview(segment1)
        self.addSubview(segment2)
    }
    
    func setSegment1TapFunction(tapGesture : UITapGestureRecognizer){
        segment1.addGestureRecognizer(tapGesture)
    }
    
    func setSegment2TapFunction(tapGesture : UITapGestureRecognizer){
        segment2.addGestureRecognizer(tapGesture)
    }
    
    func selectSegment(currentSegmentIndex: Int){
        if currentSegmentIndex == 0{
            segment1.backgroundColor = selectedColor
            segment2.backgroundColor = notSelectedColor
            
            segment1.setCorner(withRadius: 10)//self.frame.height/2)
            segment1.frame.origin.x = 3
            self.sendSubviewToBack(segment2)
        }
        else{
            segment2.backgroundColor = selectedColor
            segment1.backgroundColor = notSelectedColor
            
            segment2.setCorner(withRadius: 10)//self.frame.height/2)
            segment2.frame.origin.x = self.frame.width/2 - 3
            self.sendSubviewToBack(segment1)
        }
        print("///s1\(segment1.frame)")
        print("///s2\(segment2.frame)")
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
}
