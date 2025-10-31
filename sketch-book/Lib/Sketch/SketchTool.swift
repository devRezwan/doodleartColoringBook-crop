//
//  SketchTool.swift
//  Sketch
//
//  Created by daihase on 04/06/2018.
//  Copyright (c) 2018 daihase. All rights reserved.
//

import UIKit

protocol SketchTool {
    var lineWidth: CGFloat { get set }
    var lineColor: UIColor { get set }
    var lineAlpha: CGFloat { get set }
    
    func setInitialPoint(_ firstPoint: CGPoint)
    func moveFromPoint(_ startPoint: CGPoint, toPoint endPoint: CGPoint)
    func draw()
}

public enum PenType {
    case normal
    case blur
    case neon
}

class PenTool: UIBezierPath, SketchTool {
    var path: CGMutablePath
    var lineColor: UIColor
    var lineAlpha: CGFloat
    var drawingPenType: PenType
    var drawLayer = CALayer()
    var drawLayer2 = CALayer()
    var shapeLayer = CAShapeLayer()
    var layer = CALayer()
    
    override init() {
        path = CGMutablePath.init()
        lineColor = .black
        lineAlpha = 0
        drawingPenType = .normal
        super.init()
        lineCapStyle = CGLineCap.round
    }
    
    required init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    func addlayer2(){
        drawLayer.addSublayer(layer)
    }
    func addlayer(){
        shapeLayer = CAShapeLayer()
        shapeLayer.lineWidth = lineWidth
        shapeLayer.opacity = Float(lineAlpha)
        drawLayer2.frame = drawLayer.bounds
        drawLayer.addSublayer(drawLayer2)
        drawLayer2.addSublayer(shapeLayer)
        layer.frame = drawLayer.bounds
        drawLayer.addSublayer(layer)
    }
    func finishDrawing(){
        let startDate = Date()
        print("----ffff")
        self.screenshotOfLayer(layer: self.drawLayer2) { image in
            let endDate = Calendar.current.date(byAdding: .hour, value: 2, to: startDate)!
            
            let secondsDifference = endDate.timeIntervalSince(startDate)
            print("Difference in seconds: \(secondsDifference)")
            guard let image = image else{return}
            let imageLayer = self.createLayerFromImage(image: image)
            imageLayer.name = "PenTool"
            self.drawLayer2.isHidden = true
            self.drawLayer2.removeFromSuperlayer()
            self.drawLayer2 = CALayer()
            self.shapeLayer.isHidden = true
            self.shapeLayer.removeFromSuperlayer()
            self.shapeLayer = CAShapeLayer()
            
        }
    }
    
    func setInitialPoint(_ firstPoint: CGPoint) {
        print("addlayer-----")
        addlayer()
    }
    
    func moveFromPoint(_ startPoint: CGPoint, toPoint endPoint: CGPoint) {
        
    }
    
    func createBezierRenderingBox(_ previousPoint2: CGPoint, widhPreviousPoint previousPoint1: CGPoint, withCurrentPoint cpoint: CGPoint) -> CGRect {
        let mid1 = middlePoint(previousPoint1, previousPoint2: previousPoint2)
        let mid2 = middlePoint(cpoint, previousPoint2: previousPoint1)
        let subpath = CGMutablePath.init()
        
        subpath.move(to: CGPoint(x: mid1.x, y: mid1.y))
        subpath.addQuadCurve(to: CGPoint(x: mid2.x, y: mid2.y), control: CGPoint(x: previousPoint1.x, y: previousPoint1.y))
        path.addPath(subpath)
        
        var boundingBox: CGRect = subpath.boundingBox
        boundingBox.origin.x -= lineWidth * 2.0
        boundingBox.origin.y -= lineWidth * 2.0
        boundingBox.size.width += lineWidth * 4.0
        boundingBox.size.height += lineWidth * 4.0
        
        return boundingBox
    }
    
    private func middlePoint(_ previousPoint1: CGPoint, previousPoint2: CGPoint) -> CGPoint {
        return CGPoint(x: (previousPoint1.x + previousPoint2.x) * 0.5, y: (previousPoint1.y + previousPoint2.y) * 0.5)
    }
    
