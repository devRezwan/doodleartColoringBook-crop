//
//  DrawViewController+Action.swift
//  sketch-book
//
//  Created by Odyssey Apps on 11/2/22.
//

import UIKit
import AVKit

extension DrawViewController:MenuCollectionDelegate{
    func hideAllView(){
        eraserView.isHidden = true
        quoteView.isHidden = true
        shapeView.isHidden = true
        stickerCollectionView.isHidden = true
        stampCollectionView.isHidden = true
        backgroundCollectionView.isHidden = true
        deSelectAllMenu()
    }
    
    
    func deSelectAllMenu(){
        rightMenu.deselectItem(.Canvas)
        rightMenu.deselectItem(.Import)
        leftMenu.deselectItem(.Brush)
        leftMenu.deselectItem(.Quote)
        if sketchView.drawTool != .stamp{
            leftMenu.deselectItem(.Stamp)
        }
        
        if sketchView.drawTool != .eraser{
            leftMenu.deselectItem(.Eraser)
        }
        
        if sketchView.drawTool == .eraser{
            rightMenu.deselectItem(.Shape)
        }
        
        
        leftMenu.deselectItem(.Sticker)
        
        leftMenu.deselectItem(.text)
        leftMenu.deselectItem(.Edit)
        
    }
    
    
    //    func selectMenu(_ menu: Menu){
    //        if menu.type == .left ||  menu.type == .Right{
    //            print("-->a")
    //        }else{
    //
    //            leftMenu.menuList.enumerated().forEach { (i,k) in
    //                if k.type == menu.type{
    //                    leftMenu.menuList[i].select = true
    //                }else{
    //                    leftMenu.menuList[i].select = false
    //                }
    //            }
    //
    //            rightMenu.menuList.enumerated().forEach { (i,k) in
    //                if k.type == menu.type{
    //                    rightMenu.menuList[i].select = true
    //                }else{
    //                    rightMenu.menuList[i].select = false
    //                }
    //            }
    //
    //            DispatchQueue.main.asyncAfter(deadline: .now()+0.2) {
    //                self.leftMenu.collectionView.reloadData()
    //                self.rightMenu.collectionView.reloadData()
    //            }
    //
    //        }
    //
    //
    //    }
    
    
    
    // MARK: ******************** Set Menu ********************
    
    func didsetMenuCollection(menu: Menu) {
        deselectAllStickerView()
         print("---->\(#function)")
        switch(menu.type){
        case .Brush: brushAction()
        case .Eraser: eraserAction()
        case .text: addTextAction()
        case .Quote: quoteAction()
        case .Sticker: addStickerAction()
        case .Edit: editStickerAction()
        case .Stamp: addStampAction()
        case .Clear: clearAllAction()
        case .Canvas: addCanvasAction()
        case .Import: importImageAction()
        case .Shape: addShapeAction()
        case .Curve: curveAction()
        case .Undo: undoButtonAction()
        case .Redo: redowButtonAction()
        case .Save: exportAction()
        case .Setting: settingAction()
        case .left: hideLeftMenu()
        case .Right:hideRightMenu()
        }
       
    }
    
    
    func brushAction(){
       // sketchView.userInteraction = false
//
//        if sketchView.drawTool == .eraser{
//            sketchView.drawTool = .pen
//        }
//        sketchView.lineWidth = CGFloat(newBrushShape.setting.size)
        hideAllView()
        
        self.openBrushView()
//        brushSliderAction(brushSlider)
//        opacitySliderAction(opacitySlider)
        
     //   brushView.isHidden = false
        leftMenu.selectItem(.Brush)
        self.rightMenu.selectItem(.Curve)
        self.rightMenu.deselectItem(.Shape)
        self.leftMenu.deselectItem(.Stamp)
        
        
        
        
        
    }
    
    
    
    
//    func curveButtonAction(){
//        
//        hideAllView()
//        DispatchQueue.main.async { [self] in
//            Alert.brush(vc: self) {
//                self.sketchView.drawTool = .pen
//                self.sketchView.lineWidth = CGFloat(self.brushSlider.value)
//                self.rightMenu.selectItem(.Curve)
//                self.rightMenu.deselectItem(.Shape)
//                self.leftMenu.deselectItem(.Stamp)
//            } actionBrush: {
//                self.openBrushView()
//            } cancelAction: {
//                print("cancle")
//            }
//            
//        }
//        
//    }
    
    
    
 
    
    
    
