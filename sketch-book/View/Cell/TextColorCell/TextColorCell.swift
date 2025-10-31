//
//  TextColorCell.swift
//  sketch-book
//
//  Created by Odyssey Apps on 11/15/22.
//

import Foundation
import UIKit


final class TextColorCell: UICollectionViewCell {
    let clearImage = UIImageView(frame: .zero)
    let selectImage = UIImageView(frame: .zero)
    let lockImage = UIImageView(frame: .zero)
    
    
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        
        
        self.layer.cornerRadius = 5
        self.layer.borderWidth = 1
        self.clipsToBounds = true
        self.layer.borderColor = UIColor.white.cgColor
        
        clearImage.image = UIImage(named: "text-color-clear")
        clearImage.backgroundColor = .white
        clearImage.contentMode = .scaleAspectFit
        contentView.addSubview(clearImage)
        clearImage.isHidden = true
        
        
        selectImage.image = UIImage(named: "text-color-select")
        selectImage.contentMode = .scaleAspectFit
        contentView.addSubview(selectImage)
        selectImage.isHidden = true
        lockImage.image = UIImage(named: "text-lock")
        lockImage.isHidden = true
        lockImage.contentMode = .scaleAspectFit
        contentView.addSubview(lockImage)
        layoutSubviews()
        
    }
    
    required init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        clearImage.frame = self.bounds
        selectImage.frame = self.bounds
        lockImage.frame = CGRect(x: self.bounds.width - 20, y: 0, width: 20, height: 20)
        
        
        
    }
    
    override var isSelected: Bool{
        didSet{
            selectImage.isHidden = !isSelected
            
        }
    }
    
    
    
}