    func draw() {
        DispatchQueue.main.async {
            self.shapeLayer.path = self.path
            self.shapeLayer.lineCap = .round
            self.shapeLayer.strokeColor = self.lineColor.cgColor
            self.shapeLayer.fillColor = UIColor.clear.cgColor
            self.shapeLayer.lineWidth = self.lineWidth
            self.shapeLayer.opacity = Float(self.lineAlpha)
        }
        
    }
}

extension PenTool{
    
    func screenshotOfLayer(layer: CALayer, completion: @escaping (UIImage?) -> Void) {
        DispatchQueue.global(qos: .userInitiated).async {
            // Create a bitmap context with the size of the layer
            UIGraphicsBeginImageContextWithOptions(layer.bounds.size, false, UIScreen.main.scale)
            
            // Get the current context
            guard let context = UIGraphicsGetCurrentContext() else {
                UIGraphicsEndImageContext()
                DispatchQueue.main.async {
                    completion(nil)
                }
                return
            }
            
            // Render the layer into the bitmap context
            layer.render(in: context)
            
            // Get the image from the context
            guard let screenshotImage = UIGraphicsGetImageFromCurrentImageContext() else {
                UIGraphicsEndImageContext()
                DispatchQueue.main.async {
                    completion(nil)
                }
                return
            }
            
            // End the context
            UIGraphicsEndImageContext()
            
            // Call the completion handler with the screenshot image
            DispatchQueue.main.async {
                completion(screenshotImage)
            }
        }
    }
    
    
    
    func createLayerFromImage(image: UIImage) -> CALayer {
        layer.contents = image.cgImage
        layer.frame = CGRect(x: 0, y: 0, width: image.size.width, height: image.size.height)
        return layer
    }
}


class EraserTool: PenTool {
    
    override func draw() {
         DispatchQueue.main.async {
            self.shapeLayer.path = self.path
            self.shapeLayer.lineCap = .round
            self.shapeLayer.strokeColor = UIColor.white.cgColor
            self.shapeLayer.fillColor = UIColor.clear.cgColor
            self.shapeLayer.lineWidth = self.lineWidth
        }
        
    }
}

class LineTool: SketchTool {
    var lineWidth: CGFloat
    var lineColor: UIColor
    var lineAlpha: CGFloat
    var firstPoint: CGPoint
    var lastPoint: CGPoint
    var drawLayer = CALayer()
    var layer = CAShapeLayer()
    
    init() {
        lineWidth = 1.0
        lineAlpha = 1.0
        lineColor = .blue
        firstPoint = CGPoint(x: 0, y: 0)
        lastPoint = CGPoint(x: 0, y: 0)
    }
    
    func addlayer(){
        layer = CAShapeLayer()
        layer.lineWidth = lineWidth
        layer.name = "PenTool"
        drawLayer.addSublayer(layer)
    }
    
    internal func setInitialPoint(_ firstPoint: CGPoint) {
        self.firstPoint = firstPoint
        self.lastPoint = firstPoint
        addlayer()
    }
    
    internal func moveFromPoint(_ startPoint: CGPoint, toPoint endPoint: CGPoint) {
        self.lastPoint = endPoint
    }
    
    internal func draw() {
        //    guard let ctx = UIGraphicsGetCurrentContext() else { return }
        
        //        ctx.setStrokeColor(lineColor.cgColor)
        //        ctx.setLineCap(.square)
        //        ctx.setLineWidth(lineWidth)
        //        ctx.setAlpha(lineAlpha)
        //        ctx.move(to: CGPoint(x: firstPoint.x, y: firstPoint.y))
        //        ctx.addLine(to: CGPoint(x: lastPoint.x, y: lastPoint.y))
        //        ctx.strokePath()
        
        
        let path = CGMutablePath.init()
        path.move(to: CGPoint(x: firstPoint.x, y: firstPoint.y))
        path.addLine(to: CGPoint(x: lastPoint.x, y: lastPoint.y))
        
        
        layer.path = path
        layer.lineCap = .round
        layer.strokeColor = lineColor.cgColor
        layer.fillColor = UIColor.clear.cgColor
        layer.lineWidth = lineWidth
        layer.opacity = Float(lineAlpha)
        
        
    }
    
    func angleWithFirstPoint(first: CGPoint, second: CGPoint) -> Float {
        let dx: CGFloat = second.x - first.x
        let dy: CGFloat = second.y - first.y
        let angle = atan2f(Float(dy), Float(dx))
        
        return angle
    }
    
