//
//  ColorPaletteCellColor.swift
//  sketch-book
//
//  Created by Odyssey Apps on 12/22/22.
//

import UIKit

class ColorPaletteCellColor: UICollectionViewCell {

    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }
    
        override var isHighlighted: Bool {
            didSet {
                self.layer.borderColor = UIColor.white.cgColor
                if isHighlighted{
                    self.layer.borderWidth = 2
                    self.alpha = 0.8
                }else{
                    DispatchQueue.main.asyncAfter(deadline: .now()+0.2) {
                        self.layer.borderWidth = 0
                        self.alpha = 1
                    }
                    
                }
               
                //print(" select -----> \(isHighlighted)")
    
            }
        }

}