    func eraserAction(){
        sketchView.userInteraction = false
        sketchView.lineWidth = CGFloat(eraseSlider.value)
        sketchView.drawTool = .eraser
        hideAllView()
        eraserView.isHidden = false
        leftMenu.selectItem(.Eraser)
        rightMenu.deselectItem(.Curve)
        rightMenu.deselectItem(.Shape)
        
    }
    func addTextAction(){
        hideAllView()
        leftMenu.selectItem(.text)
        DispatchQueue.main.async {
            let storyBoard = UIStoryboard(name: "Main", bundle: nil)
            let vc = storyBoard.instantiateViewController(withIdentifier: "AddTextViewController") as! AddTextViewController
            vc.modalPresentationStyle = .overFullScreen
            
            vc.delegate = self
            self.present(vc, animated: true, completion: nil)
        }
        
        
    }
    func quoteAction(){
        sketchView.userInteraction = false
        hideAllView()
        quoteView.isHidden = false
        leftMenu.selectItem(.Quote)
    }
    func addStickerAction(){
        sketchView.userInteraction = false
        hideAllView()
        stickerCollectionView.isHidden = false
        leftMenu.selectItem(.Sticker)
    }
    func editStickerAction(){
        sketchView.userInteraction = false
        hideAllView()
        leftMenu.selectItem(.Edit)
        
        
        if sketchView.subviews.filter { $0.isKind(of: StickerView.self)}.count>0{
            for subView in sketchView.subviews {
                if subView.isKind(of: StickerView.self)  {
                    let sticker = subView as! StickerView
                    sticker.isUserInteractionEnabled = true
                    sticker.showEditingHandlers = true
                    
                }
            }
        }else{
            Alert.emptyEdit(vc: self) { [self] in
                leftMenu.deselectItem(.Edit)
            }
        }
        
        
        
        
        
        
    }
    
  
    
    
    func addStampAction(){
        sketchView.userInteraction = false
        hideAllView()
        stampCollectionView.isHidden = false
        leftMenu.selectItem(.Stamp)
    }
    func clearAllAction(){
        zoomView.updateZoomScale()
        hideAllView()
        Alert.clearAll(vc: self) {
            if isPurchase(){
                self.clearAll()
            }else{
                if self.interstitialAd.isAdReady() {
                    self.interstitialAd.showAd(viewController: self, placementName: nil)
                } else {
                    self.clearAll()
                }
            }
           
           
            
        } cancelAction: {
            // Cancel
            self.leftMenu.deselectItem(.Clear)
        }
    }
    
    
    
    func clearAll(){
        selectDefaultBrush()
//        self.sketchView.drawTool = .pen
//        self.sketchView.lineWidth = CGFloat(newBrushShape.setting.size)
        self.sketchView.clear()
//        self.rightMenu.selectItem(.Curve)
        self.leftMenu.deselectItem(.Clear)
//        self.rightMenu.deselectItem(.Shape)
        self.undoRedowAction()
        self.setBackgroundColorImage(image:  UIColor.clear.image()!)
        
        for subView in self.sketchView.subviews {
            if subView.isKind(of: StickerView.self)  {
                let sticker = subView as! StickerView
              //  sticker.performTapOperation()
                sticker.removeFromSuperview()
                
            }
        }
        
        
         
        if let layer = self.sketchView.newBrushLayer.sublayers{
            for i in layer{
                if i.name == "Brush" || i.name == "PenTool"{
                    i.removeFromSuperlayer()
                }
            }
        }
        
        
    }
    func addCanvasAction(){
        sketchView.userInteraction = false
        hideAllView()
        backgroundCollectionView.isHidden = false
        rightMenu.selectItem(.Canvas)
        
    }
    
    func importImageAction(){
        hideAllView()
        rightMenu.selectItem(.Import)
        
        Alert.importImage(vc: self) {
            DispatchQueue.main.async {
                self.imagePicker.presentAlbum()
                self.imagePicker.type = .Sticker
            }
            
            self.rightMenu.deselectItem(.Import)
        } actionCamera: {
            DispatchQueue.main.async {
                self.imagePicker.presentCamera()
                self.imagePicker.type = .Sticker
            }
            self.rightMenu.deselectItem(.Import)
        } cancelAction: {
            self.rightMenu.deselectItem(.Import)
        }
        
        
        
    }
    func addShapeAction(){
        sketchView.userInteraction = false
        hideAllView()
        self.rightMenu.selectItem(.Shape)
        self.rightMenu.deselectItem(.Curve)
        self.leftMenu.deselectItem(.Stamp)
        shapeView.isHidden = false
        
        
        
    }
    func curveAction(){
         hideAllView()
        DispatchQueue.main.async { [self] in
            selectDefaultBrush()
             
        }
        
    }
    
    

    
    
