//
//  SketchToolType.swift
//  Sketch
//
//  Created by daihase on 04/06/2018.
//  Copyright (c) 2018 daihase. All rights reserved.
//

import UIKit
import AVKit



public enum ImageRenderingMode {
    case scale
    case original
}

@objc public protocol SketchViewDelegate: NSObjectProtocol  {
    @objc optional func drawView(_ view: SketchView, willBeginDrawUsingTool tool: AnyObject)
    @objc optional func drawView(_ view: SketchView, didEndDrawUsingTool tool: AnyObject)
    @objc optional func drawView(_ interaction:Bool)
    @objc optional func drawViewBottom()
}

public class SketchView: UIView {
    public var lineColor = UIColor.black
    public var lineWidth = CGFloat(10)
    public var lineAlpha = CGFloat(1)
    public var stampImage: UIImage?
    public var drawTool: SketchToolType = .pen
    public var drawingPenType: PenType = .normal
    public var sketchViewDelegate: SketchViewDelegate?
    private var currentTool: SketchTool?
    private let pathArray: NSMutableArray = NSMutableArray()
    private let bufferArray: NSMutableArray = NSMutableArray()
    private var currentPoint: CGPoint?
    private var previousPoint1: CGPoint?
    private var previousPoint2: CGPoint?
    private var image: UIImage?
    private var backgroundImage: UIImage?
    private var drawMode: ImageRenderingMode = .original
    private var hideMenuLimit:CGFloat = 30
    public var userInteraction = true
    
    var begainCount:Int = 0
    var endCount:Int = 0
    
    // new Variavle start
    public var newBrushLayer = CALayer()
    var newBrushShape:BrushShape = brushList[0]
    var selectItem:SelectBrush = (brush:0, texture:0)
    
    // new variable end
    
    public override init(frame: CGRect) {
        super.init(frame: frame)
        prepareForInitial()
    }
    
