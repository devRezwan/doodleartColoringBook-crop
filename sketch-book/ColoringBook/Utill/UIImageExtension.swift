//
//  UIImageExtension.swift
//  ColoringBook
//
//  Created by Admin on 2017-11-11.
//  Copyright © 2017 Odyssey. All rights reserved.
//

import Foundation
import UIKit

extension UIImage
{
    func resize(targetSize: CGSize) -> UIImage{
        let size = self.size
        
        let widthRatio  = targetSize.width  / self.size.width
        let heightRatio = targetSize.height / self.size.height
        
        // Figure out what our orientation is, and use that to form the rectangle
        var newSize: CGSize
        if(widthRatio > heightRatio) {
            newSize = CGSize(width: size.width * heightRatio, height: size.height * heightRatio)
        } else {
            newSize = CGSize(width: size.width * widthRatio,  height: size.height * widthRatio)
        }
        
        // This is the rect that we've calculated out and this is what is actually used below
        let rect = CGRect(x: 0, y: 0, width: newSize.width, height: newSize.height)
        
        // Actually do the resizing to the rect using the ImageContext stuff
        UIGraphicsBeginImageContextWithOptions(newSize, false, 1.0)
        self.draw(in: rect)
        let newImage = UIGraphicsGetImageFromCurrentImageContext()
        UIGraphicsEndImageContext()
        
        return newImage!
    }
}


extension UIImage {
    /// Save PNG in the Documents directory
    
    func save(_ name: String) {
        let path: String = "/Users/admin/Documents/StartingImages/"
        let url = URL(fileURLWithPath: path).appendingPathComponent(name)
        print(url)
        try! self.pngData()?.write(to: url)
        print("saved image at \(url)")
    }
}