    func undoButtonAction(){
        hideAllView()
        sketchView.undo()
        undoRedowAction()
       
    }
    func redowButtonAction(){
        hideAllView()
        sketchView.redo()
        undoRedowAction()
    }
    func exportAction(){
        hideAllView()
       zoomView.updateZoomScale()
        Alert.export(vc: self) {
            // share
            self.rightMenu.deselectItem(.Save)
            let image = self.sketchView.image()
            self.shareImage(image: image!)
            
        } actionsave: {
            // Save
            self.rightMenu.deselectItem(.Save)
            let image = self.sketchView.image()
            self.saveImage(image: image!)
            
        } cancelAction: {
            // Cancel
            self.rightMenu.deselectItem(.Save)
        }
        
    }
    
    
    
    func hideLeftMenu(){
        hideAllView()
        UIView.animate(withDuration: 0.5, animations: {
            self.leftMenu.frame.origin.x  = -60
            
        })
        
    }
    func hideRightMenu(){
        hideAllView()
        UIView.animate(withDuration: 0.5, animations: {
            self.rightMenu.frame.origin.x  = Devices.Width
            
        })
    }
    
}

// MARK: Setting view
extension DrawViewController:SettingsViewControllerDeleagete{
    
    // Open Setting view
    func settingAction(){
        DispatchQueue.main.async {
            let storyBoard = UIStoryboard(name: "Main", bundle: nil)
            let vc = storyBoard.instantiateViewController(withIdentifier: "SettingsViewController") as! SettingsViewController
            
            vc.modalPresentationStyle = .overFullScreen
            vc.delaget = self
            self.present(vc, animated: true, completion: nil)
        }
    }
    // Setting view back action
    func didsetSettingVCback() {
        self.rightMenu.deselectItem(.Setting)
    }
    
    
}





extension DrawViewController:ColorCollectionDelegate{
    
    
    func hideColorMenu(animation:Bool = true){
        self.coloViewHideTime = .now()
        if animation{
            UIView.animate(withDuration: 0.5, animations: {
                self.colorListView.frame.origin.y  = Devices.Height
                
            })
        }else{
            self.colorListView.frame.origin.y  = Devices.Height
        }
        
    }
    
    func showColorMenu(animation:Bool = true) {
        if !Devices.openColorPicker{
            if animation{
                UIView.animate(withDuration: 0.5, animations: {
                    self.colorListView.frame.origin.y  = self.BottomMenuY
                    
                })
            }else{
                self.colorListView.frame.origin.y  = self.BottomMenuY
            }
        }
        
        
    }
    
    
    
    func changeCustomColor() {
        // colorPickerView.isHidden = false
        deselectAllStickerView()
        hideAllView()
        Devices.openColorPicker = true
        DispatchQueue.main.async {
            let storyBoard = UIStoryboard(name: "Main", bundle: nil)
            let vc = storyBoard.instantiateViewController(withIdentifier: "ColorPickerViewController") as! ColorPickerViewController
            vc.modalPresentationStyle = .overFullScreen
            vc.currentColor = self.selectColor
            vc.delagete = self
            self.hideColorMenu()
            DispatchQueue.main.asyncAfter(deadline: .now()+0.3) {
                self.present(vc, animated: true, completion: nil)
            }
            
            
            
            
        }
        
        
        
    }
    
    func showLeftMenu() {
        UIView.animate(withDuration: 0.5, animations: {
            self.leftMenu.frame.origin.x  = self.leftMenuX
            
        })
    }
    
    func showRightMenu() {
        UIView.animate(withDuration: 0.5, animations: {
            self.rightMenu.frame.origin.x  = self.RightMenuX
            
        })
    }
    
