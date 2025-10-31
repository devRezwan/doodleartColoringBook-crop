//
//  BackgroundEditViewController.swift
//  sketch-book
//
//  Created by Odyssey Apps on 11/17/22.
//

import UIKit
import AVKit
import IronSource
import SwiftyStoreKit

protocol BackgroundEditdelagate{
    func  setBackgroundEditImage(_ image:UIImage)
}

class BackgroundEditViewController: UIViewController {
    
    
    @IBOutlet weak var mainView: UIView!
    @IBOutlet weak var imageView: UIImageView!
    
    public var bgImage: UIImage!
    
    private var lastTransX:Float = 0.0
    private var lastTransY:Float = 0.0
    private var lastRotation:Float = 0.0
    private var lastScale:Float = 1.0
    
    public var delaget:BackgroundEditdelagate?
   

      var interstitialAd: LPMInterstitialAd! = nil
    override func viewDidLoad() {
        super.viewDidLoad()
        
        self.setAd()
        imageView.image = bgImage
        imageView.contentMode = .scaleAspectFit
        
        setSketchBookAlert()
        
        imageView.isUserInteractionEnabled = true
        
        
        let moveGesture = UIPanGestureRecognizer(target: self, action: #selector(moveAction))
        moveGesture.maximumNumberOfTouches = 1
        moveGesture.minimumNumberOfTouches = 1
        
        let rotateGesture = UIRotationGestureRecognizer(target: self, action: #selector(rotateImage))
        
         
        let scaleGesture = UIPinchGestureRecognizer(target: self, action: #selector(scaleImage))
        
        
        imageView.addGestureRecognizer(moveGesture)
        imageView.addGestureRecognizer(rotateGesture)
        imageView.addGestureRecognizer(scaleGesture)
        
        
        DispatchQueue.main.asyncAfter(deadline: .now()+0.5) { [self] in
            self.imageView.translatesAutoresizingMaskIntoConstraints = true
            
            let mainFrame = self.mainView.bounds
            self.mainView.clipsToBounds = true
            let newFrame =  AVMakeRect(aspectRatio: bgImage.size, insideRect: mainFrame)
            
            
            UIView.animate(withDuration: 0.5, animations: {
                self.imageView.frame = newFrame
                
            })
            
            
        }
        
        if !UserDefaults.standard.bool(forKey: "BGHelpView"){
            openHelpView()
        }
        
        setOpenHomeView()
    }
    
    
    
    
    
    
    @objc func moveAction(sender: UIPanGestureRecognizer){
        let translatedPoint = sender.translation(in: self.view)
        
        
        if sender.state == .began {
            lastTransX = 0.0
            lastTransY = 0.0
        }
        
        let trans:CGAffineTransform = CGAffineTransform(translationX: translatedPoint.x - CGFloat(lastTransX), y: translatedPoint.y - CGFloat(lastTransY))
        let newTransform:CGAffineTransform = imageView.transform.concatenating(trans)
        lastTransX = Float(translatedPoint.x)
        lastTransY = Float(translatedPoint.y)
        
        imageView.transform = newTransform
    }
    
    
    
    @objc func rotateImage(sender: UIRotationGestureRecognizer){
        if sender.state == .ended {
            
            lastRotation = 0.0
            return
        }
        
        let rotation:CGFloat = CGFloat(-lastRotation) + sender.rotation
        
        let currentTransform:CGAffineTransform = imageView.transform
        let newTransform:CGAffineTransform = currentTransform.rotated(by: rotation)
        imageView.transform = newTransform
        
        lastRotation = Float(sender.rotation)
    }
    
    
    @objc func scaleImage(sender: UIPinchGestureRecognizer){
        if sender.state == .began {
            
            lastScale = 1.0
            return
        }
        
        let scale:CGFloat = sender.scale/CGFloat(lastScale)
        
        let currentTransform:CGAffineTransform = imageView.transform
        let newTransform:CGAffineTransform = currentTransform.scaledBy(x: scale, y: scale)
        imageView.transform = newTransform
        
        lastScale = Float(sender.scale)
    }
    
    
    
    @IBAction func backAction(_ sender: Any) {
        dismiss(animated: true)
    }
    
    
    @IBAction func doneAction(_ sender: Any) {
        if isPurchase(){
            self.doneAction()
        }else{
            if self.interstitialAd.isAdReady()  {
                self.interstitialAd.showAd(viewController: self, placementName: nil)
            } else {
                self.doneAction()
            }
        }
    }
    
    func doneAction(){
        let image = mainView.image()
        delaget?.setBackgroundEditImage(image!)
        dismiss(animated: true)
    }
    
    
    @IBAction func helpAction(_ sender: Any) {
        openHelpView()
        
        
    }
    
    
    @IBAction func resetAction(_ sender: Any) {
        imageView.transform = .identity
    }
    
    func openHelpView(){
        DispatchQueue.main.async {
            UserDefaults.standard.set(true, forKey: "BGHelpView")
            let vc = BackgroundEditHelp()
            vc.modalPresentationStyle = .overFullScreen
            self.present(vc, animated: true, completion: nil)
        }
    }
}



extension BackgroundEditViewController: LPMInterstitialAdDelegate{
    
    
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
               self.doneAction()
               setAd()
           }
    
    func setAd(){
        self.interstitialAd = LPMInterstitialAd(adUnitId: Unity.backgroundEditAdId)
        self.interstitialAd.setDelegate(self)
    }
    
   
    
   
    
}
