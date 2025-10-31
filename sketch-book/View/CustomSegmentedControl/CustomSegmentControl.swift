//
//  CustomSegmentControl.swift
//  Cut Paste
//
//  Created by odysseyMacPro1 on 5/9/22.
//  Copyright © 2022 Odyssey Apps Ltd. All rights reserved.
//

import Foundation
import UIKit

class CustomSegmentedControl: UISegmentedControl{
    private let segmentInset: CGFloat = 5       //your inset amount
    private let segmentImage: UIImage? = UIImage(color: UIColor(red: 0, green: 175/255, blue: 234/255, alpha: 1.0))    //your selected color

    override func layoutSubviews(){
        super.layoutSubviews()
        
        self.backgroundColor = UIColor.menu

        //background
        layer.cornerRadius = bounds.height/2
        //foreground
        let foregroundIndex = numberOfSegments
        if subviews.indices.contains(foregroundIndex), let foregroundImageView = subviews[foregroundIndex] as? UIImageView
        {
            foregroundImageView.bounds = foregroundImageView.bounds.insetBy(dx: segmentInset, dy: segmentInset)
            foregroundImageView.image = segmentImage    //substitute with our own colored image
            foregroundImageView.layer.removeAnimation(forKey: "SelectionBounds")    //this removes the weird scaling animation!
            foregroundImageView.layer.masksToBounds = true
            foregroundImageView.layer.cornerRadius = foregroundImageView.bounds.height/2
        }
    }
}