    // Change draw strock color
    func changeColor(color: UIColor) {
        deselectAllStickerView()
        // if sketchView.drawTool == .eraser{
        hideAllView()
       // sketchView.lineWidth = CGFloat(newBrushShape.setting.size)
        selectColor = color
        sketchView.lineColor = selectColor
       // sketchView.lineAlpha = CGFloat(newBrushShape.setting.opacity)
        
        if let image = sketchView.newBrushShape.image {
            if let newImage = image.maskWithColor(color: color){
                sketchView.newBrushShape.image = newImage
            }
        }
        
        
       // let types =  DataAssets.allShape.map{$0.type}
//        let types = SketchToolType.allCases
//        if !types.contains(sketchView.drawTool){
//            sketchView.drawTool = .pen
//            curveAction()
//        }else{
//            hideAllView()
//            sketchView.lineWidth = CGFloat(brushSlider.value)
//            selectColor = color
//            sketchView.lineColor = selectColor
//            sketchView.lineAlpha = CGFloat(opacitySlider.value)
//        }
        
        
    }
    
    
}


extension DrawViewController:ColorPickerViewDelegate{
    func colorPickerbackAction() {
        showColorMenu()
    }
    
    // Change draw strock color
    func changeColorPickerColor(color: UIColor) {
        if sketchView.drawTool == .eraser{
        hideAllView()
        sketchView.drawTool = .pen
        sketchView.lineWidth = CGFloat(newBrushShape.setting.size)
        selectColor = color
        sketchView.lineColor = selectColor
        sketchView.lineAlpha = CGFloat(newBrushShape.setting.opacity)
        curveAction()
        colorListView.updateCustomColor(color: color)
        DataAssets.setColorRecent(color: color)
        }else{
            hideAllView()
            sketchView.lineWidth = CGFloat(newBrushShape.setting.size)
            selectColor = color
            sketchView.lineColor = selectColor
            sketchView.lineAlpha = CGFloat(newBrushShape.setting.opacity)
            colorListView.updateCustomColor(color: color)
            DataAssets.setColorRecent(color: color)
        }
        
    }
}





// MARK:  Stamp delegate acction
extension DrawViewController:StampCollectionViewDelegate{
    func setStampImage(image: UIImage) {
        hideAllView()
        sketchView.drawTool = .stamp
        sketchView.stampImage = image
        leftMenu.selectItem(.Stamp)
        rightMenu.deselectItem(.Curve)
        rightMenu.deselectItem(.Shape)
        sketchView.userInteraction = true
    }
    
    
}

// MARK:  Quote & Sticker delegate acction
extension DrawViewController:QuoteViewDelegate, StickerCollectionViewDelegate{
    
    func setQuoteImage(image: UIImage) {
        hideAllView()
        deselectAllStickerView()

        
        
        let stImage = UIImageView(frame:  CGRect.init(x: 0, y: 0, width: 100, height: 100))
        stImage.tag = 100
        stImage.clipsToBounds = true
        stImage.contentMode = .scaleAspectFit
        stImage.image = image
        
        let stView = StickerView(contentView: stImage, stickerType: .Quote)
        stView.center = self.view.center
        stView.delegate = self
        stView.setHandlerSize(20)
        stView.setImage(UIImage(named: "sticker-cross")!, forHandler: .close)
        stView.setImage(UIImage(named: "sticker-move")!, forHandler: .rotate)
        stView.setImage(UIImage(named: "sticker-edit")!, forHandler: .flip)
        stView.setImage(UIImage(named: "sticker-tick")!, forHandler: .edit)
        stView.showEditingHandlers = true
        sketchView.addSubview(stView)
        
        
        
        
        
    }
    
    func setStickerImage(image: UIImage) {
        hideAllView()
        deselectAllStickerView()

        let stImage = UIImageView(frame:  CGRect.init(x: 0, y: 0, width: 100, height: 100))
        stImage.tag = 100
        stImage.clipsToBounds = true
        stImage.contentMode = .scaleAspectFit
        stImage.image = image
        
        let stView = StickerView(contentView: stImage, stickerType: .Sticker)
        stView.center = self.view.center
        stView.delegate = self
        stView.setHandlerSize(20)
        stView.setImage(UIImage(named: "sticker-cross")!, forHandler: .close)
        stView.setImage(UIImage(named: "sticker-move")!, forHandler: .rotate)
        stView.setImage(UIImage(named: "sticker-flip")!, forHandler: .flip)
        stView.setImage(UIImage(named: "sticker-tick")!, forHandler: .edit)
        stView.showEditingHandlers = true
        sketchView.addSubview(stView)

        
    }
    
    
    
}




