//
//  FontCell.swift
//  sketch-book
//
//  Created by Odyssey Apps on 11/15/22.
//

import Foundation
import UIKit

final class FontCell: UICollectionViewCell {
   
    let label = UILabel(frame: .zero)
    
    let selectImage = UIImageView(frame: .zero)
    let lockImage = UIImageView(frame: .zero)
    
    
    
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        
        
        self.layer.cornerRadius = 10
        self.layer.borderWidth = 1
        self.clipsToBounds = true
        self.layer.borderColor = UIColor.white.cgColor
        
      
       
        label.textAlignment = .center
        label.numberOfLines = 0
        label.contentMode = .center
        label.textColor = UIColor.white
        self.addSubview(label)
        self.backgroundColor = UIColor.SectionColor
       
        
        
        selectImage.image = UIImage(named: "text-font-select")
        selectImage.contentMode = .scaleAspectFit
        contentView.addSubview(selectImage)
        selectImage.isHidden = true
        selectImage.contentMode = .scaleAspectFit
        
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
        label.frame = self.bounds
        selectImage.frame = CGRect(x: self.bounds.width - 25, y: self.bounds.height - 25, width: 20, height: 20)
        lockImage.frame = CGRect(x: self.bounds.width - 20, y: 0, width: 20, height: 20)
        
        
        
        
    }
    
    override var isSelected: Bool{
        didSet{
            selectImage.isHidden = !isSelected
            
        }
    }
    
    
    
}

