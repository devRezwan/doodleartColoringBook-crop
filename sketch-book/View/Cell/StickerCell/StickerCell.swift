//
//  StickerCell.swift
//  sketch-book
//
//  Created by Odyssey Apps on 11/7/22.
//

import UIKit

class StickerCell: UICollectionViewCell {
    @IBOutlet weak var imageView: UIImageView!
    @IBOutlet weak var lockImageView: UIImageView!
    override func awakeFromNib() {
        super.awakeFromNib()
        layer.cornerRadius = 5
        clipsToBounds = true
    }

}