// MARK:  Bakground delegate acction
extension DrawViewController: BackgroundCollectionViewDelegate{
    
    // Background color
    func setBackgroundColorImage(image: UIImage) {
        hideAllView()
        sketchView.loadImage(image: image, drawMode: .scale)
    }
    
    // Background Image
    func setBackgroundImage(image: UIImage) {
        hideAllView()
        openBackgroindEditView(image)
    }
    
    // Open Background gallery
    func setGalleryAction() {
        hideAllView()
        DispatchQueue.main.async {
            self.imagePicker.presentAlbum()
            self.imagePicker.type = .Background
        }
        
    }
    
    // Open Background Camera
    func setCameraAction() {
        hideAllView()
        DispatchQueue.main.async {
            self.imagePicker.presentCamera()
            self.imagePicker.type = .Background
        }
    }
    
    
    
    
    
}

// Background Edit
extension DrawViewController:BackgroundEditdelagate{
    
    func openBackgroindEditView(_ image:UIImage){
        DispatchQueue.main.async {
            let storyBoard = UIStoryboard(name: "Main", bundle: nil)
            let vc = storyBoard.instantiateViewController(withIdentifier: "BackgroundEditViewController") as! BackgroundEditViewController
            vc.modalPresentationStyle = .overFullScreen
            vc.bgImage = image
            vc.delaget = self
            self.present(vc, animated: true, completion: nil)
        }
        
        
    }
    
    func setBackgroundEditImage(_ image: UIImage) {
        sketchView.loadImage(image: image, drawMode: .scale)
        
    }
    
    
}


// MARK:  ImagePicker delegate acction
extension DrawViewController: ImagePickerDelegate{
    // Image picker delegate action set image
    func imagePickeSelect(image: UIImage?, actionType: ImagePicker.ActionType) {
        // Background Image
        if actionType == .Background{
            openBackgroindEditView(image!)
            
            // Add sticker
        }else if actionType == .Sticker{
            showAd()
            sketchView.userInteraction = false
            hideAllView()
            deselectAllStickerView()
            
            let s:CGFloat = 23.6/2
            let maxSize = CGRect(origin: .zero, size: CGSize(width: 100, height: 100))
            var newFrame = AVMakeRect(aspectRatio: (image!.size), insideRect: maxSize)
            
          //  print("---> \(newFrame) --- \(image!.size)")
            if newFrame.width == newFrame.height{
                
            }else if newFrame.width > newFrame.height{
                newFrame.size.height = newFrame.size.height
            }else{
                newFrame.size.width = newFrame.size.width
            }
            
            
           
          //  let NewImage =  ImageResize(image: image) ?? image
            
            let NewImage =   image

            let stImage = UIImageView(frame:  newFrame)
            stImage.tag = 100
            stImage.clipsToBounds = true
            stImage.contentMode = .scaleAspectFill
            stImage.image = NewImage
            
            let stView = StickerView(contentView: stImage, stickerType: .Sticker)
            stView.center = self.view.center
            stView.delegate = self
            stView.setHandlerSize(20)
            stView.setImage(UIImage(named: "sticker-cross")!, forHandler: .close)
            stView.setImage(UIImage(named: "sticker-move")!, forHandler: .rotate)
            stView.setImage(UIImage(named: "sticker-flip")!, forHandler: .flip)
            stView.setImage(UIImage(named: "sticker-tick")!, forHandler: .edit)
            stView.showEditingHandlers = true
            sketchView.addSubview(stView)

            
            
        }
        
    }
    
    
    func showAd(){
        if isPurchase(){
        }else{
            if self.interstitialAd.isAdReady() {
                self.isSticker = true
                self.interstitialAd.showAd(viewController: self, placementName: nil)
            }
        }
    }
    
    
    
    // Image picker delegate action cancle
    func imagePickeCancle() {
        
    }
    
    func ImageResize(image: UIImage?)->UIImage?{
        guard let image = image else{return nil}
        
        if image.imageOrientation.rawValue == 0{
            return image
        }
        
        //3840
        
       let maxSize = max( image.size.width,  image.size.height)
        let newSize = maxSize > 3000 ? 3000 : maxSize
        
        
        let imageSize =  AVMakeRect(aspectRatio: (image.size), insideRect: CGRect(origin: .zero, size: CGSize(width: newSize, height: newSize)))
        return  image.resize(imageSize.size)
    }
    
    
}