    public required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)!
        prepareForInitial()
    }
    
    private func prepareForInitial() {
        backgroundColor = UIColor.clear
      self.layer.addSublayer(newBrushLayer)
        
        
        
    }
    
    public override var frame: CGRect{
        didSet{
            newBrushLayer.frame = self.bounds
        }
    }
    
    func setBrash(brush:BrushShape){
        newBrushShape = brush
    }
    

    public  override func draw(_ rect: CGRect) {
        super.draw(rect)
        switch drawMode {
        case .original:
            image?.draw(at: CGPoint.zero)
            break
        case .scale:
            image?.draw(in: self.bounds)
            break
        }
        
        currentTool?.draw()
    }
    
    private func updateCacheImage(_ isUpdate: Bool) {
        UIGraphicsBeginImageContextWithOptions(bounds.size, false, 0.0)
        
        if isUpdate {
            image = nil
            switch drawMode {
            case .original:
                if let backgroundImage = backgroundImage  {
                    (backgroundImage.copy() as! UIImage).draw(at: CGPoint.zero)
                }
                break
            case .scale:
                (backgroundImage?.copy() as! UIImage).draw(in: self.bounds)
                break
            }
            
            for obj in pathArray {
                if let tool = obj as? SketchTool {
                    tool.draw()
                }
            }
             
            
        } else {
            switch drawMode {
            case .original:
                image?.draw(at: .zero)
            case .scale:
                image?.draw(in: self.bounds)
            }
            currentTool?.draw()
        }
        
        image = UIGraphicsGetImageFromCurrentImageContext()
        UIGraphicsEndImageContext()
    }
    
    private func toolWithCurrentSettings() -> SketchTool? {
        switch drawTool {
        case .pen:
            let pain = PenTool()
            pain.drawLayer = newBrushLayer
            return pain
        case .eraser:
            let erase = EraserTool()
            erase.drawLayer = newBrushLayer
            return erase
        case .stamp:
            return StampTool()
        case .line:
            let line = LineTool()
            line.drawLayer = newBrushLayer
            return line
        case .arrow:
            let line = ArrowTool()
            line.drawLayer = newBrushLayer
            return line
        case .rectangleStroke:
            let rectTool = RectTool()
            rectTool.drawLayer = newBrushLayer
            rectTool.isFill = false
            return rectTool
        case .rectangleFill:
            let rectTool = RectTool()
            rectTool.drawLayer = newBrushLayer
            rectTool.isFill = true
            return rectTool
        case .squareStroke:
            let rectTool = SquareTool()
            rectTool.drawLayer = newBrushLayer
            rectTool.isFill = false
            return rectTool
        case .squareleFill:
            let rectTool = SquareTool()
            rectTool.drawLayer = newBrushLayer
            rectTool.isFill = true
            return rectTool
        case .ellipseStroke:
            let ellipseTool = EllipseTool()
            ellipseTool.drawLayer = newBrushLayer
            ellipseTool.isFill = false
            return ellipseTool
        case .ellipseFill:
            let ellipseTool = EllipseTool()
            ellipseTool.drawLayer = newBrushLayer
            ellipseTool.isFill = true
            return ellipseTool
        case .cercle:
            let ellipseTool = CercleTool()
            ellipseTool.drawLayer = newBrushLayer
            ellipseTool.isFill = false
            return ellipseTool
        case .cercleFill:
            let ellipseTool = CercleTool()
            ellipseTool.drawLayer = newBrushLayer
            ellipseTool.isFill = true
            return ellipseTool
       case .star:
            let star = StarTool()
            star.drawLayer = newBrushLayer
            return star
        case .starFill:
            let star = StarTool()
            star.drawLayer = newBrushLayer
            star.isFill = true
             return star
        case .fill:
            return FillTool()
        case .svg7:
           let svg =  SVGShape()
            svg.drawLayer = newBrushLayer
            svg.svgString = ShapeDate.shape7
            return svg
        case .svg7Fill:
            let svg =  SVGShape()
            svg.drawLayer = newBrushLayer
            svg.svgString = ShapeDate.shape7
            svg.isFill = true
             return svg
        case .svg8:
            let svg =  SVGShape()
             svg.svgString = ShapeDate.shape8
            svg.drawLayer = newBrushLayer
             return svg
        case .svg8Fill:
            let svg =  SVGShape()
            svg.svgString = ShapeDate.shape8
            svg.drawLayer = newBrushLayer
            svg.isFill = true
             return svg
        case .svg9:
            let svg =  SVGShape()
             svg.svgString = ShapeDate.shape9
            svg.drawLayer = newBrushLayer
             return svg
        case .svg9Fill:
            let svg =  SVGShape()
            svg.svgString = ShapeDate.shape9
            svg.drawLayer = newBrushLayer
            svg.isFill = true
             return svg
        case .svg10:
            let svg =  SVGShape()
             svg.svgString = ShapeDate.shape10
            svg.drawLayer = newBrushLayer
             return svg
        case .svg10Fill:
            let svg =  SVGShape()
            svg.svgString = ShapeDate.shape10
            svg.drawLayer = newBrushLayer
            svg.isFill = true
             return svg
        case .svg11:
            let svg =  SVGShape()
             svg.svgString = ShapeDate.shape11
            svg.drawLayer = newBrushLayer
             return svg
        case .svg11Fill:
            let svg =  SVGShape()
            svg.svgString = ShapeDate.shape11
            svg.drawLayer = newBrushLayer
            svg.isFill = true
             return svg
        case .svg12:
            let svg =  SVGShape()
             svg.svgString = ShapeDate.shape12
            svg.drawLayer = newBrushLayer
             return svg
        case .svg12Fill:
            let svg =  SVGShape()
            svg.svgString = ShapeDate.shape12
            svg.drawLayer = newBrushLayer
            svg.isFill = true
             return svg
        case .svg13:
            let svg =  SVGShape()
             svg.svgString = ShapeDate.shape13
            svg.drawLayer = newBrushLayer
             return svg
        case .svg13Fill:
            let svg =  SVGShape()
            svg.svgString = ShapeDate.shape13
            svg.drawLayer = newBrushLayer
            svg.isFill = true
             return svg
        case .svg14:
            let svg =  SVGShape()
             svg.svgString = ShapeDate.shape14
            svg.drawLayer = newBrushLayer
             return svg
        case .svg14Fill:
            let svg =  SVGShape()
            svg.svgString = ShapeDate.shape14
            svg.drawLayer = newBrushLayer
            svg.isFill = true
             return svg
        case .svg15:
            let svg =  SVGShape()
             svg.svgString = ShapeDate.shape15
            svg.drawLayer = newBrushLayer
             return svg
        case .svg15Fill:
            let svg =  SVGShape()
            svg.svgString = ShapeDate.shape15
            svg.drawLayer = newBrushLayer
            svg.isFill = true
             return svg
        case .svg16:
            let svg =  SVGShape()
             svg.svgString = ShapeDate.shape16
            svg.drawLayer = newBrushLayer
             return svg
        case .svg16Fill:
            let svg =  SVGShape()
            svg.svgString = ShapeDate.shape16
            svg.drawLayer = newBrushLayer
            svg.isFill = true
            return svg
        case .svg17:
            let svg =  SVGShape()
             svg.svgString = ShapeDate.shape17
            svg.drawLayer = newBrushLayer
             return svg
        case .svg17Fill:
            let svg =  SVGShape()
            svg.svgString = ShapeDate.shape17
            svg.drawLayer = newBrushLayer
            svg.isFill = true
            return svg
        case .svg18:
            let svg =  SVGShape()
             svg.svgString = ShapeDate.shape18
            svg.drawLayer = newBrushLayer
             return svg
        case .svg18Fill:
            let svg =  SVGShape()
            svg.svgString = ShapeDate.shape18
            svg.drawLayer = newBrushLayer
            svg.isFill = true
            return svg
        case .svg19:
            let svg =  SVGShape()
             svg.svgString = ShapeDate.shape19
            svg.drawLayer = newBrushLayer
             return svg
        case .svg19Fill:
            let svg =  SVGShape()
            svg.svgString = ShapeDate.shape19
            svg.drawLayer = newBrushLayer
            svg.isFill = true
            return svg
        case .svg20:
            let svg =  SVGShape()
             svg.svgString = ShapeDate.shape20
            svg.drawLayer = newBrushLayer
             return svg
        case .svg20Fill:
            let svg =  SVGShape()
            svg.svgString = ShapeDate.shape20
            svg.drawLayer = newBrushLayer
            svg.isFill = true
            return svg
        case .svg21:
            let svg =  SVGShape()
             svg.svgString = ShapeDate.shape21
            svg.drawLayer = newBrushLayer
             return svg
        case .svg21Fill:
            let svg =  SVGShape()
            svg.svgString = ShapeDate.shape21
            svg.drawLayer = newBrushLayer
            svg.isFill = true
            return svg
        case .svg22:
            let svg =  SVGShape()
             svg.svgString = ShapeDate.shape22
            svg.drawLayer = newBrushLayer
             return svg
        case .svg22Fill:
            let svg =  SVGShape()
            svg.svgString = ShapeDate.shape22
            svg.drawLayer = newBrushLayer
            svg.isFill = true
            return svg
        case .svg23:
            let svg =  SVGShape()
             svg.svgString = ShapeDate.shape23
            svg.drawLayer = newBrushLayer
             return svg
        case .svg23Fill:
            let svg =  SVGShape()
            svg.svgString = ShapeDate.shape23
            svg.drawLayer = newBrushLayer
            svg.isFill = true
            return svg
        case .svg24:
            let svg =  SVGShape()
             svg.svgString = ShapeDate.shape24
            svg.drawLayer = newBrushLayer
             return svg
        case .svg24Fill:
            let svg =  SVGShape()
            svg.svgString = ShapeDate.shape24
            svg.drawLayer = newBrushLayer
            svg.isFill = true
            return svg
        case .svg25:
            let svg =  SVGShape()
             svg.svgString = ShapeDate.shape25
            svg.drawLayer = newBrushLayer
             return svg
        case .svg25Fill:
            let svg =  SVGShape()
            svg.svgString = ShapeDate.shape25
            svg.drawLayer = newBrushLayer
            svg.isFill = true
            return svg
        case .svg26:
            let svg =  SVGShape()
             svg.svgString = ShapeDate.shape26
            svg.drawLayer = newBrushLayer
             return svg
        case .svg26Fill:
            let svg =  SVGShape()
            svg.svgString = ShapeDate.shape26
            svg.drawLayer = newBrushLayer
            svg.isFill = true
            return svg
        case .svg27:
            let svg =  SVGShape()
             svg.svgString = ShapeDate.shape27
            svg.drawLayer = newBrushLayer
             return svg
        case .svg27Fill:
            let svg =  SVGShape()
            svg.svgString = ShapeDate.shape27
            svg.drawLayer = newBrushLayer
            svg.isFill = true
            return svg
        case .svg28:
            let svg =  SVGShape2()
             svg.svgString = ShapeDate.shape28
            svg.drawLayer = newBrushLayer
             return svg
        case .svg28Fill:
            let svg =  SVGShape2()
            svg.svgString = ShapeDate.shape28
            svg.drawLayer = newBrushLayer
            svg.isFill = true
            return svg
        case .svg29:
            let svg =  SVGShape()
             svg.svgString = ShapeDate.shape29
            svg.drawLayer = newBrushLayer
             return svg
        case .svg29Fill:
            let svg =  SVGShape()
            svg.svgString = ShapeDate.shape29
            svg.drawLayer = newBrushLayer
            svg.isFill = true
            return svg
        case .svg30:
            let svg =  SVGShape()
             svg.svgString = ShapeDate.shape30
            svg.drawLayer = newBrushLayer
             return svg
        case .svg30Fill:
            let svg =  SVGShape()
            svg.svgString = ShapeDate.shape30
            svg.drawLayer = newBrushLayer
            svg.isFill = true
            return svg
        case .svg31:
            let svg =  SVGShape()
             svg.svgString = ShapeDate.shape31
            svg.drawLayer = newBrushLayer
             return svg
        case .svg31Fill:
            let svg =  SVGShape()
            svg.svgString = ShapeDate.shape31
            svg.drawLayer = newBrushLayer
            svg.isFill = true
            return svg
        case .svg32:
            let svg =  SVGShape()
             svg.svgString = ShapeDate.shape32
            svg.drawLayer = newBrushLayer
             return svg
        case .svg32Fill:
            let svg =  SVGShape()
            svg.svgString = ShapeDate.shape32
            svg.drawLayer = newBrushLayer
            svg.isFill = true
            return svg
        case .svg33:
            let svg =  SVGShape()
             svg.svgString = ShapeDate.shape33
            svg.drawLayer = newBrushLayer
             return svg
        case .svg33Fill:
            let svg =  SVGShape()
            svg.svgString = ShapeDate.shape33
            svg.drawLayer = newBrushLayer
            svg.isFill = true
            return svg
        case .svg34:
            let svg =  SVGShape()
             svg.svgString = ShapeDate.shape34
            svg.drawLayer = newBrushLayer
             return svg
        case .svg34Fill:
            let svg =  SVGShape()
            svg.svgString = ShapeDate.shape34
            svg.drawLayer = newBrushLayer
            svg.isFill = true
            return svg
        case .svg35:
            let svg =  SVGShape()
             svg.svgString = ShapeDate.shape35
            svg.drawLayer = newBrushLayer
             return svg
        case .svg35Fill:
            let svg =  SVGShape()
            svg.svgString = ShapeDate.shape35
            svg.drawLayer = newBrushLayer
            svg.isFill = true
            return svg
        case .svg36:
            let svg =  SVGShape()
             svg.svgString = ShapeDate.shape36
            svg.drawLayer = newBrushLayer
             return svg
        case .svg36Fill:
            let svg =  SVGShape()
            svg.svgString = ShapeDate.shape36
            svg.drawLayer = newBrushLayer
            svg.isFill = true
            return svg
        case .svg37:
            let svg =  SVGShape()
             svg.svgString = ShapeDate.shape37
            svg.drawLayer = newBrushLayer
             return svg
        case .svg37Fill:
            let svg =  SVGShape()
            svg.svgString = ShapeDate.shape37
            svg.drawLayer = newBrushLayer
            svg.isFill = true
            return svg
        case .svg38:
            let svg =  SVGShape2()
             svg.svgString = ShapeDate.shape38
            svg.drawLayer = newBrushLayer
             return svg
        case .svg38Fill:
            let svg =  SVGShape2()
            svg.svgString = ShapeDate.shape38
            svg.drawLayer = newBrushLayer
            svg.isFill = true
            return svg
        case .svg39:
            let svg =  SVGShape()
             svg.svgString = ShapeDate.shape39
            svg.drawLayer = newBrushLayer
             return svg
        case .svg39Fill:
            let svg =  SVGShape()
            svg.svgString = ShapeDate.shape39
            svg.drawLayer = newBrushLayer
            svg.isFill = true
            return svg
        case .svg40:
            let svg =  SVGShape()
             svg.svgString = ShapeDate.shape40
            svg.drawLayer = newBrushLayer
             return svg
        case .svg40Fill:
            let svg =  SVGShape()
            svg.svgString = ShapeDate.shape40
            svg.drawLayer = newBrushLayer
            svg.isFill = true
            return svg
        case .svg41:
            let svg =  SVGShape()
             svg.svgString = ShapeDate.shape41
            svg.drawLayer = newBrushLayer
             return svg
        case .svg41Fill:
            let svg =  SVGShape()
            svg.svgString = ShapeDate.shape41
            svg.drawLayer = newBrushLayer
            svg.isFill = true
            return svg
        case .svg42:
            let svg =  SVGShape()
             svg.svgString = ShapeDate.shape42
            svg.drawLayer = newBrushLayer
             return svg
        case .svg42Fill:
            let svg =  SVGShape()
            svg.svgString = ShapeDate.shape42
            svg.drawLayer = newBrushLayer
            svg.isFill = true
            return svg
        case .svg43:
            let svg =  SVGShape()
             svg.svgString = ShapeDate.shape43
            svg.drawLayer = newBrushLayer
             return svg
        case .svg43Fill:
            let svg =  SVGShape()
            svg.svgString = ShapeDate.shape43
            svg.drawLayer = newBrushLayer
            svg.isFill = true
            return svg
        case .svg44:
            let svg =  SVGShape()
             svg.svgString = ShapeDate.shape44
            svg.drawLayer = newBrushLayer
             return svg
        case .svg44Fill:
            let svg =  SVGShape()
            svg.svgString = ShapeDate.shape44
            svg.drawLayer = newBrushLayer
            svg.isFill = true
            return svg
        case .svg45:
            let svg =  SVGShape()
             svg.svgString = ShapeDate.shape45
            svg.drawLayer = newBrushLayer
             return svg
        case .svg45Fill:
            let svg =  SVGShape()
            svg.svgString = ShapeDate.shape45
            svg.drawLayer = newBrushLayer
            svg.isFill = true
            return svg
        case .svg46:
            let svg =  SVGShape()
             svg.svgString = ShapeDate.shape46
            svg.drawLayer = newBrushLayer
             return svg
        case .svg46Fill:
            let svg =  SVGShape()
            svg.svgString = ShapeDate.shape46
            svg.drawLayer = newBrushLayer
            svg.isFill = true
            return svg
        case .svg47:
            let svg =  SVGShape()
             svg.svgString = ShapeDate.shape47
            svg.drawLayer = newBrushLayer
             return svg
        case .svg47Fill:
            let svg =  SVGShape()
            svg.svgString = ShapeDate.shape47
            svg.drawLayer = newBrushLayer
            svg.isFill = true
            return svg
        case .svg48:
            let svg =  SVGShape()
             svg.svgString = ShapeDate.shape48
            svg.drawLayer = newBrushLayer
             return svg
        case .svg48Fill:
            let svg =  SVGShape()
            svg.svgString = ShapeDate.shape48
            svg.drawLayer = newBrushLayer
            svg.isFill = true
            return svg
        case .svg49:
            let svg =  SVGShape()
             svg.svgString = ShapeDate.shape49
            svg.drawLayer = newBrushLayer
             return svg
        case .svg49Fill:
            let svg =  SVGShape()
            svg.svgString = ShapeDate.shape49
            svg.drawLayer = newBrushLayer
            svg.isFill = true
            return svg
        case .svg50:
            let svg =  SVGShape()
             svg.svgString = ShapeDate.shape50
            svg.drawLayer = newBrushLayer
             return svg
        case .svg50Fill:
            let svg =  SVGShape()
            svg.svgString = ShapeDate.shape50
            svg.drawLayer = newBrushLayer
            svg.isFill = true
            return svg
        case .svg51:
            let svg =  SVGShape()
             svg.svgString = ShapeDate.shape51
             return svg
        case .svg51Fill:
            let svg =  SVGShape()
            svg.svgString = ShapeDate.shape51
            svg.drawLayer = newBrushLayer
            svg.isFill = true
            return svg
        case .svg52:
            let svg =  SVGShape2()
             svg.svgString = ShapeDate.shape52
            svg.drawLayer = newBrushLayer
             return svg
        case .svg52Fill:
            let svg =  SVGShape2()
            svg.svgString = ShapeDate.shape52
            svg.drawLayer = newBrushLayer
            svg.isFill = true
            return svg
        case .svg53:
            let svg =  SVGShape()
             svg.svgString = ShapeDate.shape53
            svg.drawLayer = newBrushLayer
             return svg
        case .svg53Fill:
            let svg =  SVGShape()
            svg.svgString = ShapeDate.shape53
            svg.drawLayer = newBrushLayer
            svg.isFill = true
            return svg
        case .svg54:
            let svg =  SVGShape3()
             svg.svgString = ShapeDate.shape54
            svg.drawLayer = newBrushLayer
             return svg
        case .svg54Fill:
            let svg =  SVGShape3()
            svg.svgString = ShapeDate.shape54
            svg.drawLayer = newBrushLayer
            svg.isFill = true
            return svg
        case .svg55:
            let svg =  SVGShape4()
             svg.svgString = ShapeDate.shape55
            svg.drawLayer = newBrushLayer
             return svg
        case .svg55Fill:
            let svg =  SVGShape4()
            svg.svgString = ShapeDate.shape55
            svg.drawLayer = newBrushLayer
            svg.isFill = true
            return svg
        case .Brush1:
            let brush1 = Brush1()
            brush1.drawLayer = newBrushLayer
            brush1.setShape(brush: newBrushShape)
            return  brush1
        }
    }
    
  
    
    fileprivate func finishDrawing() {
        if currentTool != nil{
            updateCacheImage(false)
            bufferArray.removeAllObjects()
            sketchViewDelegate?.drawView?(self, didEndDrawUsingTool: currentTool! as AnyObject)
            
            if let brush = currentTool as? Brush1{
                brush.finishDrawing()
            }
            if let brush = currentTool as? PenTool{
                brush.finishDrawing()
            }
            
            
            currentTool = nil
        }
        
    }
    
    func findTuchAction(){
        if let point = currentPoint{
            let y = (self.bounds.height - point.y)
            if hideMenuLimit > y{
                // print("----->y : \(y)")
                sketchViewDelegate?.drawViewBottom!()
            }
            
        }
    }
    
    
    private func resetTool() {
        currentTool = nil
    }
    
    public func clear() {
        resetTool()
        bufferArray.removeAllObjects()
        pathArray.removeAllObjects()
        updateCacheImage(true)
        removeAllStamp()
        
        setNeedsDisplay()
    }
    
    func pinch() {
        resetTool()
        guard let tool = pathArray.lastObject as? SketchTool else { return }
        bufferArray.add(tool)
        pathArray.removeLastSticker()
        removeAllStamp()
        updateCacheImage(true)
        
        setNeedsDisplay()
    }
    
    public func loadImage(image: UIImage, drawMode: ImageRenderingMode = .original) {
        self.image = image
        self.drawMode = drawMode
        backgroundImage =  image.copy() as? UIImage
        //        bufferArray.removeAllObjects()
        //        pathArray.removeAllObjects()
        updateCacheImage(true)
        
        setNeedsDisplay()
    }
    
    public func undo() {
        if canUndo() {
            guard let tool = pathArray.lastObject as? SketchTool else { return }
            resetTool()
            bufferArray.add(tool)
            pathArray.removeLastSticker()
            updateCacheImage(true)
            
            setNeedsDisplay()
        }
    }
    
    public func redo() {
        if canRedo() {
            guard let tool = bufferArray.lastObject as? SketchTool else { return }
            resetTool()
            pathArray.add(tool)
            redoPenTool(tool)
            redoBrush1(tool)
            bufferArray.removeLastStickerRedo()
            updateCacheImage(true)
            
            setNeedsDisplay()
        }
    }
    func redoBrush1(_ tool:SketchTool){
        if let tool = tool as? Brush1 {
            tool.draw2()
        }
        
        
    }
    func redoPenTool(_ tool:SketchTool){
        if let tool = tool as? PenTool {
            tool.addlayer2()
        }
        
        if let tool = tool as? SVGShape {
            tool.addlayer()
        }
        
        if let tool = tool as? LineTool {
            tool.addlayer()
        }
        
        if let tool = tool as? RectTool {
            tool.addlayer()
        }
        if let tool = tool as? SquareTool {
            tool.addlayer()
        }
        
        if let tool = tool as? EllipseTool {
            tool.addlayer()
        }
        
        if let tool = tool as? CercleTool {
            tool.addlayer()
        }
        
        if let tool = tool as? StarTool {
            tool.addlayer()
        }
        if let tool = tool as? ArrowTool {
            tool.addlayer()
        }
        
        
        
    }
    
    
    
    
    
    public func canUndo() -> Bool {
        return pathArray.count > 0
    }
    
    public func canRedo() -> Bool {
        return bufferArray.count > 0
    }
    
    
    func removeAllStamp(){
        for obj in self.subviews {
            if (obj.tag == 555) {
                obj.removeFromSuperview()
            }
        }
    }
}


