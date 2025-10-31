//
//  ShapeCell.swift
//  sketch-book
//
//  Created by Odyssey Apps on 11/17/22.
//

import UIKit

class ShapeCell: UICollectionViewCell {
    @IBOutlet weak var imageView: UIImageView!
    @IBOutlet weak var lockImageView: UIImageView!
    override func awakeFromNib() {
        super.awakeFromNib()
        layer.cornerRadius = 5
        clipsToBounds = true
        imageView.transform = CGAffineTransform(scaleX: 0.5, y: 0.5)
    }

}
