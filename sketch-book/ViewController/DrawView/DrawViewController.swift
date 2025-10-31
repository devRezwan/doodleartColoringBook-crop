//
//  DrawViewController.swift
//  sketch-book-new
//
//  Created by Odyssey Apps on 10/31/22.
//

import UIKit
//import AppLovinSDK
import AVFoundation
import IronSource

class DrawViewController: UIViewController {
    
    let drawView:UIView = {
        let view = UIView()
        view.backgroundColor = .white
        return view
        
    }()
    
    let colorListView:ColorListView = {
        let view = ColorListView()
        view.backgroundColor = UIColor.colorListBg
        return view
        
    }()
    
    
    let leftMenu:LeftMenuView = {
        let view = LeftMenuView()
        view.backgroundColor =  UIColor.menu
        return view
        
    }()
    
    let rightMenu:RightMenuView = {
        let view = RightMenuView()
        view.backgroundColor =  UIColor.menu
        return view
        
    }()
    
    
    
    
    let quoteView:QuoteCollectionView = {
        let view = QuoteCollectionView()
        view.backgroundColor =  UIColor.canvasBg
        return view
        
    }()
    let shapeView:ShapeCollectionView = {
        let view = ShapeCollectionView()
        view.backgroundColor =  UIColor.canvasBg
        return view
        
    }()
    
    
    let stickerCollectionView:StickerCollectionView = {
        let view = StickerCollectionView()
        view.backgroundColor =  UIColor.canvasBg
        return view
        
    }()
    
    let stampCollectionView:StampCollectionView = {
        let view = StampCollectionView()
        view.backgroundColor =  UIColor.canvasBg
        return view
        
    }()
    let backgroundCollectionView:BackgroundCollectionView = {
        let view = BackgroundCollectionView()
        view.backgroundColor =  UIColor.canvasBg
        return view
        
    }()
    
    
    
    
    var sketchView:SketchView = {
        var view = SketchView()
        view.drawTool = .pen
        view.lineWidth = 5
        view.backgroundColor = .clear
        view.isMultipleTouchEnabled = false
        view.isExclusiveTouch = true
        return view
        
        
        
    }()
    
    
    
    var leftMenuX:CGFloat = 0
    var RightMenuX:CGFloat = 0
    var BottomMenuY:CGFloat = 0
    var selectColor:UIColor = .black
    let bottomHideTime:Double = 4
    var coloViewHideTime:DispatchTime =  .now()
    
  
    

    
    @IBOutlet weak var eraserView: UIView!
    
    @IBOutlet weak var eraserImageView: UIImageView!
    
    @IBOutlet weak var eraseSlider: UISlider!
    var selectedSticker: StickerView?
    
    var imagePicker: ImagePicker!
    var zoomView:ZoomView!
    

    var interstitialAd: LPMInterstitialAd! = nil
    var setView = true
    
    var isSticker = false
    
    var newBrushShape:BrushShape = brushList[0]
    var selectItem:SelectBrush = (brush:0, texture:0)
    
    @IBOutlet weak var mainView: UIView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setAd()
        self.modalPresentationCapturesStatusBarAppearance = true
        
        // HomeView call
        setOpenHomeView()
        imagePicker = ImagePicker(presentationController: self, delegate: self)
        
        mainView.addSubview(drawView)
        mainView.addSubview(colorListView)
        mainView.addSubview(leftMenu)
        mainView.addSubview(rightMenu)
        mainView.addSubview(quoteView)
        mainView.addSubview(shapeView)
        mainView.addSubview(stickerCollectionView)
        mainView.addSubview(stampCollectionView)
        mainView.addSubview(backgroundCollectionView)
        
        setSketchBookAlert()
       
        
        
        
        leftMenu.delagate = self
        rightMenu.delagate = self
        colorListView.delagate = self
        quoteView.delagate = self
        shapeView.delagate = self
        
        stampCollectionView.delagate = self
        stickerCollectionView.delagate = self
        backgroundCollectionView.delagate = self
        
       
        eraserView.isHidden = true
        quoteView.isHidden = true
        shapeView.isHidden = true
        stickerCollectionView.isHidden = true
        stampCollectionView.isHidden = true
        backgroundCollectionView.isHidden = true
        