    func pointWithAngle(angle: CGFloat, distance: CGFloat) -> CGPoint {
        let x = Float(distance) * cosf(Float(angle))
        let y = Float(distance) * sinf(Float(angle))
        
        return CGPoint(x: CGFloat(x), y: CGFloat(y))
    }
}

class ArrowTool: SketchTool {
    var lineWidth: CGFloat
    var lineColor: UIColor
    var lineAlpha: CGFloat
    var firstPoint: CGPoint
    var lastPoint: CGPoint
    var drawLayer = CALayer()
    var layer = CAShapeLayer()
    
    init() {
        lineWidth = 1.0
        lineAlpha = 1.0
        lineColor = .black
        firstPoint = CGPoint(x: 0, y: 0)
        lastPoint = CGPoint(x: 0, y: 0)
    }
    func addlayer(){
        layer = CAShapeLayer()
        layer.lineWidth = lineWidth
        layer.name = "PenTool"
        drawLayer.addSublayer(layer)
    }
    
    func setInitialPoint(_ firstPoint: CGPoint) {
        self.firstPoint = firstPoint
        self.lastPoint = firstPoint
        addlayer()
    }
    
    func moveFromPoint(_ startPoint: CGPoint, toPoint endPoint: CGPoint) {
        lastPoint = endPoint
    }
    
    func draw() {
        //  guard let ctx = UIGraphicsGetCurrentContext() else { return }
        
        let capHeight = lineWidth * 4.0
        let angle = angleWithFirstPoint(first: firstPoint, second: lastPoint)
        var point1 = pointWithAngle(angle: CGFloat(angle + Float(6.0 * .pi / 8.0)), distance: capHeight)
        var point2 = pointWithAngle(angle: CGFloat(angle - Float(6.0 * .pi / 8.0)), distance: capHeight)
        let endPointOffset = pointWithAngle(angle: CGFloat(angle), distance: lineWidth)
        
        //        ctx.setStrokeColor(lineColor.cgColor)
        //        ctx.setLineCap(.square)
        //        ctx.setLineWidth(lineWidth)
        //        ctx.setAlpha(lineAlpha)
        //        ctx.move(to: CGPoint(x: firstPoint.x, y: firstPoint.y))
        //        ctx.addLine(to: CGPoint(x: lastPoint.x, y: lastPoint.y))
        //
        //        point1 = CGPoint(x: lastPoint.x + point1.x, y: lastPoint.y + point1.y)
        //        point2 = CGPoint(x: lastPoint.x + point2.x, y: lastPoint.y + point2.y)
        //
        //        ctx.move(to: CGPoint(x: point1.x, y: point1.y))
        //        ctx.addLine(to: CGPoint(x: lastPoint.x + endPointOffset.x, y: lastPoint.y + endPointOffset.y))
        //        ctx.addLine(to: CGPoint(x: point2.x, y: point2.y))
        //        ctx.strokePath()
        
        
        
        let path = CGMutablePath.init()
        path.move(to: CGPoint(x: firstPoint.x, y: firstPoint.y))
        path.addLine(to: CGPoint(x: lastPoint.x, y: lastPoint.y))
        
        point1 = CGPoint(x: lastPoint.x + point1.x, y: lastPoint.y + point1.y)
        point2 = CGPoint(x: lastPoint.x + point2.x, y: lastPoint.y + point2.y)
        
        path.move(to: CGPoint(x: point1.x, y: point1.y))
        path.addLine(to: CGPoint(x: lastPoint.x + endPointOffset.x, y: lastPoint.y + endPointOffset.y))
        path.addLine(to: CGPoint(x: point2.x, y: point2.y))
        
        
        layer.path = path
        layer.lineCap = .square
        layer.strokeColor = lineColor.cgColor
        layer.fillColor = UIColor.clear.cgColor
        layer.lineWidth = lineWidth
        layer.opacity = Float(lineAlpha)
        
        
        
        
        
    }
    
    func angleWithFirstPoint(first: CGPoint, second: CGPoint) -> Float {
        let dx: CGFloat = second.x - first.x
        let dy: CGFloat = second.y - first.y
        let angle = atan2f(Float(dy), Float(dx))
        
        return angle
    }
    
