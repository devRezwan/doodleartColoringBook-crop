//
//  ColorView.swift
//  ColoringBook
//
//  Created by MacBook Pro on 12/28/16.
//  Copyright © 2016 Odyssey. All rights reserved.
//

import UIKit


class Palette: UIView {
    
    @IBInspectable var counterColor: UIColor = UIColor.red
    var shadow: UIColor = UIColor.clear
    var activation = false
    var colorArray = [UIColor]()
    var diffArray = [CGFloat]()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
    }
    convenience init(frame: CGRect, a: String, b:String, c:String, d:String, e:String, f:String, g:String, h:String, activation: Bool = false){
        
        self.init(frame: frame)
        colorArray.removeAll()
        colorArray.append(UIColor.init(hexString: a)!)
        colorArray.append(UIColor.init(hexString: b)!)
        colorArray.append(UIColor.init(hexString: c)!)
        colorArray.append(UIColor.init(hexString: d)!)
        colorArray.append(UIColor.init(hexString: e)!)
        colorArray.append(UIColor.init(hexString: f)!)
        colorArray.append(UIColor.init(hexString: g)!)
        colorArray.append(UIColor.init(hexString: h)!)
        self.activation = activation
    }
    
    required init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    override func draw(_ rect: CGRect) {
        
        
       
        
        //counterColor = colorArray[0]
        // Draw Each angle to the View
        diffArray.append(1.375 * π)
        diffArray.append(1.625 * π)
        diffArray.append(1.875 * π)
        diffArray.append(0.125 * π)
        diffArray.append(0.375 * π)
        diffArray.append(0.625 * π)
        diffArray.append(0.875 * π)
        diffArray.append(1.125 * π)
        diffArray.append(1.375 * π)
        
        // 1
        let center = CGPoint(x:bounds.width/2, y: bounds.height/2)
        print(center)
        
        // 2
        let radius: CGFloat = max(bounds.width-25, bounds.height-25)
        print(radius)
        
        // 3
        var arcWidth: CGFloat = 60
        if !HelperMethods.isIphone(){
            arcWidth = 85
        }
      
        
        
        
        for index in 0..<colorArray.count {
            
            let path = UIBezierPath(arcCenter: center, radius: radius/2 - arcWidth/2, startAngle: diffArray[index], endAngle: diffArray[index + 1], clockwise: true)
            
            path.lineWidth = arcWidth
            colorArray[index].setStroke()
            path.stroke()
        }
       
        
    }
}