// MARK: New Sticker Delegate
extension DrawViewController:StickerViewDelegate{
    func stickerViewTopRightTap(_ stickerView: StickerView) {
        
        if (stickerView.stickerType == .Quote){
            selectedSticker = stickerView
            openQuoteEdit(image: stickerView.contentView.image!)
        }else if (stickerView.stickerType == .Text){
            DispatchQueue.main.async {
                self.selectedSticker = stickerView
                let storyBoard = UIStoryboard(name: "Main", bundle: nil)
                let vc = storyBoard.instantiateViewController(withIdentifier: "AddTextViewController") as! AddTextViewController
                vc.modalPresentationStyle = .overFullScreen
                vc.textLabel = stickerView.label
                vc.textType = .Edit
                vc.delegate = self
                self.present(vc, animated: true, completion: nil)
            }
            
        }
        
        
    }
    
    
    func deselectAllStickerView(){
        for subView in sketchView.subviews {
            if subView.isKind(of: StickerView.self)  {
                let sticker = subView as! StickerView
                sticker.showEditingHandlers = false
                sticker.isUserInteractionEnabled = false
                
            }
        }
    }
    
    
    func stickerViewDidBeginMoving(_ stickerView: StickerView) {
        
    }
    
    func stickerViewDidChangeMoving(_ stickerView: StickerView) {
        
    }
    
    func stickerViewDidEndMoving(_ stickerView: StickerView) {
        
    }
    
    func stickerViewDidBeginRotating(_ stickerView: StickerView) {
        
    }
    
    func stickerViewDidChangeRotating(_ stickerView: StickerView) {
        
    }
    
    func stickerViewDidEndRotating(_ stickerView: StickerView) {
        
    }
    
    func stickerViewDidClose(_ stickerView: StickerView) {
        
    }
    
    func stickerViewDidEdit(_ stickerView: StickerView) {
        
        print("----->lll")
        stickerView.showEditingHandlers = false
        stickerView.isUserInteractionEnabled = false
        
        if !isStickerViewActive(){
            sketchView.userInteraction = true
            
        }
        
    }
    
    func stickerViewDidTap(_ stickerView: StickerView) {
        
    }
    
    
    
    
}




extension DrawViewController:QuotesEditDelegate{
    func didSetEditQuots(image: UIImage) {
        if let stickerView = selectedSticker{
            stickerView.contentView.image = image
        }
    }
    
    func openQuoteEdit(image:UIImage){
        DispatchQueue.main.async {
            let storyBoard = UIStoryboard(name: "Main", bundle: nil)
            let vc = storyBoard.instantiateViewController(withIdentifier: "QuotesEditViewController") as! QuotesEditViewController
            vc.modalPresentationStyle = .overFullScreen
            vc.quotesImage = image
            vc.delagate = self
            self.present(vc, animated: true, completion: nil)
        }
    }
    
    
}

// Add Text Sticker
extension DrawViewController:AddTextViewDelegate{
    func setAddTextCancle(){
        self.leftMenu.deselectItem(.text)
    }
    func setAddTextImage(image: UIImage, label: UILabel, type: TextType) {
        sketchView.userInteraction = false
        let w = Devices.isPad ? 275 : 140
        let maxSize = CGRect(origin: .zero, size: CGSize(width: w, height: w))
        let newFrame = AVMakeRect(aspectRatio: image.size, insideRect: maxSize)
        let stickerFrame = CGRect(origin: .zero, size: CGSize(width: newFrame.width+50, height: newFrame.height+50))
        
        if type == .Edit{
            if let stickerView = selectedSticker{
                stickerView.contentView.image = image
                stickerView.frame.size = stickerFrame.size
                stickerView.label = label
                stickerView.contentView.backgroundColor = label.backgroundColor
            }
        }else{
            
            let stImage = UIImageView(frame: stickerFrame)
            stImage.tag = 100
            stImage.clipsToBounds = true
            stImage.contentMode = .scaleAspectFit
            stImage.image = image
            
            let stView = StickerView(contentView: stImage, stickerType: .Text)
            stView.center = self.view.center
            stView.delegate = self
            stView.label = label
            stView.contentView.backgroundColor = label.backgroundColor
            stView.setHandlerSize(20)
            stView.setImage(UIImage(named: "sticker-cross")!, forHandler: .close)
            stView.setImage(UIImage(named: "sticker-move")!, forHandler: .rotate)
            stView.setImage(UIImage(named: "sticker-edit")!, forHandler: .flip)
            stView.setImage(UIImage(named: "sticker-tick")!, forHandler: .edit)
            stView.showEditingHandlers = true
            sketchView.addSubview(stView)

        }
        
    }
}