        setSwiftyDrawView()
        DispatchQueue.main.asyncAfter(deadline: .now()) {
            self.rightMenu.selectItem(.Curve)
            self.undoRedowAction()
        }
        
        
        // set HelpView
        initHelpView()
        
    }
    
    
    func setSwiftyDrawView(){
        selectColor = colorListView.colorList[colorListView.selectIndex].color
        sketchView.lineColor = selectColor
        
        eraserSliderImageView(CGFloat(eraseSlider.value))
        
        sketchView.lineWidth = CGFloat(newBrushShape.setting.size)
        sketchView.newBrushShape = newBrushShape
        sketchView.selectItem = selectItem
        
        print(" ---- >> \(newBrushShape.setting.size)")
        
        sketchView.sketchViewDelegate = self
        
    }
    
    
    
    override var prefersStatusBarHidden: Bool {
        return true
    }
    
    
    // Hide Notification center
    override var preferredScreenEdgesDeferringSystemGestures: UIRectEdge{
        return [.all];
    }
    
    
    override func viewDidLayoutSubviews() {
        if setView{
            setDrawView(view.safeAreaInsets)
            setColorListView(view.safeAreaInsets)
            setLeftMenuView(view.safeAreaInsets)
            setRightMenuView(view.safeAreaInsets)
            setQuoteViewView(view.safeAreaInsets)
            setShapeView(view.safeAreaInsets)
            setStickerCollectionView(view.safeAreaInsets)
            setStampCollectionView(view.safeAreaInsets)
            setImportCollectionView(view.safeAreaInsets)
            //print("-----oooo")
            setZoomView()
            DispatchQueue.main.asyncAfter(deadline: .now()+1.5) {self.setView = false}
        }
        
        
    }
    
    
    
    func setZoomView(){
        DispatchQueue.main.async { [self] in
            if zoomView == nil{
                zoomView = ZoomView(frame: drawView.bounds, view: sketchView)
                zoomView.panGestureRecognizer.minimumNumberOfTouches = 2
                zoomView.isScrollEnabled = false
                drawView.addSubview(zoomView)
            }
            
        }
    }
    
    
    
    @IBAction func brushSliderAction(_ sender: UISlider) {
      //  brushSliderImageView(CGFloat(sender.value))
       // sketchView.lineWidth = CGFloat(brushSlider.value)
    }
    
    
    
    
//    func brushSliderImageView(_ size:CGFloat){
//        DispatchQueue.main.async {
//            let view = UIView(frame: CGRect(origin: .zero, size: CGSize(width: 80, height: 80)))
//            
//            
//            let brushView = UIView(frame: CGRect(origin: .zero, size: CGSize(width: size, height: size)))
//            brushView.backgroundColor = self.selectColor.withAlphaComponent(CGFloat(self.opacitySlider.value))
//            brushView.clipsToBounds = true
//            brushView.layer.cornerRadius = size/2
//            view.addSubview(brushView)
//            brushView.center = view.center
//            self.brushSizeImageView.image = view.image()
//        }
//        
//    }
    
    
  
    
    
    
    
    
    @IBAction func eraserSliderAction(_ sender: UISlider) {
        DispatchQueue.main.async {
            self.eraserSliderImageView(CGFloat(sender.value))
            self.sketchView.lineWidth = CGFloat(self.eraseSlider.value)
        }
       
        
    }
    
    
    func eraserSliderImageView(_ size:CGFloat){
        DispatchQueue.main.async {
            let view = UIView(frame: CGRect(origin: .zero, size: CGSize(width: 80, height: 80)))
            
            
            let brushView = UIView(frame: CGRect(origin: .zero, size: CGSize(width: size, height: size)))
            brushView.backgroundColor = .white
            brushView.clipsToBounds = true
            brushView.layer.cornerRadius = size/2
            view.addSubview(brushView)
            brushView.center = view.center
            self.eraserImageView.image = view.image()
        }
        
    }
    
}








extension DrawViewController{
    
    func menuSize()->CGFloat{
        return Devices.isPad ? 60 : 30
    }
    
    
    func setDrawView(_ ins:UIEdgeInsets){
        
        let island:CGFloat = UIDevice().checkIfHasDynamicIsland() ? 8 : 10
        
        let pading = (ins.left>30) ? (ins.left + ins.right) - (island*2) : (ins.left + ins.right)
        
        let leftPading = (ins.left>30) ? (ins.left - island) : ins.left
        
        let width = Devices.Width - pading
        let height = Devices.Height - (ins.top + ins.bottom)
        drawView.frame = CGRect(x: leftPading, y: ins.top, width: width, height: height)
        sketchView.frame = drawView.bounds
        
    }
    
