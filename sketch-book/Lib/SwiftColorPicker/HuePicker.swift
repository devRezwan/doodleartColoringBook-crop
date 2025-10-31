//  Created by Matthias Schlemm on 05/03/15.
//  Copyright (c) 2015 Sixpolys. All rights reserved.
//  Licensed under the MIT License.
//  URL: https://github.com/MrMatthias/SwiftColorPicker

import UIKit

@IBDesignable open class HuePicker: UISlider {
    
    var HSLBackground:UIImageView!
    var _h:CGFloat = 0.1111
    open var h:CGFloat { // [0,1]
        set(value) {
            _h = min(1, max(0, value))
            currentPoint = CGPoint(x: CGFloat(_h), y: 0)
            setNeedsDisplay()
        }
        get {
            return _h
        }
    }
    var image:UIImage?
    fileprivate var data:[UInt8]?
    fileprivate var currentPoint = CGPoint.zero
    open var handleColor:UIColor = UIColor.black
    
    open var onHueChange:((_ hue:CGFloat, _ finished:Bool) -> Void)?
    
    open func setHueFromColor(_ color:UIColor) {
        var h:CGFloat = 0
        color.getHue(&h, saturation: nil, brightness: nil, alpha: nil)
        self.h = h
        
        self.value = Float(h)
        
       
        
        
    }
    
    public override init(frame: CGRect) {
        super.init(frame: frame)
        setSliderStyle()
        
        
        
       
    }

    public required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
       
    }
    
   
    
    open override var frame: CGRect{
        didSet{
           let bgFrame =  CGRect(x: 0, y: 8, width: frame.width, height: 4)
            if HSLBackground == nil{
                HSLBackground =  UIImageView(frame: bgFrame)
               // HSLBackground.image = renderBitmap(size: bgFrame.size)
                HSLBackground.layer.cornerRadius = 2
                HSLBackground.clipsToBounds = true
               
                self.addSubview(HSLBackground)
            }else{
                HSLBackground.frame = bgFrame
            }
            
        }
    }
    
    
    func setSliderStyle(){

        self.minimumTrackTintColor = UIColor(red: 174/255, green: 173/255, blue: 178/255, alpha: 1)
        self.maximumTrackTintColor = UIColor(red: 174/255, green: 173/255, blue: 178/255, alpha: 1)
        
        self.minimumTrackTintColor = .clear
        self.maximumTrackTintColor = .clear
        
        let thumbView = UIView(frame: CGRect(origin: .zero, size: CGSize(width: 16, height: 16)))
        thumbView.backgroundColor = UIColor(red: 22/255, green: 118/255, blue: 231/255, alpha: 1)
        thumbView.layer.cornerRadius = 8
        let thumbImage = thumbView.image()
        
        self.setThumbImage(thumbImage, for: .normal)
    }
    
    
  /*
    func renderBitmap(size:CGSize)-> UIImage? {
//        var data:[UInt8]?
//          
//           
//           let width = UInt(size.width)
//           let height = UInt(size.height)
//           
//           if  data == nil {
//               data = [UInt8](repeating: UInt8(255), count: Int(width * height) * 4)
//           }
//
//           var p = 0.0
//           var q = 0.0
//           var t = 0.0
//
//           var i = 0
//           //_ = 255
//           var double_v:Double = 0
//           var double_s:Double = 0
//           let widthRatio:Double = 360 / Double(size.width)
//           var d = data!
//           for hi in 0..<Int(size.width) {
//               let double_h:Double = widthRatio * Double(hi) / 60
//               let sector:Int = Int(floor(double_h))
//               let f:Double = double_h - Double(sector)
//               let f1:Double = 1.0 - f
//               double_v = Double(1)
//               double_s = Double(1)
//               p = double_v * (1.0 - double_s) * 255
//               q = double_v * (1.0 - double_s * f) * 255
//               t = double_v * ( 1.0 - double_s  * f1) * 255
//               let v255 = double_v * 255
//               i = hi * 4
//               switch(sector) {
//               case 0:
//                   d[i+1] = UInt8(v255)
//                   d[i+2] = UInt8(t)
//                   d[i+3] = UInt8(p)
//               case 1:
//                   d[i+1] = UInt8(q)
//                   d[i+2] = UInt8(v255)
//                   d[i+3] = UInt8(p)
//               case 2:
//                   d[i+1] = UInt8(p)
//                   d[i+2] = UInt8(v255)
//                   d[i+3] = UInt8(t)
//               case 3:
//                   d[i+1] = UInt8(p)
//                   d[i+2] = UInt8(q)
//                   d[i+3] = UInt8(v255)
//               case 4:
//                   d[i+1] = UInt8(t)
//                   d[i+2] = UInt8(p)
//                   d[i+3] = UInt8(v255)
//               default:
//                   d[i+1] = UInt8(v255)
//                   d[i+2] = UInt8(p)
//                   d[i+3] = UInt8(q)
//               }
//           }
//           var sourcei = 0
//           for v in 1..<Int(size.height) {
//               for s in 0..<Int(size.width) {
//                   sourcei = s * 4
//                   i = (v * Int(width) * 4) + sourcei
//                   d[i+1] = d[sourcei+1]
//                   d[i+2] = d[sourcei+2]
//                   d[i+3] = d[sourcei+3]
//               }
//           }
//           let colorSpace = CGColorSpaceCreateDeviceRGB()
//           let bitmapInfo = CGBitmapInfo(rawValue: CGImageAlphaInfo.premultipliedFirst.rawValue)
//
//           let provider = CGDataProvider(data: Data(bytes: d, count: d.count * MemoryLayout<UInt8>.size) as CFData)
//           let cgimg = CGImage(width: Int(width), height: Int(height), bitsPerComponent: 8, bitsPerPixel: 32, bytesPerRow: Int(width) * Int(MemoryLayout<UInt8>.size * 4),
//               space: colorSpace, bitmapInfo: bitmapInfo, provider: provider!, decode: nil, shouldInterpolate: true, intent: CGColorRenderingIntent.defaultIntent)
//           
//           
//           return UIImage(cgImage: cgimg!)
//
        
        return UIImage()
       }
    
    */
    
//    fileprivate func handleTouch(_ touch:UITouch, finished:Bool) {
//        let point = touch.location(in: self)
//        currentPoint = CGPoint(x: max(0, min(bounds.width, point.x)) / bounds.width , y: 0)
//        _h = currentPoint.x
//        onHueChange?(h, finished)
//        setNeedsDisplay()
//    }
//
//    override open func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
//        handleTouch(touches.first! as UITouch, finished: false)
//    }
//
//    override open func touchesMoved(_ touches: Set<UITouch>, with event: UIEvent?) {
//        handleTouch(touches.first! as UITouch, finished: false)
//    }
//
//    override open func touchesEnded(_ touches: Set<UITouch>, with event: UIEvent?) {
//        handleTouch(touches.first! as UITouch, finished: true)
//    }

    
//    override open func draw(_ rect: CGRect) {
//        if image == nil {
//            renderBitmap()
//        }
//        if let img = image {
//            img.draw(in: rect)
//        }
//
//        let handleRect = CGRect(x: bounds.width * currentPoint.x - (bounds.height/2), y: 0, width: bounds.height, height: bounds.height)
//        drawHueDragHandler(frame: handleRect)
//    }
//
   




}