extension NSMutableArray {
    func removeLastSticker(){
        if let obj = self.lastObject{
            if let tool = obj as? StampTool {
                DispatchQueue.main.async {
                    tool.stampImageView?.isHidden = true
                }
                self.removeLastObject()
               
            }else{
                self.removeLastObject()
            }
            
            if let tool = obj as? Brush1 {
                for i in tool.layerarray{
                    if i.name == "Brush"{
                        i.removeFromSuperlayer()
                    }
                }
            }
            
            if let tool = obj as? PenTool {
                tool.layer.removeFromSuperlayer()
            }
            
            if let tool = obj as? SVGShape {
                tool.layer.removeFromSuperlayer()
            }
            
            if let tool = obj as? LineTool {
                tool.layer.removeFromSuperlayer()
            }
            
            if let tool = obj as? RectTool {
                tool.layer.removeFromSuperlayer()
            }
            
            if let tool = obj as? SquareTool {
                tool.layer.removeFromSuperlayer()
            }
            
            
            if let tool = obj as? EllipseTool {
                tool.layer.removeFromSuperlayer()
            }
            
            if let tool = obj as? CercleTool {
                tool.layer.removeFromSuperlayer()
            }
            
            if let tool = obj as? StarTool {
                tool.layer.removeFromSuperlayer()
            }
            
            if let tool = obj as? ArrowTool {
                tool.layer.removeFromSuperlayer()
            }
            
            
            
            
        }
    }
    
    
    func removeLastStickerRedo(){
        if let obj = self.lastObject{
            if let tool = obj as? StampTool {
                self.removeLastObject()
               
            }else{
                self.removeLastObject()
            }
            
            
        }
    }
}