extension DrawViewController:ShapeViewDelegate{
    func changeShape(size: Float, opacity: Float) {
        let shape = DataAssets.allShapeLine.map{$0.type}
        if shape.contains(sketchView.drawTool){
            sketchView.lineWidth = CGFloat(size)
            sketchView.lineAlpha = CGFloat(opacity)
        }
        let shapeFill = DataAssets.allShapeFill.map{$0.type}
        
        if shapeFill.contains(sketchView.drawTool){
            sketchView.lineWidth = CGFloat(size)
            sketchView.lineAlpha = CGFloat(opacity)
        }
        
        
        
    }
    
    func setShape(type: SketchToolType, size: Float, opacity: Float) {
        
        sketchView.drawTool = type
        sketchView.lineWidth = CGFloat(size)
        sketchView.lineAlpha = CGFloat(opacity)
        
        self.leftMenu.deselectItem(.Stamp)
        self.leftMenu.deselectItem(.Eraser)
        shapeView.isHidden = true
        sketchView.userInteraction = true
    }
    
//    func setShape(type: SketchToolType) {
//        
//        if selectItem.brush == 0{
//            sketchView.drawTool = type
//            sketchView.lineWidth = CGFloat(newBrushShape.setting.size)
//        }else{
//            newBrushShape = brushList[0]
//            selectItem = (brush:0, texture:0)
//            self.sketchView.setBrash(brush: newBrushShape)
//            self.sketchView.selectItem = selectItem
//            
//            sketchView.drawTool = type
//            sketchView.lineWidth = CGFloat(newBrushShape.setting.size)
//            sketchView.lineAlpha = CGFloat(newBrushShape.setting.opacity)
//        }
//        
//       
//        self.leftMenu.deselectItem(.Stamp)
//        self.leftMenu.deselectItem(.Eraser)
//        shapeView.isHidden = true
//        sketchView.userInteraction = true
//    }
    
    
}

extension DrawViewController{
    
    func initHelpView(){
        NotificationCenter.default.addObserver(self, selector: #selector(openDrawHelpView), name: Notification.Name("DrawHelpView"), object: nil)
    }
   @objc func openDrawHelpView(){
        DispatchQueue.main.async {
            UserDefaults.standard.set(true, forKey: "DrawHelpView")
            let vc = DrawViewHelp()
            vc.modalPresentationStyle = .overFullScreen
            self.present(vc, animated: true, completion: nil)
        }
    }
}


extension DrawViewController:BrushViewControllerDelegate{
    func openBrushView(){
        
//        selectDefaultBrush()
        DispatchQueue.main.async {
            let storyBoard = UIStoryboard(name: "Main", bundle: nil)
            let vc = storyBoard.instantiateViewController(withIdentifier: "BrushViewController") as! BrushViewController
            vc.modalPresentationStyle = .overFullScreen
            vc.brush = self.sketchView.newBrushShape
            vc.selectItem = self.sketchView.selectItem
            vc.lineColor = self.sketchView.lineColor
            vc.delegate = self
            self.present(vc, animated: true, completion: nil)
        }
        
    }
    
    func updateBrush(brush:BrushShape,position:SelectBrush){
        newBrushShape = brush
        selectItem = position
        self.sketchView.setBrash(brush: brush)
        self.sketchView.selectItem = position
        if brush.setting.defaultBrush{
            self.sketchView.drawTool = .pen
        }else{
            self.sketchView.drawTool = .Brush1
        }
       

        self.sketchView.lineWidth = CGFloat(brush.setting.size)
        self.sketchView.lineAlpha = CGFloat(brush.setting.opacity)
        self.rightMenu.selectItem(.Curve)
        self.rightMenu.deselectItem(.Shape)
        self.leftMenu.deselectItem(.Stamp)
        self.leftMenu.deselectItem(.Brush)
    }
    
    
    func selectDefaultBrush(){
        updateBrush(brush: newBrushShape, position: selectItem)
    }
    
}


