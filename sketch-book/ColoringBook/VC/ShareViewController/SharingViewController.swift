//
//  SharingViewController.swift
//  ColoringBook
//
//  Created by Odyssey Apps on 9/28/17.
//  Copyright © 2017 Odyssey. All rights reserved.
//


import UIKit
import Foundation
import FacebookShare



@objcMembers
class SharingViewController: UIViewController, UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    
    var buttonHeight:CGFloat = 50.0
    var textureButtonHeight:CGFloat = 80.0
    var vintageSliderValue:CGFloat = 0.0
    let buttonDistance = {(view:CGFloat,numberOfBtn:CGFloat,btnSize:CGFloat)->CGFloat in
        return (view-(numberOfBtn*btnSize))/(numberOfBtn+5.3)
    }
    /*var buttonDistace:CGFloat {
     return (self.view.frame.size.width-(4*buttonHeight))/(4.0+1.0)
     }*/
    let blendEffects:[CGBlendMode] = [.normal, .multiply, .screen, .overlay, .darken, .lighten, .colorDodge, .colorBurn, .softLight, .hardLight, .difference, .exclusion, .hue, .saturation, .color, .luminosity, .clear, .copy, .sourceIn, .sourceOut, .sourceAtop, .destinationOver, .destinationIn, .destinationOut, .destinationAtop, .xor, .plusDarker, .plusLighter]
    enum contourList {
        case black
        case white
        case none
    }
    enum textureList{
        case none
        case knit
        case leath
        case stonwall
        case wallred2
        case wallred
        case wallwhit
        case wall
        case wood1
        case wood
        case paper1
        case paper2
    }
    var contourButton1:UIButton!
    var contourButton2:UIButton!
    var contourButton3:UIButton!
    var tickImage:UIImageView!
    var firstLoad = true
    var saveIt:Bool = true
    let pasteBoard = UIPasteboard.general
    var contoureName = contourList.none
    var textureName = textureList.none
    var coloredImage = UIImage()
    var coloredImageNew = UIImage()
    var coloredImageView = UIImageView()
    var containerView = UIView()
    var textureView = UIView()
    var contourView = UIView()
    var vignetteView = UIView()
    var bottomCollectionView: UICollectionView!
    enum textures {
        case vignette
        case contour
        case texture
    }
    var textureMode = textures.contour
    override func viewDidLoad() {
        super.viewDidLoad()
        
        
        if #available(iOS 11.0, *) {
            textureButtonHeight = (self.view.frame.height-(UIApplication.shared.keyWindow?.safeAreaInsets.top)!-(UIApplication.shared.keyWindow?.safeAreaInsets.bottom)!)/6.0
            
            if !HelperMethods.isIphone()
            {
                buttonHeight = 80.0
                textureButtonHeight = (self.view.frame.height-(UIApplication.shared.keyWindow?.safeAreaInsets.top)!-(UIApplication.shared.keyWindow?.safeAreaInsets.bottom)!)/10.0
                
            }
        } else {
            textureButtonHeight = self.view.frame.height/6.0
            if !HelperMethods.isIphone()
            {
                buttonHeight = 80.0
                textureButtonHeight = self.view.frame.height/10.0
                
            }
        }
        
        
        
        createView()
        selectedIndex = IndexPath.init(row: 0, section: 0)
        // Do any additional setup after loading the view.
        
        
        firstLoad=true
        
        // showAD()
        
    }
    
    
    
    
    
   @objc func saveToAlbum(){
        
        
        
        let alert = UIAlertController(title: "", message: "Do you want to save your artwork?".localize(), preferredStyle: UIAlertController.Style.alert)
        
        alert.addAction(UIAlertAction(title: "No".localize(), style: UIAlertAction.Style.default, handler: {
            alert in
            print("Add lod")
           
        }))
        
        alert.addAction(UIAlertAction(title: "Yes".localize(), style: UIAlertAction.Style.default, handler: {
            action in
            
         
            
            UIImageWriteToSavedPhotosAlbum(self.coloredImageView.image!, self, #selector(self.imageSaved(image:didFinishSavingWithError:contextInfo:)), nil);
            
            
        }))
        self.present(alert, animated: true, completion: nil)
        
        
        
        
    }
    
    
    
    @objc func imageSaved(image: UIImage!, didFinishSavingWithError error: NSError?, contextInfo: AnyObject?) {
        if (error != nil) {
            goToPermission()
            
            
        } else {
            
            let alert = UIAlertController(title: "Saved".localize(), message: "Artwork is saved to your photo library", preferredStyle: UIAlertController.Style.alert)
            
            alert.addAction(UIAlertAction(title: "OK", style: UIAlertAction.Style.cancel, handler: {action in
                DispatchQueue.main.async {
                    DisplayReviewController()
                }
            }))
            self.present(alert, animated: true, completion: nil)
            
            
        }
    }
    
    func goToPermission(){
        
        DispatchQueue.main.async {
            
            let alertController = UIAlertController(title: "Access Restricted".localize(), message: "Go to Settings-> ColoringBook -> Photos, and Allow Photo Access".localize(), preferredStyle: UIAlertController.Style.alert)
            
            let defaultAction = UIAlertAction(title: NSLocalizedString("Settings", comment: "title"),
                                              style: .default,
                                              handler: {
                                                action in
                                                UIApplication.shared.openURL(NSURL(string:UIApplication.openSettingsURLString)! as URL)
                                              })
            let cancelAction = UIAlertAction(title: NSLocalizedString("Cancel", comment: "title"),
                                              style: .default,
                                              handler: {
                                                action in
                                                alertController.dismiss(animated: true, completion: nil)
            })
            
            alertController.addAction(cancelAction)
            alertController.addAction(defaultAction)
            self.present(alertController, animated: true, completion: nil)
            
            
            
        }
        
        
        
    }
    
    var newChoosingView = ChoosingView(frame: .zero)
    
    func createView(){
        
        coloredImageView = UIImageView(frame: CGRect(x: 0, y: 0, width: 300, height: 300))
        coloredImageView.image = coloredImage
        coloredImageView.center = self.view.center
        self.view.addSubview(coloredImageView)
        
        
        if UIDevice.current.userInterfaceIdiom == UIUserInterfaceIdiom.pad{
            
            containerView = UIView(frame: CGRect(x: 0, y: self.view.frame.size.height, width: self.view.frame.size.width, height: self.view.frame.size.height/3 - buttonHeight/3.0))
            
            
            /*self.containerView.frame = CGRect(x: 0, y: self.view.frame.size.height - (self.view.frame.size.height/3 - self.buttonHeight/2.0), width: self.view.frame.size.width, height: self.view.frame.size.height/3 - self.buttonHeight/2.0)*/
        }
        else{
            
            
            containerView = UIView(frame: CGRect(x: 0, y: self.view.frame.size.height, width: self.view.frame.size.width, height: self.view.frame.size.height/2 - buttonHeight/2.0))
        }
        
        
        
        containerView.backgroundColor=UIColor.white
        self.view.addSubview(containerView)
        // sharing Buttons
        let shareButton1 = UIButton(frame: CGRect(x: self.view.frame.size.width/2-buttonHeight/2-4*buttonDistance(self.view.frame.size.width,4.0,buttonHeight)-40, y: -20, width: buttonHeight, height: buttonHeight))
        shareButton1.backgroundColor=UIColor.clear
        shareButton1.setImage(#imageLiteral(resourceName: "share-save"), for: .normal)
        shareButton1.addTarget(self, action: #selector(saveToAlbum), for: .touchUpInside)
        
        containerView.addSubview(shareButton1)
        
        let shareButton2 = UIButton(frame: CGRect(x: self.view.frame.size.width/2-buttonHeight/2-(4-(8/3))*buttonDistance(self.view.frame.size.width,4.0,buttonHeight)-20, y: -20, width: buttonHeight, height: buttonHeight))
        shareButton2.backgroundColor=UIColor.clear
        shareButton2.setImage(#imageLiteral(resourceName: "share-facebook"), for: .normal)
        shareButton2.addTarget(self, action: #selector(uploadToFB), for: .touchUpInside)
        
        containerView.addSubview(shareButton2)
        
        
        
        let shareButton4 = UIButton(frame: CGRect(x: self.view.frame.size.width/2-buttonHeight/2+(4-(8/3))*buttonDistance(self.view.frame.size.width,4.0,buttonHeight)+20, y: -20, width: buttonHeight, height: buttonHeight))
        shareButton4.backgroundColor=UIColor.clear
        shareButton4.setImage(#imageLiteral(resourceName: "share-instagram"), for: .normal)
        shareButton4.addTarget(self, action: #selector(uploadToInstagram), for: .touchUpInside)
        containerView.addSubview(shareButton4)
        
        let shareButton5 = UIButton(frame: CGRect(x: self.view.frame.size.width/2-buttonHeight/2+4*buttonDistance(self.view.frame.size.width,4.0,buttonHeight)+40, y: -20, width: buttonHeight, height: buttonHeight))
        shareButton5.backgroundColor=UIColor.clear
        shareButton5.setImage(#imageLiteral(resourceName: "share-more"), for: .normal)
        shareButton5.addTarget(self, action: #selector(airdrop), for: .touchUpInside)
        containerView.addSubview(shareButton5)
        
        
        let commonRect = shareButton1.frame.union(shareButton5.frame)
        
        shareButton1.center.x = commonRect.origin.x + 0.5*(commonRect.width/4)
        shareButton2.center.x = commonRect.origin.x + 1.5*(commonRect.width/4)
        shareButton4.center.x = commonRect.origin.x + 2.5*(commonRect.width/4)
        shareButton5.center.x = commonRect.origin.x + 3.5*(commonRect.width/4)
        
        
        
        
        
        // Remove "Contour".localize()
        let items = ["Texture".localize(), "Vignette".localize()]
        let customSC = UISegmentedControl(items: items)
        customSC.selectedSegmentIndex = 0
        
        // Set up Frame and SegmentedControl
        let frame = containerView.frame
        if HelperMethods.isIphone(){
            customSC.frame = CGRect(x: 0, y: 90, width: frame.width, height: 40)
        }
        else{
            customSC.frame = CGRect(x: 0, y: 105, width: frame.width, height: 60)
        }
        
        
        // Style the Segmented Control
        customSC.layer.cornerRadius = 5.0  // Don't let background bleed
        customSC.backgroundColor = UIColor(red: 230/255, green: 230/255, blue: 230/255, alpha: 1.0)
        customSC.tintColor = UIColor.white
        customSC.layer.borderWidth=2.0
        customSC.layer.borderColor = UIColor(red: 230/255, green: 230/255, blue: 230/255, alpha: 1.0).cgColor
      
        let font = UIFont(name: "HelveticaNeue", size: 16)
        
        customSC.setTitleTextAttributes([NSAttributedString.Key.font: font, NSAttributedString.Key.foregroundColor: UIColor.black], for: UIControl.State.selected)
        
        //default title text color
        customSC.setTitleTextAttributes([NSAttributedString.Key.font: font, NSAttributedString.Key.foregroundColor: UIColor(red: 23/255, green: 23/255, blue: 23/255, alpha: 1.0)], for: UIControl.State.normal)
        
        // Add target action method
        customSC.addTarget(self, action: #selector(changeContainerView(sender:)), for: .valueChanged)
        
        // Add this custom Segmented Control to our view
        self.containerView.addSubview(customSC)
        
        customSC.isHidden = true
        
        newChoosingView = ChoosingView(frame: CGRect(x: 10, y: customSC.frame.origin.y, width: self.view.frame.width-20, height: customSC.frame.height))
        self.containerView.addSubview(newChoosingView)
        let tap1 = UITapGestureRecognizer(target: self, action: #selector(createTextureCollectionView))
        let tap2 = UITapGestureRecognizer(target: self, action: #selector(createVignetteView))
        newChoosingView.setSegment1TapFunction(tapGesture: tap1)
        newChoosingView.setSegment2TapFunction(tapGesture: tap2)
        
        
        
        print(">>>containerView = \(containerView.frame)")
        print(">>>coloredImageView.frame = \(coloredImageView.frame)")
        

        
        if UIDevice.current.userInterfaceIdiom == UIUserInterfaceIdiom.pad{
            shareButton1.center.y = customSC.frame.origin.y/2
            shareButton2.center.y = customSC.frame.origin.y/2
            shareButton4.center.y = customSC.frame.origin.y/2
            shareButton5.center.y = customSC.frame.origin.y/2
            
        }
        else{
            if UIDevice.modelName.contains("iPod"){
                shareButton1.center.y = shareButton1.frame.height/2 + (customSC.frame.origin.y - 50)/2
                shareButton2.center.y = shareButton1.frame.height/2 + (customSC.frame.origin.y - 50)/2
                shareButton4.center.y = shareButton1.frame.height/2 + (customSC.frame.origin.y - 50)/2
                shareButton5.center.y = shareButton1.frame.height/2 + (customSC.frame.origin.y - 50)/2
            }
            else{
                shareButton1.center.y = 0 + shareButton1.frame.height/2 //+ (customSC.frame.origin.y - 50)/2
                shareButton2.center.y = 0 + shareButton1.frame.height/2 //+ (customSC.frame.origin.y - 50)/2
                shareButton4.center.y = 0 + shareButton1.frame.height/2 //+ (customSC.frame.origin.y - 50)/2
                shareButton5.center.y = 0 + shareButton1.frame.height/2 //+ (customSC.frame.origin.y - 50)/2
            }
            

            
        }
        
        
        
        
        print(">>>customSC = \(customSC.frame)")
        print(">>>customSC = \(customSC.bounds)")
        
        print(">>>containerView = \(containerView.frame)")
        print(">>>containerView = \(containerView.bounds)")
        
        print(">>>coloredImage = \(coloredImageView.frame)")
        print(">>>coloredImage = \(coloredImageView.bounds)")
        
        
        createTextureCollectionView()
        
        
    }

    @objc func changeContainerView(sender: UISegmentedControl) {
       switch sender.selectedSegmentIndex {
        case 0: createTextureCollectionView()
        default: createVignetteView()
            
        }
    }
    
   
    
   
    
   
    
    
    
    func createAlert() {
        
        DispatchQueue.main.async {
            let alert = UIAlertController(title: "Saved".localize(), message: "This artwork is saved in 'My Artwork'.".localize(), preferredStyle: .alert)
            
            alert.addAction(UIAlertAction(title: "OK".localize(), style: .cancel, handler: nil))
            
            self.present(alert, animated: true, completion: nil)
        }
      
        
      
        
        
        
    }
    
    var willShowAlert = true
    
    
    override func viewWillAppear(_ animated: Bool) {
        if firstLoad==true{
            if willShowAlert
            {
                self.createAlert()
            }
            else
            {
                //showAD()
                
            }
            
            UIView.animate(withDuration: 0.7, animations: {
                if UIDevice.current.userInterfaceIdiom == UIUserInterfaceIdiom.pad{
                    self.coloredImageView.frame = CGRect(x: 50+self.buttonHeight/4, y: 44, width: self.view.frame.size.width - 100 - self.buttonHeight/2, height: self.view.frame.size.width - 100 - self.buttonHeight/2)
                    
                    self.containerView.frame = CGRect(x: 0, y: self.view.frame.size.height - (self.view.frame.size.height/3 - self.buttonHeight/4.0), width: self.view.frame.size.width, height: self.view.frame.size.height/3 - self.buttonHeight/4.0)
                }
                else{
                    if #available(iOS 11.0, *) {
                        self.coloredImageView.frame = CGRect(x: 20+self.buttonHeight/4, y: 44+(UIApplication.shared.keyWindow?.safeAreaInsets.top)!, width: self.view.frame.size.width - 40 - self.buttonHeight/2, height: self.view.frame.size.width - 40 - self.buttonHeight/2)
                    } else {
                        self.coloredImageView.frame = CGRect(x: 20+self.buttonHeight/4, y: 44, width: self.view.frame.size.width - 40 - self.buttonHeight/2, height: self.view.frame.size.width - 40 - self.buttonHeight/2)
                    }
                    
                    self.containerView.frame = CGRect(x: 0, y: self.view.frame.size.height - (self.view.frame.size.height/2 - self.buttonHeight/2.0), width: self.view.frame.size.width, height: self.view.frame.size.height/2 - self.buttonHeight/2.0)
                }
            }, completion:{ (_:Bool) in
                
                //_ = Timer.scheduledTimer(timeInterval: 0.5, target: self, selector: #selector(), userInfo: nil, repeats: false)
                
                
            } )
        }
        firstLoad=false
        
    }
    
    override func viewDidAppear(_ animated: Bool) {
        
        // saveToAlbum()
        
    }
    
    
    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        // Dispose of any resources that can be recreated.
    }
    @IBAction func backButton(_ sender: UIButton) {
        UIView.animate(withDuration: 0.7, animations: {
            self.coloredImageView.frame = CGRect(x: 0, y: self.view.center.y - (self.view.frame.size.width/2), width: self.view.frame.size.width, height: self.view.frame.size.width)
            self.containerView.frame = CGRect(x: 0, y: self.view.frame.size.height+50, width: self.view.frame.size.width, height: self.view.frame.size.height/2 - self.buttonHeight/2.0)
        }, completion:{(finished: Bool) in
            
            self.dismiss(animated: false, completion: nil)
        })
        
    }
    @IBAction func bookmarksButton(_ sender: UIButton) {
        UIView.animate(withDuration: 0.7, animations: {
            self.coloredImageView.frame = CGRect(x: 0, y: self.view.center.y - (self.view.frame.size.width/2), width: self.view.frame.size.width, height: self.view.frame.size.width)
            self.containerView.frame = CGRect(x: 0, y: self.view.frame.size.height+50, width: self.view.frame.size.width, height: self.view.frame.size.height/2 - self.buttonHeight/2.0)
        }, completion:{(finished: Bool) in
            //perform segue to root view
            palette = 4
//            let secondViewController = self.storyboard?.instantiateViewController(withIdentifier: "NewViewController") as! NewViewController
//            secondViewController.modalPresentationStyle = .fullScreen
//           
//            self.present(secondViewController, animated: false) {
//                if !UserDefaults.standard.bool(forKey: "SHOWUPDATE"){
//                    NotificationCenter.default.post(name: UpdateApp.updateBackground, object: nil)
//                }
//               
//            }
            //self.dismiss(animated: false, completion: nil)
            self.view.window?.rootViewController?.dismiss(animated: true, completion: nil)
        })
    }
    @objc func createTextureCollectionView(){
        newChoosingView.selectSegment(currentSegmentIndex: 0)
        if textureMode == .contour{
            contourView.removeFromSuperview()
        }
        else if textureMode == .vignette {
            vignetteView.removeFromSuperview()
        }
        if  textureMode != .texture  {
            textureView = UIView(frame: CGRect(x: 0, y: buttonDistance(self.containerView.frame.size.height-(HelperMethods.isIphone() ? 130 : 165),1.0,self.containerView.frame.size.height/2)+(HelperMethods.isIphone() ? 130 : 165), width: self.view.frame.size.width, height: self.containerView.frame.size.height/2))
            textureView.backgroundColor=UIColor.yellow
            containerView.addSubview(textureView)
            
            let layout: UICollectionViewFlowLayout = UICollectionViewFlowLayout()
            layout.sectionInset = UIEdgeInsets(top: 5, left: 5, bottom: 5, right: 5)
            //layout.itemSize = CGSize(width: 10, height: 10)
            layout.scrollDirection = .horizontal
            bottomCollectionView = UICollectionView(frame: CGRect(x: 0, y: 0, width: self.textureView.frame.width, height: self.textureView.frame.height), collectionViewLayout: layout)
            bottomCollectionView.dataSource = self
            bottomCollectionView.delegate = self
            
            bottomCollectionView.register(UICollectionViewCell.self, forCellWithReuseIdentifier: "Cell")
            bottomCollectionView.allowsMultipleSelection=false
            bottomCollectionView.backgroundColor = UIColor.white
            bottomCollectionView.showsHorizontalScrollIndicator = false
            textureView.addSubview(bottomCollectionView)
        }
        textureMode = .texture
    }
    
    @objc func createVignetteView(){
        newChoosingView.selectSegment(currentSegmentIndex: 1)
        if textureMode == .contour{
            contourView.removeFromSuperview()
        }
        else if textureMode == .texture{
            textureView.removeFromSuperview()
        }
        if textureMode != .vignette{
            vignetteView = UIView(frame: CGRect(x: 0, y: buttonDistance(self.containerView.frame.size.height-(HelperMethods.isIphone() ? 130 : 165),1.0,self.containerView.frame.size.height/2)+(HelperMethods.isIphone() ? 130 : 165), width: self.view.frame.size.width, height: self.containerView.frame.size.height/2))
            vignetteView.backgroundColor=UIColor.white
            containerView.addSubview(vignetteView)
            
            let vintageSlider = UISlider(frame: CGRect(x: 20, y: self.vignetteView.frame.size.height/2-20, width: self.vignetteView.frame.size.width-40, height: 40))
            //opacitySlider.center = vignetteView.center
            vignetteView.addSubview(vintageSlider)
            vintageSlider.minimumValue = 0
            vintageSlider.maximumValue = 1
            vintageSlider.value = Float(vintageSliderValue)
            vintageSlider.tintColor = UIColor.gray
            vintageSlider.isContinuous = false
            vintageSlider.addTarget(self, action: #selector(self.vintageSliderValueDidChange(_:)), for: .valueChanged)
        }
        textureMode = .vignette
    }
    
    
  
    @objc func contourEffect(_ sender: UIButton){
        if sender.tag==1{
            contoureName = contourList.none
            coloredImageView.image = HelperMethods.customFilters(image: coloredImage, pureImage: coloredImageNew, contourName: contoureName, textureName: textureName, size: coloredImageView.frame.size, sliderValue: vintageSliderValue)
            contourButton1.layer.borderWidth = 2.0
            contourButton1.layer.borderColor = UIColor.black.cgColor
            contourButton1.layer.cornerRadius = 10.0
            contourButton2.layer.borderWidth = 0.0
            contourButton2.layer.borderColor = UIColor.clear.cgColor
            contourButton3.layer.borderWidth = 0.0
            contourButton3.layer.borderColor = UIColor.clear.cgColor
        }
        else if sender.tag==2{
            contoureName = contourList.white
            coloredImageView.image = HelperMethods.customFilters(image: coloredImage, pureImage: coloredImageNew, contourName: contoureName, textureName: textureName, size: coloredImageView.frame.size, sliderValue: vintageSliderValue)
            contourButton2.layer.borderWidth = 2.0
            contourButton2.layer.borderColor = UIColor.black.cgColor
            contourButton2.layer.cornerRadius = 10.0
            contourButton1.layer.borderWidth = 0.0
            contourButton1.layer.borderColor = UIColor.clear.cgColor
            contourButton3.layer.borderWidth = 0.0
            contourButton3.layer.borderColor = UIColor.clear.cgColor
        }
        else{
            contoureName = contourList.black
            coloredImageView.image = HelperMethods.customFilters(image: coloredImage, pureImage: coloredImageNew, contourName: contoureName, textureName: textureName, size: coloredImageView.frame.size, sliderValue: vintageSliderValue)
            contourButton3.layer.borderWidth = 2.0
            contourButton3.layer.borderColor = UIColor.black.cgColor
            contourButton3.layer.cornerRadius = 10.0
            contourButton2.layer.borderWidth = 0.0
            contourButton2.layer.borderColor = UIColor.clear.cgColor
            contourButton1.layer.borderWidth = 0.0
            contourButton1.layer.borderColor = UIColor.clear.cgColor
        }
        
        
    }
    func vintageSliderValueDidChange (_ sender: UISlider) {
        
        vintageSliderValue=CGFloat(sender.value)
        coloredImageView.image = HelperMethods.customFilters(image: coloredImage, pureImage: coloredImageNew, contourName: contoureName, textureName: textureName, size: coloredImageView.image!.size, sliderValue: vintageSliderValue)
    }
    var selectedIndex:Foundation.IndexPath!
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return 12
    }
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath)
    {
        
        if selectedIndex != indexPath && indexPath.row==0{
            textureName = textureList.none
            coloredImageView.image = HelperMethods.customFilters(image: coloredImage, pureImage: coloredImageNew, contourName: contoureName, textureName: textureName, size: coloredImageView.image!.size, sliderValue: vintageSliderValue)
        }
        else if selectedIndex != indexPath && indexPath.row==1{
            textureName = textureList.knit
            coloredImageView.image = HelperMethods.customFilters(image: coloredImage, pureImage: coloredImageNew, contourName: contoureName, textureName: textureName, size: coloredImageView.image!.size, sliderValue: vintageSliderValue)
        }
        else if selectedIndex != indexPath && indexPath.row==2{
            textureName = textureList.leath
            coloredImageView.image = HelperMethods.customFilters(image: coloredImage, pureImage: coloredImageNew, contourName: contoureName, textureName: textureName, size: coloredImageView.image!.size, sliderValue: vintageSliderValue)
        }
        else if selectedIndex != indexPath && indexPath.row==3{
            textureName = textureList.stonwall
            coloredImageView.image = HelperMethods.customFilters(image: coloredImage, pureImage: coloredImageNew, contourName: contoureName, textureName: textureName, size: coloredImageView.image!.size, sliderValue: vintageSliderValue)
        }
        else if selectedIndex != indexPath && indexPath.row==4{
            textureName = textureList.wallred2
            coloredImageView.image = HelperMethods.customFilters(image: coloredImage, pureImage: coloredImageNew, contourName: contoureName, textureName: textureName, size: coloredImageView.image!.size, sliderValue: vintageSliderValue)
        }
        else if selectedIndex != indexPath && indexPath.row==5{
            textureName = textureList.wallred
            coloredImageView.image = HelperMethods.customFilters(image: coloredImage, pureImage: coloredImageNew, contourName: contoureName, textureName: textureName, size: coloredImageView.image!.size, sliderValue: vintageSliderValue)
        }
        else if selectedIndex != indexPath && indexPath.row==6{
            textureName = textureList.wallwhit
            coloredImageView.image = HelperMethods.customFilters(image: coloredImage, pureImage: coloredImageNew, contourName: contoureName, textureName: textureName, size: coloredImageView.image!.size, sliderValue: vintageSliderValue)
        }
        else if selectedIndex != indexPath && indexPath.row==7{
            textureName = textureList.wall
            coloredImageView.image = HelperMethods.customFilters(image: coloredImage, pureImage: coloredImageNew, contourName: contoureName, textureName: textureName, size: coloredImageView.image!.size, sliderValue: vintageSliderValue)
        }
        else if selectedIndex != indexPath && indexPath.row==8{
            textureName = textureList.wood1
            coloredImageView.image = HelperMethods.customFilters(image: coloredImage, pureImage: coloredImageNew, contourName: contoureName, textureName: textureName, size: coloredImageView.image!.size, sliderValue: vintageSliderValue)
        }
        else if selectedIndex != indexPath && indexPath.row==9{
            textureName = textureList.wood
            coloredImageView.image = HelperMethods.customFilters(image: coloredImage, pureImage: coloredImageNew, contourName: contoureName, textureName: textureName, size: coloredImageView.image!.size, sliderValue: vintageSliderValue)
        }
        else if selectedIndex != indexPath && indexPath.row==10{
            textureName = textureList.paper1
            coloredImageView.image = HelperMethods.customFilters(image: coloredImage, pureImage: coloredImageNew, contourName: contoureName, textureName: textureName, size: coloredImageView.image!.size, sliderValue: vintageSliderValue)
        }
        else if selectedIndex != indexPath && indexPath.row==11{
            textureName = textureList.paper2
            coloredImageView.image = HelperMethods.customFilters(image: coloredImage, pureImage: coloredImageNew, contourName: contoureName, textureName: textureName, size: coloredImageView.image!.size, sliderValue: vintageSliderValue)
        }
        
        print("coloredImageView.image Size ----> \(coloredImageView.image!.size)")
        
        selectedIndex=indexPath
        collectionView.reloadData()
        
    }
    func collectionView(_ collectionView: UICollectionView, didDeselectItemAt indexPath: IndexPath) {
        
        selectedIndex=nil
        collectionView.reloadData()
        
    }
    func collectionView(_ collectionView: UICollectionView, didHighlightItemAt indexPath: IndexPath) {
        
    }
    func collectionView(_ collectionView: UICollectionView, didUnhighlightItemAt indexPath: IndexPath) {
        
    }
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(width: textureButtonHeight, height: textureButtonHeight)
    }
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "Cell", for: indexPath)
        for view in cell.subviews{
            view.removeFromSuperview()
        }
        if (self.selectedIndex != nil && indexPath == self.selectedIndex) {
            cell.layer.borderWidth = 2.0
            cell.layer.borderColor = UIColor.black.cgColor
            cell.layer.cornerRadius = 10.0
        }else {
            cell.layer.borderWidth = 0.0
            cell.layer.borderColor = UIColor.clear.cgColor
        }
        cell.backgroundColor = UIColor.init(red: 1.0, green: 1.0, blue: 1.0, alpha: 1)
        let textureImageView = UIImageView(frame: CGRect(x: 0, y: 0, width: cell.frame.size.width, height: cell.frame.size.height))
        if indexPath.row==0{
            textureImageView.image = #imageLiteral(resourceName: "none")
        }
        else if indexPath.row==1{
            textureImageView.image = #imageLiteral(resourceName: "t1")
        }
        else if indexPath.row==2{
            textureImageView.image = #imageLiteral(resourceName: "t2")
        }
        else if indexPath.row==3{
            textureImageView.image = #imageLiteral(resourceName: "t3")
        }
        else if indexPath.row==4{
            textureImageView.image = #imageLiteral(resourceName: "t4")
        }
        else if indexPath.row==5{
            textureImageView.image = #imageLiteral(resourceName: "t5")
        }
        else if indexPath.row==6{
            textureImageView.image = #imageLiteral(resourceName: "t6")
        }
        else if indexPath.row==7{
            textureImageView.image = #imageLiteral(resourceName: "t7")
        }
        else if indexPath.row==8{
            textureImageView.image = #imageLiteral(resourceName: "t8")
        }
        else if indexPath.row==9{
            textureImageView.image = #imageLiteral(resourceName: "t9")
        }
        else if indexPath.row==10{
            textureImageView.image = #imageLiteral(resourceName: "t10")
        }
        else if indexPath.row==11{
            textureImageView.image = #imageLiteral(resourceName: "t11")
        }
        
        
        cell.addSubview(textureImageView)
        return cell
    }
    
}