var touchesBeganAction = true
var touchesMovedAction = false
var touchesBegan_: (touches: Set<UITouch>, event: UIEvent?)?
var touchesMoved_: (touches: Set<UITouch>, event: UIEvent?)?
extension SketchView{
    
    
    public override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        touchesBeganAction = true
        touchesMovedAction = false
        touchesBegan_ = (touches:touches, event: event)
        touchesMoved_ = nil
       
        print("Began")
//        self.begainCount = pathArray.count
//        _touchesBegan(touches, with: event)
       
        
        
        
    }
    public override func touchesEnded(_ touches: Set<UITouch>, with event: UIEvent?) {
        if touchesBeganAction{
            touchesBeganAction = false
            self.begainCount = pathArray.count
            _touchesBegan(touchesBegan_!.touches, with: touchesBegan_?.event)
            touchesBegan_ = nil
        }
        print("End")
        _touchesEnded(touches, with: event)
        self.endCount = pathArray.count
        
    }
    public override func touchesMoved(_ touches: Set<UITouch>, with event: UIEvent?) {
        if touchesBeganAction{
            touchesBeganAction = false
            self.begainCount = pathArray.count
            _touchesBegan(touchesBegan_!.touches, with: touchesBegan_?.event)
            touchesBegan_ = nil
        }
        
        touchesMovedAction = true
        touchesMoved_ = (touches:touches, event: event)
         print("Move")
        _touchesMoved(touches, with: event)
        self.endCount = pathArray.count
       
    }
    
   
    
}