    func setColorListView(_ ins:UIEdgeInsets){
        let island:CGFloat = UIDevice().checkIfHasDynamicIsland() ? 8 : 10
        
        let pading = (ins.left>30) ? (ins.left + ins.right) - (island*2) : (ins.left + ins.right)
        
        
        let width = Devices.Width - pading
        let y = drawView.frame.maxY -  menuSize()
        let leftPading = (ins.left>30) ? (ins.left - island) : ins.left
        
        colorListView.frame = CGRect(x: leftPading, y: y, width: width, height:  menuSize())
        BottomMenuY = y
        
    }
    
    func setLeftMenuView(_ ins:UIEdgeInsets){
        let island:CGFloat = UIDevice().checkIfHasDynamicIsland() ? 8 : 10
        let height = Devices.Height - (ins.top + ins.bottom)
        
        let pading = (ins.left>30) ? (ins.left - island) : ins.left
        
        leftMenu.frame = CGRect(x: pading, y: ins.top, width:  menuSize(), height: height)
        self.leftMenuX = pading
        
    }
    
    func setRightMenuView(_ ins:UIEdgeInsets){
        let island:CGFloat = UIDevice().checkIfHasDynamicIsland() ? 8 : 10
        let height = Devices.Height - (ins.top + ins.bottom)
        
        let pading = (ins.right>30) ? (ins.right - island) : ins.right
        
        let x = Devices.Width - (menuSize() + pading)
        rightMenu.frame = CGRect(x: x, y: ins.top, width: menuSize(), height: height)
        self.RightMenuX = x
        
    }
    
    
    
    
    
    
    
    func setQuoteViewView(_ ins:UIEdgeInsets){
        let p1:CGFloat = Devices.isPad ? (Devices.Width/2.5) : 120
        let p2:CGFloat = Devices.isPad ? (Devices.Height/1.5): 120
        let w =  Devices.Width - (ins.left + ins.right + p1)
        let h =  Devices.isPad ? (((w - 20)/9) * 3) + 50 : Devices.Height - (ins.top + ins.bottom + p2)
        let x = (Devices.Width  - w)/2
        let y = (Devices.Height  - h)/2 - 20
        
        quoteView.frame = CGRect(x: x, y: y, width: w, height: h)
        // quoteView.transform = CGAffineTransform(scaleX: 2, y: 2)
        
        
    }
    func setShapeView(_ ins:UIEdgeInsets){
        //        let h:CGFloat = 220
        //        let w:CGFloat = 360
        //        let x = (Devices.Width  - w)/2
        //        let y = (Devices.Height  - h)/2 - 20
        
        let p1:CGFloat = Devices.isPad ? (Devices.Width/2.5) : 120
        let p2:CGFloat = Devices.isPad ? (Devices.Height/1.5) : 120
        let w = Devices.Width - (ins.left + ins.right + p1)
        let h =  Devices.isPad ? (((w - 20)/9) * 3) + 50 : Devices.Height - (ins.top + ins.bottom + p2)
        let x = (Devices.Width  - w)/2
        let y = (Devices.Height  - h)/2 - 20
        
        
        
        shapeView.frame = CGRect(x: x, y: y, width: w, height: h)
    }
    
    
    
    func setStickerCollectionView(_ ins:UIEdgeInsets){
        let p1:CGFloat = Devices.isPad ? (Devices.Width/2.5) : 120
        let p2:CGFloat = Devices.isPad ? (Devices.Height/1.5) : 120
        let w =  Devices.Width - (ins.left + ins.right + p1)
        let h =  Devices.isPad ? (((w - 20)/9) * 3) + 50 : Devices.Height - (ins.top + ins.bottom + p2)
        let x = (Devices.Width  - w)/2
        let y = (Devices.Height  - h)/2 - 20
        
        stickerCollectionView.frame = CGRect(x: x, y: y, width: w, height: h)
        
    }
    
