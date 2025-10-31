//
//  MenuCell.swift
//  sketch-book-new
//
//  Created by Odyssey Apps on 11/1/22.
//

import UIKit

class MenuCell: UICollectionViewCell {
    
    @IBOutlet weak var imageView: UIImageView!
    @IBOutlet weak var bgimageView: UIImageView!
    var menu: Menu!

    override func awakeFromNib() {
        super.awakeFromNib()
        bgimageView.layer.cornerRadius = 5
    }
    

    var isActive:Bool = true{
        didSet{
            if menu.type == .Undo ||  menu.type == .Redo{
                imageView.alpha = isActive ? 1.0 :0.5
            }
        }
    }
    
    
    override var isSelected: Bool{
        didSet{
            if isSelected {
                if let menu = menu{
                    if menu.type == .left ||  menu.type == .Right ||  menu.type == .Undo ||  menu.type == .Redo{
                        return
                    }
                }
                self.bgimageView.backgroundColor = UIColor.menuSelect
            }else{
                self.bgimageView.backgroundColor = .clear
            }
        }
    }
    
    
    override var isHighlighted: Bool {
        didSet {
            if menu.type == .Undo ||  menu.type == .Redo{
                if isActive{
                   // print(" select -----> \(isHighlighted)")
                    let bgColor = UIColor(red: 0/255, green: 176/255, blue: 229/255, alpha: 1)
                    self.bgimageView.backgroundColor  = isHighlighted ? bgColor : .clear
                }

            }

        }
    }
    
    

}
