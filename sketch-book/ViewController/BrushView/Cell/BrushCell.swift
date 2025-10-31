//
//  BrushCell.swift
//  sketch-book
//
//  Created by Rezwan on 3/27/24.
//

import UIKit

class BrushCell: UICollectionViewCell {

    @IBOutlet weak var selectView: UIView!
    @IBOutlet weak var imageView: UIImageView!
    @IBOutlet weak var name: UILabel!
    override func awakeFromNib() {
        super.awakeFromNib()
        
        layer.cornerRadius = 16
        clipsToBounds = true
        imageView.layer.cornerRadius = 15
        imageView.clipsToBounds = true
        imageView.backgroundColor = .white
        selectView.isHidden = true
        
    }
    
    override var isSelected: Bool{
        didSet{
            selectView.isHidden = !isSelected
        }
    }

}
