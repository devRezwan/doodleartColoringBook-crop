//
//  QuoteCell.swift
//  sketch-book
//
//  Created by Odyssey Apps on 11/3/22.
//

import UIKit

class QuoteCell: UICollectionViewCell {
    @IBOutlet weak var imageView: UIImageView!
    @IBOutlet weak var lockImageView: UIImageView!
    override func awakeFromNib() {
        super.awakeFromNib()
        layer.cornerRadius = 5
        clipsToBounds = true
    }

}