    func setStampCollectionView(_ ins:UIEdgeInsets){
        let p1:CGFloat = Devices.isPad ? (Devices.Width/2.5) : 120
        let p2:CGFloat = Devices.isPad ? (Devices.Height/1.5) : 120
        let w =  Devices.Width - (ins.left + ins.right + p1)
        let h =  Devices.isPad ? (((w - 20)/9) * 3) + 50 : Devices.Height - (ins.top + ins.bottom + p2)
        let x = (Devices.Width  - w)/2
        let y = (Devices.Height  - h)/2 - 20
        
        stampCollectionView.frame = CGRect(x: x, y: y, width: w, height: h)
        
    }
    
    func setImportCollectionView(_ ins:UIEdgeInsets){
        let p1:CGFloat = Devices.isPad ? (Devices.Width/2.5) : 120
        let p2:CGFloat = Devices.isPad ? (Devices.Height/1.5) : 120
        let w = Devices.Width - (ins.left + ins.right + p1)
        let h =  Devices.isPad ? (((w - 20)/9) * 3) + 50 : Devices.Height - (ins.top + ins.bottom + p2)
        let x = (Devices.Width  - w)/2
        let y = (Devices.Height  - h)/2 - 20
        
        backgroundCollectionView.frame = CGRect(x: x, y: y, width: w, height: h)
        
    }
}


extension DrawViewController:SketchViewDelegate{
    func drawView(_ view: SketchView, willBeginDrawUsingTool tool: AnyObject) {
        
    }
    func drawView(_ view: SketchView, didEndDrawUsingTool tool: AnyObject) {
        hideAllView()
        undoRedowAction()
        DispatchQueue.main.asyncAfter(deadline: self.coloViewHideTime+bottomHideTime) {
            if (self.colorListView.frame.origin.y  == Devices.Height){
                self.showColorMenu()
            }
            
        }
        
    }
    
    func drawView(_ interaction:Bool){
        hideAllView()
        if !isStickerViewActive(){
            sketchView.userInteraction = true
            
        }
        
        if sketchView.drawTool == .pen{
            curveAction()
        }
        
        if sketchView.drawTool == .Brush1{
            self.rightMenu.selectItem(.Curve)
            self.rightMenu.deselectItem(.Shape)
            self.leftMenu.deselectItem(.Stamp)
            self.leftMenu.deselectItem(.Brush)
        }
        
    }
    
    
    func drawViewBottom() {
        DispatchQueue.main.async {
            if (self.colorListView.frame.origin.y  == self.BottomMenuY){
                self.hideColorMenu()
            }
            
        }
        
    }
    
    
    func isStickerViewActive()->Bool{
        
        
        let sticker = sketchView.subviews.filter { subView in
            if subView.isKind(of: StickerView.self)  {
                return (subView as! StickerView).isUserInteractionEnabled
                
            }else{
                return false
            }
        }
        
        return sticker.count > 0
        
    }
    
    
    
    
    func undoRedowAction(){
        self.rightMenu.undoActive(sketchView.canUndo())
        self.rightMenu.redoActive(sketchView.canRedo())
    }
    
    
    
    
}


extension DrawViewController: LPMInterstitialAdDelegate{
    // MARK: -- LPMInterstitialAdDelegate methods
        func didLoadAd(with adInfo: LPMAdInfo) {
            print("✅ Interstitial loaded: \(adInfo)")
        }

        func didFailToLoadAd(withAdUnitId adUnitId: String, error: Error) {
            print("❌ Failed to load interstitial (unitId: \(adUnitId)): \(error.localizedDescription)")
            setAd()
        }

        func didChangeAdInfo(_ adInfo: LPMAdInfo) {
            print("🔄 Ad info changed: \(adInfo)")
        }

        func didDisplayAd(with adInfo: LPMAdInfo) {
            print("📱 Ad displayed: \(adInfo)")
        }

        func didFailToDisplayAd(with adInfo: LPMAdInfo, error: Error) {
            print("❌ Failed to display ad: \(error.localizedDescription) | adInfo: \(adInfo)")
        }

       

        func didCloseAd(with adInfo: LPMAdInfo) {
            print("🚪 Ad closed: \(adInfo)")
           if !isSticker{
                self.clearAll()
            }
            isSticker = false
            setAd()
        }
    
    
    func setAd(){
        self.interstitialAd = LPMInterstitialAd(adUnitId: Unity.clearAdId)
        self.interstitialAd.setDelegate(self)
        
        
        
    }
    
    
    
  
    
}

