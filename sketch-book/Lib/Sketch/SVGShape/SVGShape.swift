//
//  SVGShape.swift
//  sketch-book
//
//  Created by Udoy Odyssey on 1/25/24.
//

import UIKit

class SVGShape: SketchTool {
    var lineWidth: CGFloat
    var lineColor: UIColor
    var lineAlpha: CGFloat
    var firstPoint: CGPoint
    var lastPoint: CGPoint
    var isFill: Bool
    var svgString :String
    var drawLayer = CALayer()
    var layer = CAShapeLayer()

    init() {
        lineWidth = 0
        lineColor = .blue
        lineAlpha = 0
        firstPoint = CGPoint(x: 0, y: 0)
        lastPoint = CGPoint(x: 0, y: 0)
        isFill = false
        svgString = "M73.2266 60L39.5 115L5.77342 60L39.5 5L73.2266 60Z"
    }
    
    func addlayer(){
        layer = CAShapeLayer()
        layer.name = "PenTool"
        drawLayer.addSublayer(layer)
        if isFill{
            layer.fillColor = lineColor.cgColor
          
        }else{
            layer.strokeColor = lineColor.cgColor
            layer.fillColor = UIColor.clear.cgColor
        }
    }
    

    internal func setInitialPoint(_ firstPoint: CGPoint) {
        self.firstPoint = firstPoint
        self.lastPoint = firstPoint
        addlayer()
    }

    internal func moveFromPoint(_ startPoint: CGPoint, toPoint endPoint: CGPoint) {
        lastPoint = endPoint
    }

    internal func draw() {
        guard let ctx = UIGraphicsGetCurrentContext() else { return }
        
    
        let w = lastPoint.x - self.firstPoint.x
        let h = lastPoint.x - firstPoint.x
        
        let rect = CGRect(
            x: firstPoint.x - (w*1.25),
            y: firstPoint.y - (h*1.25),
            width: w,
            height: h
        )
        
        let pathRef = CGPath.fromSvgPath(svgPath:svgString)
        
        
        var s = CGAffineTransform(scaleX: rect.width / 50, y: rect.height / 50)
        var a = CGAffineTransform(translationX: rect.minX, y: rect.minY)
        guard let pathRefTrans  = pathRef!.copy(using: &s)?.copy(using: &a) else { return }
       
        
//        ctx.setLineWidth(lineWidth)
//        ctx.setAlpha(lineAlpha)
//        ctx.addPath(pathRefTrans)
//        
//        if isFill{
//            ctx.setFillColor(lineColor.cgColor)
//            ctx.fillPath();
//        }else{
//            ctx.setStrokeColor(lineColor.cgColor)
//            ctx.strokePath()
//        }
        
        layer.lineWidth = lineWidth
        layer.path = pathRefTrans
        layer.lineWidth = lineWidth
        layer.opacity = Float(lineAlpha)
       
        if isFill{
            layer.fillColor = lineColor.cgColor
          
        }else{
            layer.strokeColor = lineColor.cgColor
            layer.fillColor = UIColor.clear.cgColor
        }
        
        
        

    }
    
    
}

class SVGShape2: SVGShape {
//    var lineWidth: CGFloat
//    var lineColor: UIColor
//    var lineAlpha: CGFloat
//    var firstPoint: CGPoint
//    var lastPoint: CGPoint
//    var isFill: Bool
//    var svgString :String
//
//    init() {
//        lineWidth = 0
//        lineColor = .blue
//        lineAlpha = 0
//        firstPoint = CGPoint(x: 0, y: 0)
//        lastPoint = CGPoint(x: 0, y: 0)
//        isFill = false
//        svgString = "M73.2266 60L39.5 115L5.77342 60L39.5 5L73.2266 60Z"
//    }
//
//    internal func setInitialPoint(_ firstPoint: CGPoint) {
//        self.firstPoint = firstPoint
//        self.lastPoint = firstPoint
//    }
//
//    internal func moveFromPoint(_ startPoint: CGPoint, toPoint endPoint: CGPoint) {
//        lastPoint = endPoint
//    }

     override func draw() {
        guard let ctx = UIGraphicsGetCurrentContext() else { return }
        
    
        let w = lastPoint.x - self.firstPoint.x
        let h = lastPoint.x - firstPoint.x
        
        let rect = CGRect(
            x: firstPoint.x - (w*1.25),
            y: firstPoint.y - (h/1.5),
            width: w,
            height: h
        )
        
        let pathRef = CGPath.fromSvgPath(svgPath:svgString)
        
        
        var s = CGAffineTransform(scaleX: rect.width / 50, y: rect.height / 50)
        var a = CGAffineTransform(translationX: rect.minX, y: rect.minY)
        guard let pathRefTrans  = pathRef!.copy(using: &s)?.copy(using: &a) else { return }
//        ctx.setLineWidth(lineWidth)
//        ctx.setAlpha(lineAlpha)
//        ctx.addPath(pathRefTrans)
//        
//        if isFill{
//            ctx.setFillColor(lineColor.cgColor)
//            ctx.fillPath();
//        }else{
//            ctx.setStrokeColor(lineColor.cgColor)
//            ctx.strokePath()
//        }
         
         layer.lineWidth = lineWidth
         layer.path = pathRefTrans
         layer.lineWidth = lineWidth
         layer.opacity = Float(lineAlpha)
        
         if isFill{
             layer.fillColor = lineColor.cgColor
           
         }else{
             layer.strokeColor = lineColor.cgColor
             layer.fillColor = UIColor.clear.cgColor
         }

    }
    
    
}