extension SketchView{
    func refress(){
        print("refress \(touchesMovedAction)")
        if touchesMovedAction{
            touchesEnded(touchesMoved_!.touches, with: touchesMoved_!.event)
            touchesMovedAction = false
        }
        
//        resetTool()
//        updateCacheImage(true)
//        setNeedsDisplay()
        
        
    }
    
    func scrollViewWillBeginZooming() {
        print("Zoom ")
     //   print("Zoom  \( self.begainCount) ------- \( self.endCount)")
//       if self.begainCount < self.endCount {
//            print("Zoom")
//           
//           
//           if let obj = pathArray.lastObject{
//               if let tool = obj as? StampTool {
//                   if let imageView = tool.stampImageView{
//                       imageView.removeFromSuperview()
//                   }
//                   print("-----default----1")
//                   pathArray.removeLastObject()
//                  
//               }else if obj is Brush1 {
//                   if let tool = obj as? Brush1 {
//                       for i in tool.layerarray{
//                           if i.name == "Brush"{
//                               i.removeFromSuperlayer()
//                           }
//                       }
//                   }
//               }else if obj is PenTool {
//                   if let tool = obj as? PenTool {
//                       tool.layer.removeFromSuperlayer()
//                   }
//               }else{
//                   
//                   pathArray.removeLastObject()
//                   
//               }
//               
//               
//               
//               
//               
//           }
//           
//            
//           print("Zoom  \( pathArray.count)")
//        }
        
    }
    
    
    
    
    
    
}



