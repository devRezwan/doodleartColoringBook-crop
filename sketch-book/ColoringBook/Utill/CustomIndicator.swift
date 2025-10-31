//
//  CustomIndicator.swift
//  doodleart
//
//  Created by Rezwan on 10/27/25.
//


import Foundation
import SVProgressHUD
import Lottie
import AVFoundation


enum MergingState : String{
    case initializing = "Initializing ..."
    case processing = "Processing ..."
    case finishing = "Finishing ..."
}



var isSuccess = true //For tick
var animationView: LottieAnimationView!
var progressTimer = Timer()
var progressTimerCounter = 0
var progressTitleLabel = UILabel()
var progressTimerStatus : MergingState = .initializing


extension UIViewController{
   
  
   
  func showIndicatorDefault() {
    DispatchQueue.main.async {
      SVProgressHUD.setDefaultStyle(.light)
      SVProgressHUD.show()
      SVProgressHUD.setRingThickness(2)
      SVProgressHUD.setRingRadius(18)
      SVProgressHUD.setOffsetFromCenter(UIOffset(horizontal: 0, vertical: 0))
      //SVProgressHUD.setMotionEffectEnabled(false)
      UIApplication.shared.beginIgnoringInteractionEvents()
    }
  }
   
   
   
   
   
    func showIndicator_Custom(timeInSecondsForOneLoop : CGFloat) {
    DispatchQueue.main.async {
      UIApplication.shared.beginIgnoringInteractionEvents()
      let background = UIView(frame: self.view.bounds)
      background.backgroundColor = .clear
      background.tag = 999
      self.view.addSubview(background)
       
      let blurEffect = UIBlurEffect(style: .extraLight)
      let blurbg = UIVisualEffectView(effect: blurEffect)
      blurbg.frame.size = CGSize(width: 200, height: 200)
      blurbg.center = self.view.center
      blurbg.layer.cornerRadius = 10
      blurbg.clipsToBounds = true
      background.addSubview(blurbg)
       
      let blurredEffectView = UIView()
      blurredEffectView.tag = 998
      blurredEffectView.backgroundColor = .clear
      blurredEffectView.frame.size = CGSize(width: 200, height: 200)
      blurredEffectView.center = self.view.center
      background.addSubview(blurredEffectView)
       
      progressTitleLabel.removeFromSuperview()
      progressTitleLabel = UILabel(frame: CGRect(x: 30, y: 10, width: 200 - 60, height: 30))
        progressTitleLabel.text = "Initializing ...".localize()
      progressTitleLabel.tag = 991
      progressTitleLabel.adjustFontSizeToWidth = true
      progressTitleLabel.textAlignment = .center
      progressTitleLabel.textColor = .darkGray
      blurredEffectView.addSubview(progressTitleLabel)
       
      let statusLabel : UILabel = UILabel(frame: CGRect(x: 10, y: 200 - 60, width: 180, height: 50))
      statusLabel.text = "Please do not lock screen or switch to other apps.".localize()
      statusLabel.font = UIFont(name: "Helvetica", size: 14)
      statusLabel.textColor = .black
      statusLabel.textAlignment = .center
      statusLabel.numberOfLines = 0
      blurredEffectView.addSubview(statusLabel)
       
       
       
      
//      SVProgressHUD.setOffsetFromCenter(UIOffset(horizontal: 0, vertical: 50))
//      SVProgressHUD.show()
//      SVProgressHUD.showProgress(0, status: "")
//      SVProgressHUD.setDefaultAnimationType(.flat)
//      SVProgressHUD.setBackgroundColor(.clear)
//      SVProgressHUD.setRingThickness(3)
//      SVProgressHUD.setSuccessImage(UIImage(named: "indicator-tick")!)
//      SVProgressHUD.setImageViewSize(CGSize(width: 40, height: 40))
//      SVProgressHUD.setRingRadius(25)
//      SVProgressHUD.setMotionEffectEnabled(false)
        
        animationView = LottieAnimationView()
        animationView.frame = CGRect(x: 0, y: 0, width: 60, height: 60)
        animationView.removeFromSuperview()
        animationView.center = CGPoint(x: background.frame.midX, y: background.frame.midY-10)
        animationView.animation = LottieAnimation.named("lottie")
        animationView.contentMode = .scaleAspectFit
        animationView.respectAnimationFrameRate = false
        background.addSubview(animationView)
        
        animationView.animationSpeed = self.getSpeedForLottie(timeInSeconds: timeInSecondsForOneLoop)
        self.showAnimation(isRepeat: false,timeInSecondsForOneLoop: timeInSecondsForOneLoop )
       
    }
  }
    
    
    func showIndicator_Custom_TransitionVC(timeInSecondsForOneLoop : CGFloat) {
    DispatchQueue.main.async {
      UIApplication.shared.beginIgnoringInteractionEvents()
      let background = UIView(frame: self.view.bounds)
      background.backgroundColor = .clear
      background.tag = 999
      self.view.addSubview(background)
       
      let blurEffect = UIBlurEffect(style: .extraLight)
      let blurbg = UIVisualEffectView(effect: blurEffect)
      blurbg.frame.size = CGSize(width: 150, height: 150)
      blurbg.center = self.view.center
      blurbg.layer.cornerRadius = 10
      blurbg.clipsToBounds = true
      background.addSubview(blurbg)
       
      let blurredEffectView = UIView()
      blurredEffectView.tag = 998
      blurredEffectView.backgroundColor = .clear
      blurredEffectView.frame.size = CGSize(width: 150, height: 150)
      blurredEffectView.center = self.view.center
      background.addSubview(blurredEffectView)
       
      progressTitleLabel.removeFromSuperview()
      progressTitleLabel = UILabel(frame: CGRect(x: 30, y: 10, width: 150 - 60, height: 30))
        progressTitleLabel.text = "Initializing ...".localize()
      progressTitleLabel.tag = 991
      progressTitleLabel.adjustFontSizeToWidth = true
      progressTitleLabel.textAlignment = .center
      progressTitleLabel.textColor = .darkGray
      blurredEffectView.addSubview(progressTitleLabel)
       

        
        animationView = LottieAnimationView()
        animationView.frame = CGRect(x: 0, y: 0, width: 60, height: 60)
        animationView.removeFromSuperview()
        animationView.center = CGPoint(x: background.frame.midX, y: background.frame.midY+10)
        animationView.animation = LottieAnimation.named("lottie")
        animationView.contentMode = .scaleAspectFit
        animationView.respectAnimationFrameRate = false
        background.addSubview(animationView)
        
        animationView.animationSpeed = self.getSpeedForLottie(timeInSeconds: timeInSecondsForOneLoop)
        self.showAnimation(isRepeat: false,timeInSecondsForOneLoop: timeInSecondsForOneLoop )
       
    }
  }
    
    
    
    
    func showIndicator_Custom_withCancel(timeInSecondsForOneLoop : CGFloat) {
    DispatchQueue.main.async {
      let background = UIView(frame: self.view.bounds)
      background.backgroundColor = .clear
      background.tag = 999
      self.view.addSubview(background)
       
      let blurEffect = UIBlurEffect(style: .extraLight)
      let blurbg = UIVisualEffectView(effect: blurEffect)
      blurbg.frame.size = CGSize(width: 200, height: 240)
      blurbg.center = self.view.center
      blurbg.layer.cornerRadius = 10
      blurbg.clipsToBounds = true
      background.addSubview(blurbg)
       
      let blurredEffectView = UIView()
      blurredEffectView.tag = 998
      blurredEffectView.backgroundColor = .clear
      blurredEffectView.frame.size = CGSize(width: 200, height: 240)
      blurredEffectView.center = self.view.center
      background.addSubview(blurredEffectView)
       
      progressTitleLabel.removeFromSuperview()
      progressTitleLabel = UILabel(frame: CGRect(x: 30, y: 10, width: 200 - 60, height: 30))
        progressTitleLabel.text = "Initializing ...".localize()
      progressTitleLabel.tag = 991
      progressTitleLabel.adjustFontSizeToWidth = true
      progressTitleLabel.textAlignment = .center
      progressTitleLabel.textColor = .darkGray
      blurredEffectView.addSubview(progressTitleLabel)
       
      let statusLabel : UILabel = UILabel(frame: CGRect(x: 10, y: 200 - 60, width: 180, height: 50))
      statusLabel.text = "Please do not lock screen or switch to other apps.".localize()
      statusLabel.font = UIFont(name: "Helvetica", size: 14)
      statusLabel.textColor = .black
      statusLabel.textAlignment = .center
      statusLabel.numberOfLines = 0
      blurredEffectView.addSubview(statusLabel)
       
       
       
      
//      SVProgressHUD.setOffsetFromCenter(UIOffset(horizontal: 0, vertical: 50))
//      SVProgressHUD.show()
//      SVProgressHUD.showProgress(0, status: "")
//      SVProgressHUD.setDefaultAnimationType(.flat)
//      SVProgressHUD.setBackgroundColor(.clear)
//      SVProgressHUD.setRingThickness(3)
//      SVProgressHUD.setSuccessImage(UIImage(named: "indicator-tick")!)
//      SVProgressHUD.setImageViewSize(CGSize(width: 40, height: 40))
//      SVProgressHUD.setRingRadius(25)
//      SVProgressHUD.setMotionEffectEnabled(false)
        
        animationView = LottieAnimationView()
        animationView.frame = CGRect(x: 0, y: 0, width: 60, height: 60)
        animationView.removeFromSuperview()
        animationView.center = CGPoint(x: background.frame.midX, y: background.frame.midY-30)
        animationView.animation = LottieAnimation.named("lottie")
        animationView.contentMode = .scaleAspectFit
        animationView.respectAnimationFrameRate = false
        background.addSubview(animationView)
        
        animationView.animationSpeed = self.getSpeedForLottie(timeInSeconds: timeInSecondsForOneLoop)
        self.showAnimation(isRepeat: false,timeInSecondsForOneLoop: timeInSecondsForOneLoop )
        
        
        let separatorView = UIView()
        separatorView.frame = CGRect(x: 0, y: 190, width: 200, height: 0.5)
        separatorView.backgroundColor = .darkGray
        blurredEffectView.addSubview(separatorView)
       
        
        let cancelButton = UIButton()
        cancelButton.frame = CGRect(x: 0, y: 195, width: 200, height: 40)
        cancelButton.setTitle("Cancel".localize(), for: .normal)
        cancelButton.setTitleColor(.black, for: .normal)
        cancelButton.backgroundColor = .clear
        cancelButton.addTarget(self, action: #selector(self.cancelIndicatorAction), for: .touchUpInside)
        blurredEffectView.addSubview(cancelButton)
    }
  }
    
    @objc func cancelIndicatorAction(){
        print("----------->cancel indicator>")
        self.dismiss(animated: true) {
            DispatchQueue.main.async {
                self.hideIndicator_Custom()
            }
        }
    }
    
    
    
    
    @objc func progressTimerAction(){

        if(progressTimerCounter == 100){
            changeProgress()
        }
        else{
            progressTimerCounter += 1
        }
    }
    
    func changeProgress(){

        if(progressTimerStatus == .initializing){
            progressTimerStatus = .processing
            restartProgressFor(status : .processing)
        }
        else if (progressTimerStatus == .processing){
            progressTimerStatus = .finishing
            restartProgressFor(status : .finishing)
        }
        else {
            progressTimerStatus = .finishing
            restartProgressFor(status : .finishing)
        }
    }
    
    func restartProgressFor(status : MergingState){
        progressTimerCounter = 0
        progressTitleLabel.text = status.rawValue.localize()
        //progressTimer.invalidate()
    }
    
    
    func getSpeedForLottie(timeInSeconds : CGFloat) -> CGFloat{
        return 1/(timeInSeconds/6)
    }
    
    func showAnimation(isRepeat : Bool, timeInSecondsForOneLoop: CGFloat){
        animationView.play(fromFrame: 0, toFrame: 192, loopMode: .loop, completion: nil)
        let numberOfIntervalsInOneSecond : CGFloat = CGFloat((100/(timeInSecondsForOneLoop)))
        let timeForOneInterval : CGFloat = (1/numberOfIntervalsInOneSecond)*1.05
        progressTimer = Timer.scheduledTimer(timeInterval: TimeInterval(timeForOneInterval), target: self, selector: #selector(self.progressTimerAction), userInfo: nil, repeats: true)
    }
   
  func setIndicatorTitle(message:String = "") {
    DispatchQueue.main.async {
      for view in self.view.subviews {
        if view.tag == 999{
          for view in view.subviews {
            if view.tag == 998{
              for view in view.subviews {
                if view.tag == 991{
                  let title = view as! UILabel
                  title.text = message
                }
              }
            }
          }
           
        }
         
      }
       
    }
  }
   
  func hideIndicator_Custom() {
    print("called----->\(#function)")
    DispatchQueue.main.async {
        progressTimerCounter = 0
        animationView.animationSpeed = 2
        self.setIndicatorTitle(message: "Successful".localize())
        progressTimer.invalidate()
        UIApplication.shared.endIgnoringInteractionEvents()
        animationView.play(fromFrame: 200, toFrame: 240, loopMode: .playOnce, completion: {_ in
            DispatchQueue.main.async {
                for view in self.view.subviews {
                  if view.tag == 999{ view.removeFromSuperview()
                  }
                   
                }
                UIApplication.shared.endIgnoringInteractionEvents()
            }
        })
       
    }
  }
   
  func hideIndicator(then completion: @escaping () -> Void) {
    DispatchQueue.main.async {
      if isSuccess{
          self.setIndicatorTitle(message: "Successful".localize())
        SVProgressHUD.setMinimumDismissTimeInterval(1)
        SVProgressHUD.showSuccess(withStatus: "")
        
         
        DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
          SVProgressHUD.dismiss {
            for view in self.view.subviews {
              if view.tag == 999{ view.removeFromSuperview()
              }
               
            }
            UIApplication.shared.endIgnoringInteractionEvents()
            completion()
          }
        }
         
      }else{
        SVProgressHUD.dismiss {
          isSuccess = true
          for view in self.view.subviews {
            if view.tag == 999{ view.removeFromSuperview()
            }
             
          }
          UIApplication.shared.endIgnoringInteractionEvents()
          completion()
        }
      }
      }
       
  }
    
    
    func hideIndicator() {
        if Thread.current.isMainThread{
            SVProgressHUD.dismiss()
            UIApplication.shared.endIgnoringInteractionEvents()
        }
        else{
            DispatchQueue.main.async {
                SVProgressHUD.dismiss()
                UIApplication.shared.endIgnoringInteractionEvents()
            }
        }
    }

   
}