class SVGShape3: SVGShape {
//    var lineWidth: CGFloat
//    var lineColor: UIColor
//    var lineAlpha: CGFloat
//    var firstPoint: CGPoint
//    var lastPoint: CGPoint
//    var isFill: Bool
//    var svgString :String
//
//    init() {
//        lineWidth = 0
//        lineColor = .blue
//        lineAlpha = 0
//        firstPoint = CGPoint(x: 0, y: 0)
//        lastPoint = CGPoint(x: 0, y: 0)
//        isFill = false
//        svgString = "M73.2266 60L39.5 115L5.77342 60L39.5 5L73.2266 60Z"
//    }
//
//    internal func setInitialPoint(_ firstPoint: CGPoint) {
//        self.firstPoint = firstPoint
//        self.lastPoint = firstPoint
//    }
//
//    internal func moveFromPoint(_ startPoint: CGPoint, toPoint endPoint: CGPoint) {
//        lastPoint = endPoint
//    }

     override func draw() {
        guard let ctx = UIGraphicsGetCurrentContext() else { return }
        
    
        let w = lastPoint.x - self.firstPoint.x
        let h = lastPoint.x - firstPoint.x
        
        let rect = CGRect(
            x: firstPoint.x - (w*1.25),
            y: firstPoint.y - (h/1.75),
            width: w,
            height: h
        )
        
        let pathRef = CGPath.fromSvgPath(svgPath:svgString)
        
        
        var s = CGAffineTransform(scaleX: rect.width / 50, y: rect.height / 50)
        var a = CGAffineTransform(translationX: rect.minX, y: rect.minY)
        guard let pathRefTrans  = pathRef!.copy(using: &s)?.copy(using: &a) else { return }
//        ctx.setLineWidth(lineWidth)
//        ctx.setAlpha(lineAlpha)
//        ctx.addPath(pathRefTrans)
//        
//        if isFill{
//            ctx.setFillColor(lineColor.cgColor)
//            ctx.fillPath();
//        }else{
//            ctx.setStrokeColor(lineColor.cgColor)
//            ctx.strokePath()
//        }
         
         layer.lineWidth = lineWidth
         layer.path = pathRefTrans
         layer.lineWidth = lineWidth
         layer.opacity = Float(lineAlpha)
        
         if isFill{
             layer.fillColor = lineColor.cgColor
           
         }else{
             layer.strokeColor = lineColor.cgColor
             layer.fillColor = UIColor.clear.cgColor
         }

    }
    
    
}

class SVGShape4: SVGShape {
//    var lineWidth: CGFloat
//    var lineColor: UIColor
//    var lineAlpha: CGFloat
//    var firstPoint: CGPoint
//    var lastPoint: CGPoint
//    var isFill: Bool
//    var svgString :String
//
//    init() {
//        lineWidth = 0
//        lineColor = .blue
//        lineAlpha = 0
//        firstPoint = CGPoint(x: 0, y: 0)
//        lastPoint = CGPoint(x: 0, y: 0)
//        isFill = false
//        svgString = "M73.2266 60L39.5 115L5.77342 60L39.5 5L73.2266 60Z"
//    }
//
//    internal func setInitialPoint(_ firstPoint: CGPoint) {
//        self.firstPoint = firstPoint
//        self.lastPoint = firstPoint
//    }
//
//    internal func moveFromPoint(_ startPoint: CGPoint, toPoint endPoint: CGPoint) {
//        lastPoint = endPoint
//    }

     override func draw() {
        guard let ctx = UIGraphicsGetCurrentContext() else { return }
        
    
        let w = lastPoint.x - self.firstPoint.x
        let h = lastPoint.x - firstPoint.x
        
        let rect = CGRect(
            x: firstPoint.x - (w),
            y: firstPoint.y - (h/1.75),
            width: w,
            height: h
        )
        
        let pathRef = CGPath.fromSvgPath(svgPath:svgString)
        
        
        var s = CGAffineTransform(scaleX: rect.width / 50, y: rect.height / 50)
        var a = CGAffineTransform(translationX: rect.minX, y: rect.minY)
        guard let pathRefTrans  = pathRef!.copy(using: &s)?.copy(using: &a) else { return }
//        ctx.setLineWidth(lineWidth)
//        ctx.setAlpha(lineAlpha)
//        ctx.addPath(pathRefTrans)
//        
//        if isFill{
//            ctx.setFillColor(lineColor.cgColor)
//            ctx.fillPath();
//        }else{
//            ctx.setStrokeColor(lineColor.cgColor)
//            ctx.strokePath()
//        }
         
         layer.lineWidth = lineWidth
         layer.path = pathRefTrans
         layer.lineWidth = lineWidth
         layer.opacity = Float(lineAlpha)
        
         if isFill{
             layer.fillColor = lineColor.cgColor
           
         }else{
             layer.strokeColor = lineColor.cgColor
             layer.fillColor = UIColor.clear.cgColor
         }

    }
    
    
}
