//
//  RgbView.swift
//  sketch-book
//
//  Created by Odyssey Apps on 12/13/22.
//

import UIKit


protocol RgbViewDeleagete {
    func setRgbColor(color:UIColor)
}





class RgbView:UIView,UITextFieldDelegate{
    
    
    
    
    var customSC:UISegmentedControl = {
        let items = ["HSL", "RGB"]
        let view = UISegmentedControl(items: items)
        
        view.tintColor = .black //background
        view.setTitleTextAttributes([NSAttributedString.Key.foregroundColor: UIColor.black], for: .selected)
        view.setTitleTextAttributes([NSAttributedString.Key.foregroundColor: UIColor.black], for: .normal)

        if #available(iOS 13.0, *) {
            view.selectedSegmentTintColor = UIColor.white
        }
        
        return view
    }()
    
    
    let hslView:UIView = {
        let view = UIView()
        // view.backgroundColor = .yellow
        
        return view
    }()
    
    let rgbView:UIView = {
        let view = UIView()
        // view.backgroundColor = .green
        return view
    }()
    
    var hLabelView : UILabel!
    var sLabelView : UILabel!
    var lLabelView : UILabel!
    var hslhaxInput : UITextField!
    
    var hSlider : UISlider!
    var sSlider : UISlider!
    var lSlider : UISlider!
    
    var rLabelView:UILabel!
    var gLabelView:UILabel!
    var bLabelView:UILabel!
    var rgbhaxInput:UITextField!
    
    
    var rSlider:UISlider!
    var gSlider:UISlider!
    var bSlider:UISlider!
    var delegate:RgbViewDeleagete?
    
  
    var currentHexstringRGB = ""
    var currentHexstringHSL = ""
    var isHSLInputActive = false
    
    required init(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)!
        initSubviews()
        
        
    }
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        initSubviews()
        
        customSC.frame = CGRect(x: 0, y: 0, width: 120, height: 30)
        customSC.center.x = center.x
        hslView.frame = CGRect(x: 10, y: 40, width: bounds.width - 20, height: bounds.height - 50)
        rgbView.frame = CGRect(x: 10, y: 40, width: bounds.width - 20, height: bounds.height - 50)
        
        
        setHSl()
        setRGB()
        
       
            NotificationCenter.default.addObserver(
                self,
                selector: #selector(keyboardWillShow),
                name: UIResponder.keyboardWillShowNotification,
                object: nil
            )
            
            NotificationCenter.default.addObserver(
                self,
                selector: #selector(keyboardWillHide),
                name: UIResponder.keyboardWillHideNotification,
                object: nil
            )
        
       
        
        
        
        
    }
    
    
    //    override var frame: CGRect{
    //        didSet{
    //            //  collectionView.frame = CGRect(x: 0, y: 5, width: frame.width, height: frame.height - 5)
    //
    //
    //        }
    //    }
    
    
    
    func initSubviews() {
        self.addSubview(customSC)
        self.addSubview(hslView)
        self.addSubview(rgbView)
        customSC.selectedSegmentIndex = 0
        showView(0)
        customSC.addTarget(self, action: #selector(changeColor), for: .valueChanged)
        
        self.backgroundColor = UIColor(red: 245/255, green: 245/255, blue: 245/255, alpha: 1)
        
        
    }
    
    @objc func keyboardWillShow(_ notification: Notification) {
        if let keyboardFrame: NSValue = notification.userInfo?[UIResponder.keyboardFrameEndUserInfoKey] as? NSValue {
            let keyboardRectangle = keyboardFrame.cgRectValue
            let keyboardHeight = keyboardRectangle.height
            currentHexstringRGB = rgbhaxInput.text!
            currentHexstringHSL = hslhaxInput.text!
            
            if !Devices.isPad{
                let y = self.frame.origin.y - (Devices.Height - keyboardHeight) - 80
                
                if let a = self.superview, let b = a.superview, let c = b.superview,let d = c.superview{
                    d.transform = CGAffineTransform(translationX: 0, y: y)
                    
                }
            }
            
            
           
        }
    }
    
    @objc func keyboardWillHide(_ notification: Notification) {
        isHSLInputActive = false
        if !Devices.isPad{
            if let a = self.superview, let b = a.superview, let c = b.superview,let d = c.superview{
                d.transform = .identity
                
            }
        }
    }
    
    
    func setHSl(){
        
        
        let w = hslView.bounds.width - 100
        hSlider = UISlider(frame: CGRect(x: 30, y: 10, width: w, height: 30))
        let bgFrame =  CGRect(x: 30, y: 23, width: w, height: 4)
        let HSLBackground =  UIImageView(frame: bgFrame)
        HSLBackground.image = renderBitmap(size: bgFrame.size)
        HSLBackground.layer.cornerRadius = 2
        HSLBackground.clipsToBounds = true
        hslView.addSubview(HSLBackground)
        
        setSliderStyle(hSlider)
        hslView.addSubview(hSlider)
        hSlider.minimumValue = 0
        hSlider.maximumValue = 1
        hSlider.tag = 1
        hSlider.addTarget(self, action: #selector(sliderChangeHSL), for: .valueChanged)
        
      
        setSliderBackground(hSlider,colors: [UIColor.clear.cgColor] )
       
        
        let hLabel = UILabel(frame: CGRect(x: 0, y: 10, width: 20, height: 30))
        hslView.addSubview(hLabel)
        setLabel(hLabel, "H")
        
        hLabelView = UILabel(frame: CGRect(x: w + 40, y: 10, width: 60, height: 30))
        hslView.addSubview(hLabelView)
        setLabelView(hLabelView, "0")
        
        
        sSlider = UISlider(frame: CGRect(x: 30, y: 70, width: w, height: 30))
        setSliderStyle(sSlider)
        hslView.addSubview(sSlider)
        sSlider.minimumValue = 0
        sSlider.maximumValue = 1
        sSlider.tag = 2
        sSlider.addTarget(self, action: #selector(sliderChangeHSL), for: .valueChanged)
        setSliderBackground(sSlider,colors: UIColor.saturation )
        
        
        let sLabel = UILabel(frame: CGRect(x: 0, y: 70, width: 20, height: 30))
        hslView.addSubview(sLabel)
        setLabel(sLabel, "S")
        
        sLabelView = UILabel(frame: CGRect(x: w + 40, y: 70, width: 60, height: 30))
        hslView.addSubview(sLabelView)
        setLabelView(sLabelView, "0")
        
        
        lSlider = UISlider(frame: CGRect(x: 30, y: 130, width: w, height: 30))
        setSliderStyle(lSlider)
        hslView.addSubview(lSlider)
        lSlider.minimumValue = 0
        lSlider.maximumValue = 1
        lSlider.tag = 3
        lSlider.addTarget(self, action: #selector(sliderChangeHSL), for: .valueChanged)
        
        setSliderBackground(lSlider,colors: UIColor.lightness)
        
        
        let lLabel = UILabel(frame: CGRect(x: 0, y: 130, width: 20, height: 30))
        hslView.addSubview(lLabel)
        setLabel(lLabel, "L")
        
        lLabelView = UILabel(frame: CGRect(x: w + 40, y: 130, width: 60, height: 30))
        hslView.addSubview(lLabelView)
        setLabelView(lLabelView, "0")
        
        //------
        
        let haxTitle = UILabel(frame: CGRect(x: 0, y: 180, width: 100, height: 30))
        hslView.addSubview(haxTitle)
        haxTitle.textColor = .black
        haxTitle.text = "Hexadecimal"
        haxTitle.textAlignment = .left
        
        
        hslhaxInput = UITextField(frame: CGRect(x: w + 10 , y: 180, width: 90, height: 30))
        hslhaxInput.backgroundColor = .white
        hslhaxInput.textColor = .black
        hslhaxInput.text = "#FFFFFF"
        hslhaxInput.font = .systemFont(ofSize: 14)
        hslhaxInput.layer.cornerRadius = 4
        hslhaxInput.clipsToBounds = true
        hslhaxInput.textAlignment = .center
        hslhaxInput.maxLength = 7
        hslhaxInput.autocapitalizationType = .allCharacters
        hslView.addSubview(hslhaxInput)
        hslhaxInput.delegate = self
        addDoneButtonOnKeyboardHSL(hslhaxInput)
        
        
        
    }
    func setRGB(){
        
        // RGB - >R Slider
        let w = hslView.bounds.width - 100
        rSlider = UISlider(frame: CGRect(x: 30, y: 10, width: w, height: 30))
        setSliderStyle(rSlider)
        rgbView.addSubview(rSlider)
        rSlider.minimumValue = 0
        rSlider.maximumValue = 255
        rSlider.tag = 4
        rSlider.addTarget(self, action: #selector(sliderChangeRGB), for: .valueChanged)
        setSliderBackground(rSlider,colors: UIColor.RGB_R )
        
        
        let rLabel = UILabel(frame: CGRect(x: 0, y: 10, width: 20, height: 30))
        rgbView.addSubview(rLabel)
        setLabel(rLabel, "R")
        
        rLabelView = UILabel(frame: CGRect(x: w + 40, y: 10, width: 60, height: 30))
        rgbView.addSubview(rLabelView)
        setLabelView(rLabelView, "0")
        
        // RGB - >G Slider
        gSlider = UISlider(frame: CGRect(x: 30, y: 70, width: w, height: 30))
        setSliderStyle(gSlider)
        rgbView.addSubview(gSlider)
        gSlider.minimumValue = 0
        gSlider.maximumValue = 255
        gSlider.tag = 5
        gSlider.addTarget(self, action: #selector(sliderChangeRGB), for: .valueChanged)
        setSliderBackground(gSlider,colors: UIColor.RGB_G )
        
        
        let gLabel = UILabel(frame: CGRect(x: 0, y: 70, width: 20, height: 30))
        rgbView.addSubview(gLabel)
        setLabel(gLabel, "G")
        
        gLabelView = UILabel(frame: CGRect(x: w + 40, y: 70, width: 60, height: 30))
        rgbView.addSubview(gLabelView)
        setLabelView(gLabelView, "0")
        
        
        // RGB - >B Slider
        
        bSlider = UISlider(frame: CGRect(x: 30, y: 130, width: w, height: 30))
        setSliderStyle(bSlider)
        rgbView.addSubview(bSlider)
        bSlider.minimumValue = 0
        bSlider.maximumValue = 255
        bSlider.tag = 6
        bSlider.addTarget(self, action: #selector(sliderChangeRGB), for: .valueChanged)
        setSliderBackground(bSlider,colors: UIColor.RGB_B )
        
        
        let bLabel = UILabel(frame: CGRect(x: 0, y: 130, width: 20, height: 30))
        rgbView.addSubview(bLabel)
        setLabel(bLabel, "B")
        
        bLabelView = UILabel(frame: CGRect(x: w + 40, y: 130, width: 60, height: 30))
        rgbView.addSubview(bLabelView)
        setLabelView(bLabelView, "0")
        
        
        let haxTitle = UILabel(frame: CGRect(x: 0, y: 180, width: 100, height: 30))
        rgbView.addSubview(haxTitle)
        haxTitle.textColor = .black
        haxTitle.text = "Hexadecimal"
        haxTitle.textAlignment = .left
        
        
        rgbhaxInput = UITextField(frame: CGRect(x: w + 10 , y: 180, width: 90, height: 30))
        rgbhaxInput.backgroundColor = .white
        rgbhaxInput.textColor = .black
        rgbhaxInput.text = "#FFFFFF"
        rgbhaxInput.autocapitalizationType = .allCharacters
        rgbhaxInput.font = .systemFont(ofSize: 14)
        rgbhaxInput.maxLength = 7
        rgbhaxInput.layer.cornerRadius = 4
        rgbhaxInput.clipsToBounds = true
        rgbhaxInput.textAlignment = .center
        rgbView.addSubview(rgbhaxInput)
        rgbhaxInput.delegate = self
        addDoneButtonOnKeyboardRGB(rgbhaxInput)
        
        
        
        
        
    }
    
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        return true
    }
    
    func setLabel(_ view:UILabel, _ text:String){
        view.textColor = .black
        view.text = text
        view.textAlignment = .center
    }
    
    func setLabelView(_ view:UILabel, _ text:String){
        view.textColor = .black
        view.text = text
        view.backgroundColor = .white
        view.layer.cornerRadius = 4
        view.clipsToBounds = true
        view.font = .systemFont(ofSize: 12)
        view.textAlignment = .center
    }
    
    func setSliderStyle(_ view:UISlider){
        view.minimumTrackTintColor = UIColor(red: 174/255, green: 173/255, blue: 178/255, alpha: 1)
        view.maximumTrackTintColor = UIColor(red: 174/255, green: 173/255, blue: 178/255, alpha: 1)
        
        view.minimumTrackTintColor = .clear
        view.maximumTrackTintColor = .clear
        
        let thumbView = UIView(frame: CGRect(origin: .zero, size: CGSize(width: 16, height: 16)))
        thumbView.backgroundColor = UIColor(red: 22/255, green: 118/255, blue: 231/255, alpha: 1)
        thumbView.layer.cornerRadius = 8
        let thumbImage = thumbView.image()
        
        view.setThumbImage(thumbImage, for: .normal)
    }
    
    
    
    func setSliderBackground(_ view:UISlider, colors:[CGColor] = [UIColor.black.cgColor, UIColor.black.cgColor]){
        let gradientLayer = CAGradientLayer()
        gradientLayer.colors = colors
        //  gradientLayer.locations = [0.0, 1.0]
        gradientLayer.startPoint = CGPoint(x: 0.0, y: 1.0)
        gradientLayer.endPoint = CGPoint(x: 1.0, y: 1.0)
        gradientLayer.frame = CGRect(x: 0, y: 13, width: view.bounds.width, height: 4)
        gradientLayer.cornerRadius = 2
        view.layer.insertSublayer(gradientLayer, at:0)
    }
    
    
    
    @objc func sliderChangeRGB(sender: UISlider){
        updateRGBInput(sender)
    }
    
    @objc func sliderChangeHSL(sender: UISlider){
        updateHSLInput(sender)
        
    }
    
    
    func updateRGBInput(_ view:UISlider){
        let r = CGFloat(rSlider.value)
        let g = CGFloat(gSlider.value)
        let b = CGFloat(bSlider.value)
        let color = UIColor(red: r/255, green: g/255, blue: b/255, alpha: 1)
        let hsvColor = HSVColor(color: color, colorSpace: .sRGB)
        rgbhaxInput.text = hsvColor.rgbColor.hexString.uppercased()
        hslhaxInput.text = hsvColor.rgbColor.hexString.uppercased()
        delegate?.setRgbColor(color: hsvColor.uiColor)
        
        rLabelView.text = "\(Int(rSlider.value))"
        gLabelView.text = "\(Int(gSlider.value))"
        bLabelView.text = "\(Int(bSlider.value))"
        
        
        // Update HSL View
        
        let lightness = Float(max(hsvColor.rgbColor.red, max(hsvColor.rgbColor.green, hsvColor.rgbColor.blue)))/255
        hSlider.value = Float(hsvColor.hue)
        sSlider.value = Float(hsvColor.saturation)
        lSlider.value = lightness
        hLabelView.text = "\(String(format: "%.1f", hSlider.value * 360))'"
        sLabelView.text = "\(String(format: "%.1f", sSlider.value * 100))%"
        lLabelView.text = "\(String(format: "%.1f", lSlider.value * 100))%"
        
        
        
        
        
       
        
    }
    
    func updateHSLInput(_ view:UISlider){
        
        let h = CGFloat(hSlider.value)
        let s = CGFloat(sSlider.value)
        let l = CGFloat(lSlider.value)
        let color = UIColor(hue: h, saturation: s, lightness: l)
        let hsvColor = HSVColor(color: color, colorSpace: .sRGB)
        hslhaxInput.text = hsvColor.rgbColor.hexString.uppercased()
        rgbhaxInput.text = hsvColor.rgbColor.hexString.uppercased()
        delegate?.setRgbColor(color: hsvColor.uiColor)
        
        hLabelView.text = "\(String(format: "%.1f", hSlider.value * 360))'"
        sLabelView.text = "\(String(format: "%.1f", sSlider.value * 100))%"
        lLabelView.text = "\(String(format: "%.1f", lSlider.value * 100))%"
        
        // Update RGB View
        rSlider.value = Float(hsvColor.rgbColor.red)
        gSlider.value = Float(hsvColor.rgbColor.green)
        bSlider.value = Float(hsvColor.rgbColor.blue)
        rLabelView.text = "\(Int(rSlider.value))"
        gLabelView.text = "\(Int(gSlider.value))"
        bLabelView.text = "\(Int(bSlider.value))"
       
//        if view.tag == 3{
//            hSlider.value = Float(hsvColor.hue)
//            sSlider.value = Float(hsvColor.saturation)
//        }
        
        
        let lightness = Float(max(hsvColor.rgbColor.red, max(hsvColor.rgbColor.green, hsvColor.rgbColor.blue)))/255
//                print("\n")
//                print("--- h > \(hSlider.value) ----- \(hsvColor.hue)")
//                print("--- s > \(sSlider.value) ----- \(hsvColor.saturation)")
//                print("--- l > \(lSlider.value) ----- \(lightness)")
        
        
        
        
    }
    
    
    
    
    
    
    @objc func changeColor(sender: UISegmentedControl) {
        showView(sender.selectedSegmentIndex)
        
    }
    
    
    func showView(_ index:Int){
        if index == 0{
            hslView.isHidden = false
            rgbView.isHidden = true
        }else{
            hslView.isHidden = true
            rgbView.isHidden = false
        }
        
        
    }
    
    
}


extension RgbView {
    func updateView(_ color:UIColor){
       // print("---------->kkkkkk")
        
        
//        let r = CGFloat(rSlider.value)
//        let g = CGFloat(gSlider.value)
//        let b = CGFloat(bSlider.value)
//        let color = UIColor(red: r/255, green: g/255, blue: b/255, alpha: 1)
        let hsvColor = HSVColor(color: color, colorSpace: .sRGB)
        rgbhaxInput.text = hsvColor.rgbColor.hexString.uppercased()
        if !isHSLInputActive{
            hslhaxInput.text = hsvColor.rgbColor.hexString.uppercased()
        }
        
        delegate?.setRgbColor(color: hsvColor.uiColor)
        
       
        
        
        // Update HSL View
        
        let lightness = Float(max(hsvColor.rgbColor.red, max(hsvColor.rgbColor.green, hsvColor.rgbColor.blue)))/255
        hSlider.value = Float(hsvColor.hue)
        sSlider.value = Float(hsvColor.saturation)
        lSlider.value = lightness
        
        rSlider.value = Float(hsvColor.rgbColor.red)
        gSlider.value = Float(hsvColor.rgbColor.green)
        bSlider.value = Float(hsvColor.rgbColor.blue)
        
        
        
        rLabelView.text = "\(Int(rSlider.value))"
        gLabelView.text = "\(Int(gSlider.value))"
        bLabelView.text = "\(Int(bSlider.value))"
        
        hLabelView.text = "\(String(format: "%.1f", hSlider.value * 360))'"
        sLabelView.text = "\(String(format: "%.1f", sSlider.value * 100))%"
        lLabelView.text = "\(String(format: "%.1f", lSlider.value * 100))%"
        
        
        
    }
}






extension RgbView {

    func addDoneButtonOnKeyboardHSL(_ view:UITextField) {
       let keyboardToolbar = UIToolbar()
       keyboardToolbar.sizeToFit()
       let flexibleSpace = UIBarButtonItem(barButtonSystemItem: .flexibleSpace,
           target: nil, action: nil)
       let doneButton = UIBarButtonItem(barButtonSystemItem: .done,
           target: self, action: #selector(doneButtonActionHSL))
       keyboardToolbar.items = [flexibleSpace, doneButton]
        view.inputAccessoryView = keyboardToolbar
   }
    
    func addDoneButtonOnKeyboardRGB(_ view:UITextField) {
       let keyboardToolbar = UIToolbar()
       keyboardToolbar.sizeToFit()
       let flexibleSpace = UIBarButtonItem(barButtonSystemItem: .flexibleSpace,
           target: nil, action: nil)
       let doneButton = UIBarButtonItem(barButtonSystemItem: .done,
           target: self, action: #selector(doneButtonActionRGB))
       keyboardToolbar.items = [flexibleSpace, doneButton]
        view.inputAccessoryView = keyboardToolbar
   }
    
    
    @objc func doneButtonActionHSL(){
       
       if let text = hslhaxInput.text{
            if text.count == 7{
             
                if let color = colorIsValid(hexColor: text){
                    print("--->1")
                    isHSLInputActive = true
                    updateView(color)
                }else{
                    print("--->2")
                    hslhaxInput.text = currentHexstringHSL
                }
                
                
            }else{
               
                hslhaxInput.text = currentHexstringHSL
            }
           
       }else{
           hslhaxInput.text = currentHexstringHSL
       }
       
        
        hslhaxInput.resignFirstResponder()
    }
    
    @objc func doneButtonActionRGB(){
        if let text = rgbhaxInput.text{
            if text.count == 7{
                if let color = colorIsValid(hexColor: text){
                    updateView(color)
                }else{
                    rgbhaxInput.text = currentHexstringRGB
                }
                
                
            }else{
                rgbhaxInput.text = currentHexstringRGB
            }
           
        }else{
            rgbhaxInput.text = currentHexstringRGB
        }
        
        
        rgbhaxInput.resignFirstResponder()
        
    }
    
    
    func colorIsValid(hexColor:String)->UIColor?{
        if hexColor.isvalidColor(){
            let color =  hexColor.hexStringToUIColor()
             let hsvColor = HSVColor(color: color, colorSpace: .sRGB)
            print("---L")
            return color
            
        }else{
            print("---Lo")
            return nil
        }
        
        
       
    }
    
    
}


extension RgbView {
    
    func renderBitmap(size:CGSize)-> UIImage? {
        var data:[UInt8]?
          
           
           let width = UInt(size.width)
           let height = UInt(size.height)
           
           if  data == nil {
               data = [UInt8](repeating: UInt8(255), count: Int(width * height) * 4)
           }

           var p = 0.0
           var q = 0.0
           var t = 0.0

           var i = 0
           //_ = 255
           var double_v:Double = 0
           var double_s:Double = 0
           let widthRatio:Double = 360 / Double(size.width)
           var d = data!
           for hi in 0..<Int(size.width) {
               let double_h:Double = widthRatio * Double(hi) / 60
               let sector:Int = Int(floor(double_h))
               let f:Double = double_h - Double(sector)
               let f1:Double = 1.0 - f
               double_v = Double(1)
               double_s = Double(1)
               p = double_v * (1.0 - double_s) * 255
               q = double_v * (1.0 - double_s * f) * 255
               t = double_v * ( 1.0 - double_s  * f1) * 255
               let v255 = double_v * 255
               i = hi * 4
               switch(sector) {
               case 0:
                   d[i+1] = UInt8(v255)
                   d[i+2] = UInt8(t)
                   d[i+3] = UInt8(p)
               case 1:
                   d[i+1] = UInt8(q)
                   d[i+2] = UInt8(v255)
                   d[i+3] = UInt8(p)
               case 2:
                   d[i+1] = UInt8(p)
                   d[i+2] = UInt8(v255)
                   d[i+3] = UInt8(t)
               case 3:
                   d[i+1] = UInt8(p)
                   d[i+2] = UInt8(q)
                   d[i+3] = UInt8(v255)
               case 4:
                   d[i+1] = UInt8(t)
                   d[i+2] = UInt8(p)
                   d[i+3] = UInt8(v255)
               default:
                   d[i+1] = UInt8(v255)
                   d[i+2] = UInt8(p)
                   d[i+3] = UInt8(q)
               }
           }
           var sourcei = 0
           for v in 1..<Int(size.height) {
               for s in 0..<Int(size.width) {
                   sourcei = s * 4
                   i = (v * Int(width) * 4) + sourcei
                   d[i+1] = d[sourcei+1]
                   d[i+2] = d[sourcei+2]
                   d[i+3] = d[sourcei+3]
               }
           }
           let colorSpace = CGColorSpaceCreateDeviceRGB()
           let bitmapInfo = CGBitmapInfo(rawValue: CGImageAlphaInfo.premultipliedFirst.rawValue)

           let provider = CGDataProvider(data: Data(bytes: d, count: d.count * MemoryLayout<UInt8>.size) as CFData)
           let cgimg = CGImage(width: Int(width), height: Int(height), bitsPerComponent: 8, bitsPerPixel: 32, bytesPerRow: Int(width) * Int(MemoryLayout<UInt8>.size * 4),
               space: colorSpace, bitmapInfo: bitmapInfo, provider: provider!, decode: nil, shouldInterpolate: true, intent: CGColorRenderingIntent.defaultIntent)
           
           
           return UIImage(cgImage: cgimg!)
           
       }
}
