//
//  ColorCell.swift
//  sketch-book-new
//
//  Created by Odyssey Apps on 11/1/22.
//

import UIKit

class ColorCell: UICollectionViewCell {

    @IBOutlet weak var imageView: UIImageView!
    override func awakeFromNib() {
        super.awakeFromNib()
        
        imageView.clipsToBounds = true
        imageView.layer.cornerRadius = Devices.isPad ? 28: 13
    }
    
    func colorSelected(_ select:Bool){
        DispatchQueue.main.async {
            if select {
                self.imageView.image = AppImage.colorSelect
            }else{
                self.imageView.image = nil
            }
            
           
        }
    }
    
    

}
