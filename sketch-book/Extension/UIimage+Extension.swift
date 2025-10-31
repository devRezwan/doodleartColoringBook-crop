//
//  UIimage+Extension.swift
//  sketch-book
//
//  Created by Odyssey Apps on 11/7/22.
//

import UIKit

extension UIImage{
    func resize(_ newSize:CGSize)->UIImage?{
//        UIGraphicsBeginImageContext(newSize)
//               self.draw(in: CGRect(x: 0, y: 0, width: newSize.width, height: newSize.height))
//               let newImage: UIImage? = UIGraphicsGetImageFromCurrentImageContext()
//               UIGraphicsEndImageContext()
//               return newImage
        
        let render = UIGraphicsImageRenderer(size: newSize)
        return render.image { ctx in
            self.draw(in: .init(origin: .zero, size: newSize))
        }
        
    }
    
    
    public convenience init?(color: UIColor, size: CGSize = CGSize(width: 1, height: 1)) {
        let rect = CGRect(origin: .zero, size: size)
        UIGraphicsBeginImageContextWithOptions(rect.size, false, 0.0)
        color.setFill()
        UIRectFill(rect)
        let image = UIGraphicsGetImageFromCurrentImageContext()
        UIGraphicsEndImageContext()
    
        guard let cgImage = image?.cgImage else { return nil }
        self.init(cgImage: cgImage)
    }
    
    
    func maskWithColor(color: UIColor) -> UIImage? {
        
        let maskImage = self.cgImage
        
        let width = self.size.width
        let height = self.size.height
        let bounds = CGRect(x: 0, y: 0, width: width, height: height)
        
        let colorSpace = CGColorSpaceCreateDeviceRGB()
        let bitmapInfo = CGBitmapInfo(rawValue: CGImageAlphaInfo.premultipliedLast.rawValue)
        let context = CGContext(data: nil, width: Int(width), height: Int(height), bitsPerComponent: 8, bytesPerRow: 0, space: colorSpace, bitmapInfo: bitmapInfo.rawValue)!
        
        context.clip(to: bounds, mask: maskImage!)
        context.setFillColor(color.cgColor)
        context.fill(bounds)
        
        if let cgImage = context.makeImage() {
            let coloredImage = UIImage(cgImage: cgImage)
            return coloredImage
        } else {
            return nil
        }
    }
    
    
    
}

extension CALayer {
    func makeSnapshot() -> UIImage? {
        let scale = UIScreen.main.scale
        UIGraphicsBeginImageContextWithOptions(frame.size, false, scale)
        defer { UIGraphicsEndImageContext() }
        guard let context = UIGraphicsGetCurrentContext() else { return nil }
        render(in: context)
        let screenshot = UIGraphicsGetImageFromCurrentImageContext()
        return screenshot
    }
}