    func pointWithAngle(angle: CGFloat, distance: CGFloat) -> CGPoint {
        let x = Float(distance) * cosf(Float(angle))
        let y = Float(distance) * sinf(Float(angle))
        
        return CGPoint(x: CGFloat(x), y: CGFloat(y))
    }
}

class RectTool: SketchTool {
    var lineWidth: CGFloat
    var lineAlpha: CGFloat
    var lineColor: UIColor
    var firstPoint: CGPoint
    var lastPoint: CGPoint
    var isFill: Bool
    var drawLayer = CALayer()
    var layer = CAShapeLayer()
    
    init() {
        lineWidth = 1.0
        lineAlpha = 1.0
        lineColor = .blue
        firstPoint = CGPoint(x: 0, y: 0)
        lastPoint = CGPoint(x: 0, y: 0)
        isFill = false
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
        self.lastPoint = endPoint
    }
    
    internal func draw() {
        //   guard let ctx = UIGraphicsGetCurrentContext() else { return }
        
        let rectToFill = CGRect(x: firstPoint.x, y: firstPoint.y, width: lastPoint.x - self.firstPoint.x, height: lastPoint.y - firstPoint.y)
        
        //        ctx.setAlpha(lineAlpha)
        //        if self.isFill {
        //            ctx.setFillColor(lineColor.cgColor)
        //            ctx.fill(rectToFill)
        //        } else {
        //            ctx.setStrokeColor(lineColor.cgColor)
        //            ctx.setLineWidth(lineWidth)
        //            ctx.stroke(rectToFill)
        //        }
        
        let path = CGMutablePath.init()
        path.addRect(rectToFill)
        
        
        layer.lineWidth = lineWidth
        layer.path = path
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

class SquareTool: SketchTool {
    var lineWidth: CGFloat
    var lineAlpha: CGFloat
    var lineColor: UIColor
    var firstPoint: CGPoint
    var lastPoint: CGPoint
    var isFill: Bool
    var drawLayer = CALayer()
    var layer = CAShapeLayer()
    
    init() {
        lineWidth = 1.0
        lineAlpha = 1.0
        lineColor = .blue
        firstPoint = CGPoint(x: 0, y: 0)
        lastPoint = CGPoint(x: 0, y: 0)
        isFill = false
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
        self.lastPoint = endPoint
    }
    
    internal func draw() {
        //   guard let ctx = UIGraphicsGetCurrentContext() else { return }
        
        // Old
        //        let rectToFill = CGRect(
        //            x: firstPoint.x,
        //            y: firstPoint.y,
        //            width: lastPoint.y - self.firstPoint.y,
        //            height: lastPoint.y - firstPoint.y)
        
        // new
        let w = lastPoint.x - self.firstPoint.x
        let h = lastPoint.x - firstPoint.x
        
        let rectToFill = CGRect(
            x: firstPoint.x - (w/2),
            y: firstPoint.y - (h/2),
            width: w,
            height: h
        )
        
        
        //        print(rectToFill)
        //
        //        ctx.setAlpha(lineAlpha)
        //        if self.isFill {
        //            ctx.setFillColor(lineColor.cgColor)
        //            ctx.fill(rectToFill)
        //        } else {
        //            ctx.setStrokeColor(lineColor.cgColor)
        //            ctx.setLineWidth(lineWidth)
        //            ctx.stroke(rectToFill)
        //        }
        
        let path = CGMutablePath.init()
        path.addRect(rectToFill)
        
        
        layer.lineWidth = lineWidth
        layer.path = path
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

class EllipseTool: SketchTool {
    var eraserWidth: CGFloat
    var lineWidth: CGFloat
    var lineAlpha: CGFloat
    var lineColor: UIColor
    var firstPoint: CGPoint
    var lastPoint: CGPoint
    var isFill: Bool
    var drawLayer = CALayer()
    var layer = CAShapeLayer()
    
    init() {
        eraserWidth = 0
        lineWidth = 1.0
        lineAlpha = 1.0
        lineColor = .blue
        firstPoint = CGPoint(x: 0, y: 0)
        lastPoint = CGPoint(x: 0, y: 0)
        isFill = false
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
        //   guard let ctx = UIGraphicsGetCurrentContext() else { return }
        
        //        ctx.setAlpha(lineAlpha)
        //        ctx.setLineWidth(lineWidth)
        let rectToFill = CGRect(x: firstPoint.x, y: firstPoint.y, width: lastPoint.x - self.firstPoint.x, height: lastPoint.y - firstPoint.y)
        
        
        
        
        //        if self.isFill {
        //            ctx.setFillColor(lineColor.cgColor)
        //            ctx.fillEllipse(in: rectToFill)
        //        } else {
        //            ctx.setStrokeColor(lineColor.cgColor)
        //            ctx.strokeEllipse(in: rectToFill)
        //        }
        
        let path = CGMutablePath.init()
        path.addEllipse(in: rectToFill)
        layer.lineWidth = lineWidth
        layer.path = path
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

class CercleTool: SketchTool {
    var eraserWidth: CGFloat
    var lineWidth: CGFloat
    var lineAlpha: CGFloat
    var lineColor: UIColor
    var firstPoint: CGPoint
    var lastPoint: CGPoint
    var isFill: Bool
    var drawLayer = CALayer()
    var layer = CAShapeLayer()
    
    init() {
        eraserWidth = 0
        lineWidth = 1.0
        lineAlpha = 1.0
        lineColor = .blue
        firstPoint = CGPoint(x: 0, y: 0)
        lastPoint = CGPoint(x: 0, y: 0)
        isFill = false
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
        // guard let ctx = UIGraphicsGetCurrentContext() else { return }
        
        //        ctx.setAlpha(lineAlpha)
        //        ctx.setLineWidth(lineWidth)
        
        let w = lastPoint.x - self.firstPoint.x
        let h = lastPoint.x - firstPoint.x
        
        let rectToFill = CGRect(
            x: firstPoint.x - (w/2),
            y: firstPoint.y - (h/2),
            width: w,
            height: h
        )
        //        if self.isFill {
        //            ctx.setFillColor(lineColor.cgColor)
        //            ctx.fillEllipse(in: rectToFill)
        //        } else {
        //            ctx.setStrokeColor(lineColor.cgColor)
        //            ctx.strokeEllipse(in: rectToFill)
        //        }
        
        let path = CGMutablePath.init()
        path.addEllipse(in: rectToFill)
        layer.lineWidth = lineWidth
        layer.path = path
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

class StarTool: SketchTool {
    var lineWidth: CGFloat
    var lineColor: UIColor
    var lineAlpha: CGFloat
    var firstPoint: CGPoint
    var lastPoint: CGPoint
    var isFill: Bool
    var drawLayer = CALayer()
    var layer = CAShapeLayer()
    
    init() {
        lineWidth = 0
        lineColor = .blue
        lineAlpha = 0
        firstPoint = CGPoint(x: 0, y: 0)
        lastPoint = CGPoint(x: 0, y: 0)
        isFill = false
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
        //    guard let ctx = UIGraphicsGetCurrentContext() else { return }
        
        let rect = CGRect(x: min(firstPoint.x, lastPoint.x),
                          y: min(firstPoint.y, lastPoint.y),
                          width: abs(firstPoint.x - lastPoint.x),
                          height: abs(firstPoint.y - lastPoint.y))
        
        let pathRef = CGMutablePath()
        pathRef.move(to: CGPoint(x: 98.582, y: 495))
        pathRef.addLine(to: CGPoint(x: 127.5, y: 317.716))
        pathRef.addLine(to: CGPoint(x: 5, y: 192.163))
        pathRef.addLine(to: CGPoint(x: 174.291, y: 166.298))
        pathRef.addLine(to: CGPoint(x: 250, y: 5))
        pathRef.addLine(to: CGPoint(x: 325.709, y: 166.298))
        pathRef.addLine(to: CGPoint(x: 495, y: 192.163))
        pathRef.addLine(to: CGPoint(x: 372.5, y: 317.716))
        pathRef.addLine(to: CGPoint(x: 401.418, y: 495))
        pathRef.addLine(to: CGPoint(x: 250, y: 411.298))
        pathRef.closeSubpath()
        
        var s = CGAffineTransform(scaleX: rect.width / 500.0, y: rect.height / 500.0)
        var a = CGAffineTransform(translationX: rect.minX, y: rect.minY)
        guard let pathRefTrans  = pathRef.copy(using: &s)?.copy(using: &a) else { return }
        
        //        ctx.setLineWidth(lineWidth)
        //        ctx.setAlpha(lineAlpha)
        //       // ctx.setStrokeColor(lineColor.cgColor)
        //        ctx.addPath(pathRefTrans)
        //       // ctx.strokePath()
        //
        //        if self.isFill {
        //            ctx.setFillColor(lineColor.cgColor)
        //            ctx.fillPath()
        //        } else {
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

class StampTool: SketchTool {
    var lineWidth: CGFloat
    var lineColor: UIColor
    var lineAlpha: CGFloat
    var touchPoint: CGPoint
    var stampImage: UIImage?
    var stampImageView: UIImageView?
    var sketchView:SketchView?
    
    
    init() {
        lineWidth = 0
        lineColor = .blue
        lineAlpha = 0
        touchPoint = CGPoint(x: 0, y: 0)
    }
    
    func setInitialPoint(_ firstPoint: CGPoint) {
        touchPoint = firstPoint
    }
    
    func moveFromPoint(_ startPoint: CGPoint, toPoint endPoint: CGPoint) {}
    
    func setStampImage(image: UIImage?, sketchView:SketchView?) {
        if let image = image {
            stampImage = image
            self.sketchView = sketchView
        }
    }
    
    func getStamImage() -> UIImage? {
        return stampImage
    }
    
    func draw() {
        
        //print("Sticker ----> \(#function)")
        guard let ctx = UIGraphicsGetCurrentContext() else { return }
        ctx.setShadow(offset: CGSize(width :0, height: 0), blur: 0, color: nil)
        
        let imageSize = CGSize(width: 50, height: 50)
        //        if let image = self.getStamImage() {
        //            let imageX = touchPoint.x  - (image.size.width / 2.0)
        //            let imageY = touchPoint.y - (image.size.height / 2.0)
        //            let imageWidth = image.size.width
        //            let imageHeight = image.size.height
        //
        //            image.draw(in: CGRect(x: imageX, y: imageY, width: imageWidth, height: imageHeight))
        //        }
        
        if let image = self.getStamImage() {
            let imageX = touchPoint.x  - (imageSize.width / 2.0)
            let imageY = touchPoint.y - (imageSize.height / 2.0)
            let imageWidth = imageSize.width
            let imageHeight = imageSize.height
            
            // image.draw(in: CGRect(x: imageX, y: imageY, width: imageWidth, height: imageHeight))
            if let view = stampImageView{
                //print("----> 1")
                view.frame = CGRect(x: imageX, y: imageY, width: imageWidth, height: imageHeight)
                view.image = image
                view.isHidden = false
            }else{
                // print("----> 2")
                self.stampImageView = UIImageView(image: image)
                self.stampImageView?.tag = 555
                self.stampImageView!.frame = CGRect(x: imageX, y: imageY, width: imageWidth, height: imageHeight)
                self.sketchView?.addSubview(self.stampImageView!)
            }
            
            
        }
        
        
        
    }
}

class FillTool: SketchTool {
    var lineWidth: CGFloat
    var lineColor: UIColor
    var lineAlpha: CGFloat
    var touchPoint: CGPoint
    
    init() {
        lineWidth = 0
        lineColor = .blue
        lineAlpha = 0
        touchPoint = CGPoint(x: 0, y: 0)
    }
    
    func setInitialPoint(_ firstPoint: CGPoint) {
        touchPoint = firstPoint
    }
    
    func moveFromPoint(_ startPoint: CGPoint, toPoint endPoint: CGPoint) {}
    
    func draw() {
        guard let context: CGContext = UIGraphicsGetCurrentContext() else { print("[ERROR] UIGraphicsGetCurrentContext"); return }
        
        guard let cgimg = context.makeImage() else { return  }
        let ptinImg = CGPoint(x: touchPoint.x * UIScreen.main.scale, y: touchPoint.y * UIScreen.main.scale)
        let img = UIImage(cgImage: cgimg)
        if let imgFilled = img.fill(pt: ptinImg, color: lineColor, colorCompare: nil) {
            imgFilled.draw(in: CGRect(x: 0,
                                      y: 0,
                                      width: CGFloat(context.width) / UIScreen.main.scale,
                                      height: CGFloat(context.height) / UIScreen.main.scale))
        }
    }
}