extension SketchView{
    
    public  func _touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        
        if !userInteraction{ return}
        guard let touch = touches.first else { return }
        
        if currentTool != nil {
            print("---->>>000ss")
            finishDrawing()
        }
        
        print("---->>>000")
        
        previousPoint1 = touch.previousLocation(in: self)
        currentPoint = touch.location(in: self)
        currentTool = toolWithCurrentSettings()
        currentTool?.lineWidth = lineWidth
        currentTool?.lineColor = lineColor
        currentTool?.lineAlpha = lineAlpha
        
        sketchViewDelegate?.drawView?(self, willBeginDrawUsingTool: currentTool! as AnyObject)
        
        switch currentTool! {
        case is PenTool:
            guard let penTool = currentTool as? PenTool else { return }
            pathArray.add(penTool)
            penTool.drawingPenType = drawingPenType
            penTool.setInitialPoint(currentPoint!)
        case is StampTool:
            guard let stampTool = currentTool as? StampTool else { return }
            pathArray.add(stampTool)
            stampTool.setStampImage(image: stampImage, sketchView: self)
            stampTool.setInitialPoint(currentPoint!)
        default:
            guard let currentTool = currentTool else { return }
            pathArray.add(currentTool)
            currentTool.setInitialPoint(currentPoint!)
        }
    }
    
    public  func _touchesMoved(_ touches: Set<UITouch>, with event: UIEvent?) {
        if !userInteraction{ return}
        guard let touch = touches.first else { return }
        
        previousPoint2 = previousPoint1
        previousPoint1 = touch.previousLocation(in: self)
        currentPoint = touch.location(in: self)
        
        
        findTuchAction()
        
        if let penTool = currentTool as? PenTool {
            let renderingBox = penTool.createBezierRenderingBox(previousPoint2!, widhPreviousPoint: previousPoint1!, withCurrentPoint: currentPoint!)
            
            setNeedsDisplay(renderingBox)
        }else {
            if let stamp = currentTool as? StampTool {
                currentTool?.moveFromPoint(previousPoint1!, toPoint: currentPoint!)
                
            }else{
                currentTool?.moveFromPoint(previousPoint1!, toPoint: currentPoint!)
                setNeedsDisplay()
            }
            
            
        }
    }
    
    public  func _touchesEnded(_ touches: Set<UITouch>, with event: UIEvent?) {
        if !userInteraction{
            sketchViewDelegate?.drawView?(userInteraction)
            return
            
        }else{
            sketchViewDelegate?.drawView?(userInteraction)
        }
        
        if let stamp = currentTool as? PenTool {
            _touchesMoved(touches, with: event)
            finishDrawing()
            
        }else{
            
            print("----\(previousPoint1!)")
            print("----\(currentPoint!)")
            
            if  (currentTool is StampTool) || (currentTool is Brush1){
                _touchesMoved(touches, with: event)
                finishDrawing()
                
            }else{
                //
               if let p = previousPoint1, let c = currentPoint{
                    if ((p.x == c.x) && (p.y == c.y)){
                        print("----\(pathArray.count)")
                        
                        pathArray.remove(currentTool)
                        print("----\(pathArray.count)")
                        refress()
                        
                    }else{
                        _touchesMoved(touches, with: event)
                        finishDrawing()
                    }
                    
                }
                
                
            }
            
        }
    }
}


