//
//  TextShadowView.swift
//  DrawPad
//
//  Created by PC on 4/21/22.
//  Copyright © 2022 Cloud App. All rights reserved.
//

import Foundation
import UIKit

var textAlpha_G:CGFloat = 1
var blurSliderValue_G:Float = 3
var X_SliderValue_G:Float = 0
var Y_SliderValue_G:Float = 0

extension AddTextViewController{
    
    func createViewsForShadowView(){
        
        var screenHeight : CGFloat = UIScreen.main.bounds.height
        let screenWidth = textShadowView.bounds.width
        
     
       
        
        
        textAlphaLabel.frame = CGRect(x: 10, y: 0, width: (screenWidth/2 - 20)/2, height: 20)
        textAlphaSlider.frame = CGRect(x: 10, y: 20, width: screenWidth/2 - 20, height: 30)
      
        textShadowBlurLabel.frame = CGRect(x: screenWidth/2 + 10, y: 0, width: (screenWidth/2 - 20)/2, height: 20)
        
        textShadowBlurSlider.frame = CGRect(x: screenWidth/2 + 10, y: 20, width: screenWidth/2 - 20, height: 30)
        
        textShadowOffset_X_Label.frame = CGRect(x: 10, y: 50, width: (screenWidth/2 - 20)/2, height: 20)
        textShadowOffset_X_Slider.frame = CGRect(x: 10, y: 70, width: screenWidth/2 - 20, height: 30)
        textShadowOffset_Y_Label.frame = CGRect(x: screenWidth/2 + 10, y: 50, width: (screenWidth/2 - 20)/2, height: 20)
        textShadowOffset_Y_Slider.frame = CGRect(x: screenWidth/2 + 10, y: 70, width: screenWidth/2 - 20, height: 30)
        
        
        
        
        textAlphaValueLabel.frame = CGRect(x: textAlphaLabel.frame.maxX, y: 0, width: (screenWidth/2 - 20)/2, height: 20)
        
        textShadowBlurValueLabel.frame = CGRect(x: textShadowBlurLabel.frame.maxX, y: 0, width: (screenWidth/2 - 20)/2, height: 20)
        textShadowOffset_X_ValueLabel.frame = CGRect(x: textShadowOffset_X_Label.frame.maxX, y: 50, width: (screenWidth/2 - 20)/2, height: 20)
        textShadowOffset_Y_ValueLabel.frame = CGRect(x: textShadowOffset_Y_Label.frame.maxX, y: 50, width: (screenWidth/2 - 20)/2, height: 20)
        
        
        
        textAlphaLabel.text             = "Text Opacity".localize()
        textShadowBlurLabel.text        = "Shadow Blur".localize()
        textShadowOffset_X_Label.text   = "Shadow X-Axis".localize()
        textShadowOffset_Y_Label.text   = "Shadow Y-Axis".localize()
        
        
        
        textAlphaValueLabel.text             = "100%"
        textShadowBlurValueLabel.text        = "0%"
        textShadowOffset_X_ValueLabel.text   = "0"
        textShadowOffset_Y_ValueLabel.text   = "0"
        
        
        
        
        
        
        textAlphaLabel.font             = .systemFont(ofSize: 12)
        textShadowBlurLabel.font        = .systemFont(ofSize: 12)
        textShadowOffset_X_Label.font   = .systemFont(ofSize: 12)
        textShadowOffset_Y_Label.font   = .systemFont(ofSize: 12)
        
        
        textAlphaValueLabel.font             = .systemFont(ofSize: 14)
        textShadowBlurValueLabel.font        = .systemFont(ofSize: 14)
        textShadowOffset_X_ValueLabel.font   = .systemFont(ofSize: 14)
        textShadowOffset_Y_ValueLabel.font   = .systemFont(ofSize: 14)
        
        
        
        textAlphaLabel.textColor            = .white
        textShadowBlurLabel.textColor       = .white
        textShadowOffset_X_Label.textColor  = .white
        textShadowOffset_Y_Label.textColor  = .white
        
        
        textAlphaValueLabel.textColor            = .white
        textShadowBlurValueLabel.textColor       = .white
        textShadowOffset_X_ValueLabel.textColor  = .white
        textShadowOffset_Y_ValueLabel.textColor  = .white
        
        
        textAlphaValueLabel.textAlignment            = .right
        textShadowBlurValueLabel.textAlignment       = .right
        textShadowOffset_X_ValueLabel.textAlignment  = .right
        textShadowOffset_Y_ValueLabel.textAlignment  = .right
        
        
        
        textShadowView.addSubview(textAlphaSlider)
        textShadowView.addSubview(textShadowBlurSlider)
        textShadowView.addSubview(textShadowOffset_X_Slider)
        textShadowView.addSubview(textShadowOffset_Y_Slider)
        
        
        textShadowView.addSubview(textAlphaLabel)
        textShadowView.addSubview(textShadowBlurLabel)
        textShadowView.addSubview(textShadowOffset_X_Label)
        textShadowView.addSubview(textShadowOffset_Y_Label)
        
        
        textShadowView.addSubview(textAlphaValueLabel)
        textShadowView.addSubview(textShadowBlurValueLabel)
        textShadowView.addSubview(textShadowOffset_X_ValueLabel)
        textShadowView.addSubview(textShadowOffset_Y_ValueLabel)
        
        
        textAlphaSlider.maximumValue = 1
        textAlphaSlider.minimumValue = 0
        textAlphaSlider.value = Float(textAlpha)
        textAlphaSlider.minimumTrackTintColor = .white
        textAlphaSlider.maximumTrackTintColor = .lightGray
        
        
        textShadowBlurSlider.maximumValue = 6
        textShadowBlurSlider.minimumValue = 0
        textShadowBlurSlider.value = blurSliderValue
        textShadowBlurSlider.minimumTrackTintColor = .white
        textShadowBlurSlider.maximumTrackTintColor = .lightGray
        
        textShadowOffset_X_Slider.maximumValue = 8
        textShadowOffset_X_Slider.minimumValue = -8
        textShadowOffset_X_Slider.value = X_SliderValue
        textShadowOffset_X_Slider.minimumTrackTintColor = .white
        textShadowOffset_X_Slider.maximumTrackTintColor = .lightGray
        
        textShadowOffset_Y_Slider.maximumValue = 8
        textShadowOffset_Y_Slider.minimumValue = -8
        textShadowOffset_Y_Slider.value = Y_SliderValue
        textShadowOffset_Y_Slider.minimumTrackTintColor = .white
        textShadowOffset_Y_Slider.maximumTrackTintColor = .lightGray
        
        
        
        textAlphaSlider.addTarget(self, action: #selector(textOpacityMoved), for: .valueChanged)
        textShadowBlurSlider.addTarget(self, action: #selector(shadowBlurMoved), for: .valueChanged)
        textShadowOffset_X_Slider.addTarget(self, action: #selector(shadowOffsetMoved), for: .valueChanged)
        textShadowOffset_Y_Slider.addTarget(self, action: #selector(shadowOffsetMoved), for: .valueChanged)
        
        
        textAlphaSlider.isContinuous = true
        textShadowBlurSlider.isContinuous = true
        textShadowOffset_X_Slider.isContinuous = true
        textShadowOffset_Y_Slider.isContinuous = true
        
        let thumbSize = Devices.isPad ? 30: 20
        
        let thumbView = UIView(frame: CGRect(origin: .zero, size: CGSize(width: thumbSize, height: thumbSize)))
        thumbView.backgroundColor = .white
        thumbView.layer.cornerRadius = thumbView.bounds.width / 2
        let thumbImage = thumbView.layer.makeSnapshot()
        
        textAlphaSlider.setThumbImage(thumbImage, for: .normal)
        textShadowBlurSlider.setThumbImage(thumbImage, for: .normal)
        textShadowOffset_X_Slider.setThumbImage(thumbImage, for: .normal)
        textShadowOffset_Y_Slider.setThumbImage(thumbImage, for: .normal)
       
        
        textShadowOffset_X_Label.frame.size.width = textShadowOffset_X_Label.frame.size.width * 1.5
        textShadowOffset_Y_Label.frame.size.width = textShadowOffset_Y_Label.frame.size.width * 1.5
        
        textOpacityMoved()
        shadowBlurMoved()
        shadowOffsetMoved()
    }
}


extension AddTextViewController{
    @objc func textOpacityMoved(){
        textAlphaValueLabel.text = "\(calculateCurrentPercentage(uiSlider: textAlphaSlider))%"
        textView.alpha = CGFloat(textAlphaSlider.value)
        textAlpha = textView.alpha
        
        
    }
    @objc func shadowBlurMoved(){
        textShadowBlurValueLabel.text = "\(calculateCurrentPercentage(uiSlider: textShadowBlurSlider))%"
        textView.layer.shadowRadius =  CGFloat(textShadowBlurSlider.value)
        blurSliderValue = textShadowBlurSlider.value
        
    }
    @objc func shadowOffsetMoved(){
        textView.layer.shadowOpacity = 1
        if textShadowOffset_X_Slider.value > -0.5 && textShadowOffset_X_Slider.value < 0.5{
            textShadowOffset_X_Slider.setValue(0, animated: false)
        }
        if textShadowOffset_Y_Slider.value > -0.5 && textShadowOffset_Y_Slider.value < 0.5{
            textShadowOffset_Y_Slider.setValue(0, animated: false)
        }
        
        
        if CGFloat(textShadowOffset_X_Slider.value.rounded()) == 0 && CGFloat(textShadowOffset_Y_Slider.value.rounded()) == 0 {
            textView.layer.shadowColor  = UIColor.clear.cgColor
        }
        else{
            textView.layer.shadowColor  = UIColor(red: 0, green: 0, blue: 0, alpha: 1/3).cgColor
        }
        
        
        
        textShadowOffset_X_ValueLabel.text = "\(calculateCurrentPercentageWithHalf(uiSlider: textShadowOffset_X_Slider))"
        textShadowOffset_Y_ValueLabel.text = "\(calculateCurrentPercentageWithHalf(uiSlider: textShadowOffset_Y_Slider))"
        
        textView.layer.shadowOffset.width = CGFloat(textShadowOffset_X_Slider.value)
        textView.layer.shadowOffset.height = CGFloat(textShadowOffset_Y_Slider.value)
        
       
        X_SliderValue = textShadowOffset_X_Slider.value
        Y_SliderValue = textShadowOffset_Y_Slider.value
        
        
    }
    
    
    private func calculateCurrentPercentage(uiSlider : UISlider) -> Int {
        let total = uiSlider.maximumValue - uiSlider.minimumValue
        let value = uiSlider.value - uiSlider.minimumValue
        
        let percentage = (value/total)*100
        
        return Int(ceilf(percentage))
    }
    
    private func calculateCurrentPercentageWithHalf(uiSlider : UISlider) -> Int {
        let total = uiSlider.maximumValue - uiSlider.minimumValue
        let value = uiSlider.value - uiSlider.minimumValue
        
        let percentage = (value/total)*200
        
        let val = Int(ceilf(percentage))
        
        if val >= 100{
            return val - 100
        }
        else{
            return -(100 - val)
        }
    }
}
