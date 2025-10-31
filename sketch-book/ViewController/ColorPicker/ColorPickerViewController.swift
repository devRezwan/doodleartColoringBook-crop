//
//  ColorPickerViewController.swift
//  sketch-book
//
//  Created by Odyssey Apps on 12/11/22.
//

import UIKit


struct SelectButton{
    var button:UIButton
    var selectImage:String
    var deselectImage:String
}
protocol ColorPickerViewDelegate{
    func changeColorPickerColor(color:UIColor)
    func colorPickerbackAction()
    
    
}

class ColorPickerViewController: UIViewController {
    
    @IBOutlet weak var mainView: UIView!
    
    @IBOutlet weak var select1: UIButton!
    @IBOutlet weak var select2: UIButton!
    @IBOutlet weak var select3: UIButton!
    @IBOutlet weak var select4: UIButton!
    
    @IBOutlet weak var addColorPalletteButton: UIButton!
    @IBOutlet weak var pinButton: UIButton!
    
    @IBOutlet weak var backButton: UIButton!
    
    @IBOutlet weak var helpButton: UIButton!
    
    @IBOutlet weak var colorStackView: UIStackView!
    
    var buttonList = [SelectButton]()
    
    @IBOutlet weak var colorMainView: UIView!
    var changeColor = false
    var changeColor1 = 0
    
    
    var colorView1:UIView = {
        let pading = Devices.isPad ? 393.0 :  Devices.Height
        
        let h = pading - 100 - Devices.bottomSafeArea
        let w = pading - 20 - Devices.bottomSafeArea
        let frame = CGRect(x: 0, y: 0, width: w, height: h)
        let view = UIView(frame: frame)
        //view.backgroundColor = .red
        return view
        
    }()
    var colorView2:UIView = {
        let pading = Devices.isPad ? 393.0 :  Devices.Height
        let h = pading - 100 - Devices.bottomSafeArea
        let w = pading - 20 - Devices.bottomSafeArea
        let frame = CGRect(x: 0, y: 0, width: w, height: h)
        let view = UIView(frame: frame)
        // view.backgroundColor = .green
        
        return view
        
    }()
    
    var colorView3:UIView = {
        let pading = Devices.isPad ? 393.0 :  Devices.Height
        let h = pading - 100 - Devices.bottomSafeArea
        let w = pading - 20 - Devices.bottomSafeArea
        let frame = CGRect(x: 0, y: 0, width: w, height: h)
        let view = UIView(frame: frame)
        // view.backgroundColor = .blue
        
        return view
        
    }()
    
    var colorView4:UIView = {
        let pading = Devices.isPad ? 393.0 :  Devices.Height
        let h = pading - 100 - Devices.bottomSafeArea
        let w = pading - 20 - Devices.bottomSafeArea
        let frame = CGRect(x: 0, y: 0, width: w, height: h)
        let view = UIView(frame: frame)
        //view.backgroundColor = .gray
        
        return view
        
    }()
    
    var pikko:Pikko!
    

    
    
    var colorWell: ColorWell = {
        let view =  ColorWell()
        return view
        
    }()
    
    var colorPicker2: ColorPicker2 = {
        let view =  ColorPicker2()
        return view
        
    }()
     
    var huePicker: HuePicker = {
        let view =  HuePicker()
        return view
    }()
    
    var pickerController:ColorPickerController2?
    
    
    
    
    
    
    var rgbView : RgbView!
    var colorPaletteView : ColorPaletteView!
    
    
    
    var delagete:ColorPickerViewDelegate?
    
    @IBOutlet weak var oldColorView: UIView!
    @IBOutlet weak var newColorView: UIView!
    
    

    @IBOutlet weak var topConstraint: NSLayoutConstraint!
    
    var currentColor:UIColor = .white
    var padTransform :CGAffineTransform!
    
    var colorViewList = [UIView]()
    @IBOutlet weak var safeBottomView: UIView!
    
    
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        InitUI()
        
        
        if !UserDefaults.standard.bool(forKey: "ColorPickerHelp"){
            openHelp()
        }
        setOpenHomeView()
        
        
        NotificationCenter.default.addObserver(self, selector:#selector(dismissOnBackground),name: UIApplication.didEnterBackgroundNotification, object: nil)
    }
    
    
   
    
    @objc func dismissOnBackground(){
        Devices.openColorPicker = false
        delagete?.colorPickerbackAction()
        self.dismiss(animated: false)
        
    }
    
    
    
    
    func InitUI(){
        // mainView.shadoW()
        //safeBottomView.shadoW()
        
       
        
        
       if Devices.isPad{
           topConstraint.isActive = false
           
           
//            colorStackView.transform =  CGAffineTransform(scaleX: 1.33, y: 1.33)
//                .concatenating(CGAffineTransform(translationX: -20, y: 10))
//            select1.transform =  CGAffineTransform(scaleX: 1.33, y: 1.33)
//            select2.transform =  CGAffineTransform(scaleX: 1.33, y: 1.33)
//            select3.transform =  CGAffineTransform(scaleX: 1.33, y: 1.33)
//            select4.transform =  CGAffineTransform(scaleX: 1.33, y: 1.33)
//
//
//            backButton.transform =  CGAffineTransform(scaleX: 1.33, y: 1.33)
//                .concatenating(CGAffineTransform(translationX: 10, y: 10))
//
//
//            helpButton.transform =  CGAffineTransform(scaleX: 1.33, y: 1.33)
//                .concatenating(CGAffineTransform(translationX: 20, y: 10))
//
//            pinButton.transform =  CGAffineTransform(scaleX: 1.33, y: 1.33)
//                .concatenating(CGAffineTransform(translationX: 30, y: 10))
//
//
//            addColorPalletteButton.transform =  CGAffineTransform(scaleX: 1.33, y: 1.33)
//                .concatenating(CGAffineTransform(translationX: 40, y: 10))
//
//
//
//            let t = (Devices.Height - Devices.bottomSafeArea) / 6
//            let s:CGFloat =  (1/3)*2
//
//             padTransform  = CGAffineTransform(scaleX: s, y: s).concatenating(CGAffineTransform(translationX: t, y: t))
//            self.mainView.transform = padTransform
//
//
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
//
//
       }
        
        oldColorView.backgroundColor = currentColor
        newColorView.backgroundColor = currentColor
        
        buttonList = [
            SelectButton(button: select1, selectImage: "color-picker-1-select", deselectImage: "color-picker-1"),
            SelectButton(button: select2, selectImage: "color-picker-2-select", deselectImage: "color-picker-2"),
            SelectButton(button: select3, selectImage: "color-picker-3-select", deselectImage: "color-picker-3"),
            SelectButton(button: select4, selectImage: "color-picker-4-select", deselectImage: "color-picker-4"),
        ]
        
        colorViewList = [colorView1,colorView2,colorView3,colorView4]
        colorViewList.forEach { v in
            v.isHidden = true
            colorMainView.addSubview(v)
        }
        
        colorButtonSelect(select1)
        colorViewSelect(colorView1)
        setColorView1()
        setColorView2()
        setColorView3()
        setColorView4()
        
        addColorPalletteButton.isHidden = true
        pinButton.isHidden = true
        
        
        NotificationCenter.default.addObserver(self, selector: #selector(successIap), name: Notification.Name("DidPurchased"), object: nil)
        
        
        
    }
    
    @objc func keyboardWillShow(_ notification: Notification) {
          if let keyboardFrame: NSValue = notification.userInfo?[UIResponder.keyboardFrameEndUserInfoKey] as? NSValue {
              let keyboardRectangle = keyboardFrame.cgRectValue
              let keyboardHeight = keyboardRectangle.height


              let t = (Devices.Height - Devices.bottomSafeArea) - 393
             
              
              self.mainView.transform = CGAffineTransform(translationX: 0, y: -t)
            
        
              
             
          }
      }
      
      @objc func keyboardWillHide(_ notification: Notification) {
          //print(" --> Hide")
          self.mainView.transform = .identity
      }
    
    
    
    
    
    
    @objc func successIap(){
        colorPaletteView.collectionView.reloadData()
    }
    
    
    @IBAction func pinButtonAction(_ sender: UIButton) {
        colorPaletteView.pinAction()
        
        
    }
    
    
    @IBAction func addcolorPalletteAction(_ sender: UIButton) {
        if isPurchase(){
            Db.addNewColorSet()
            colorPaletteView.addNewColorPalette()
        }else{
            openIAP()
        }
        
        
    }
    
    
    @IBAction func helpAction(_ sender: Any) {
        openHelp()
    }
    
    
    
    @IBAction func backViewAction(_ sender: Any) {
        Devices.openColorPicker = false
        if changeColor{
            delagete?.changeColorPickerColor(color: newColorView.backgroundColor!)
        }
        delagete?.colorPickerbackAction()
        dismiss(animated: true)
    }
    @IBAction func backAction(_ sender: Any) {
        Devices.openColorPicker = false
        if changeColor{
            delagete?.changeColorPickerColor(color: newColorView.backgroundColor!)
        }
        delagete?.colorPickerbackAction()
        dismiss(animated: true)
    }
    
    
    @IBAction func setOldColor(_ sender: Any) {
        Devices.openColorPicker = false
        delagete?.changeColorPickerColor(color: oldColorView.backgroundColor!)
        delagete?.colorPickerbackAction()
        dismiss(animated: true)
    }
    
    @IBAction func selectAction1(_ sender: UIButton) {
        colorButtonSelect(sender)
        colorViewSelect(colorView1)
        changeColor1 = 0
        pikko.setColor(newColorView.backgroundColor!)
        addColorPalletteButton.isHidden = true
        pinButton.isHidden = true
        colorStackView.isHidden = false
    }
    @IBAction func selectAction2(_ sender: UIButton) {
        colorButtonSelect(sender)
        colorViewSelect(colorView2)
        addColorPalletteButton.isHidden = true
        pinButton.isHidden = true
        colorStackView.isHidden = false
        pickerController?.color = self.newColorView.backgroundColor
    }
    
    @IBAction func selectAction3(_ sender: UIButton) {
        colorButtonSelect(sender)
        colorViewSelect(colorView3)
        rgbView.updateView(newColorView.backgroundColor!)
        addColorPalletteButton.isHidden = true
        pinButton.isHidden = true
        colorStackView.isHidden = false
    }
    
    @IBAction func selectAction4(_ sender: UIButton) {
        colorButtonSelect(sender)
        colorViewSelect(colorView4)
        addColorPalletteButton.isHidden = false
        pinButton.isHidden = false
       // colorStackView.isHidden = true
        colorPaletteView.vc = self
        SelectColor.color = newColorView.backgroundColor!
        colorPaletteView.pinButtonRefresh()
    }
    
    func openHelp(){
        DispatchQueue.main.async {
            UserDefaults.standard.set(true, forKey: "ColorPickerHelp")
            let vc = ColorPickerHelp()
            vc.modalPresentationStyle = .overFullScreen
            self.present(vc, animated: true, completion: nil)
        }
    }
    
    
}



extension ColorPickerViewController:PikkoDelegate{
    
    func setColorView1(){
        
        let w:CGFloat = colorView1.bounds.width
        let h:CGFloat = colorView1.bounds.height
        
        let dimension  = min(w, h)
        pikko = Pikko(dimension: Int(dimension), setToColor: currentColor)
        pikko.center.x = colorView1.center.x
        pikko.center.y = colorView1.center.y
        
        pikko.delegate = self
        colorView1.addSubview(pikko)

        
        
    }
    
    func writeBackColor(color: UIColor) {
      
        if changeColor1>2{
            newColorView.backgroundColor = color
            changeColor = true
        }
      
        changeColor1 += 1
    }
    
    
    func colorButtonSelect(_ select:UIButton){
        buttonList.forEach { btn in
            let image = (select == btn.button) ?  btn.selectImage :  btn.deselectImage
            btn.button.setImage(UIImage(named: image), for: .normal)
        }
        
    }
    
    
    func colorViewSelect(_ select:UIView){
        colorViewList.forEach { $0.isHidden = ($0 != select)}
        
    }
    
    
    
    
}


extension ColorPickerViewController{
    func  setColorView2(){
        
        let w:CGFloat = colorView2.bounds.width
        let h:CGFloat =  colorView2.bounds.height
        
        let x:CGFloat =  0
        let y:CGFloat =  0
        let frame = CGRect(x: x,
                           y: y,
                           width: w,
                           height: h - 50)
        colorPicker2.frame = frame
        
        
        colorView2.addSubview(colorPicker2)
        let degrees : Double = -180; //the value in degrees
        let flipping = CGAffineTransform(scaleX: -1, y: 1)
        let rotating = CGAffineTransform(rotationAngle: (degrees * .pi / 180.0))
        colorPicker2.transform = flipping.concatenating(rotating)
        
        
        let topPading:CGFloat =  10
        
        let frame2 = CGRect(x: x,
                            y: frame.maxY + topPading,
                            width: w,
                            height:  20)
        huePicker.frame = frame2
        huePicker.clipsToBounds = false
        colorView2.addSubview(huePicker)
        huePicker.addTarget(self, action: #selector(huePickerSlider), for: .valueChanged)
        pickerController = ColorPickerController2(svPickerView: colorPicker2, huePickerView: huePicker, colorWell: colorWell)

       pickerController?.color = self.newColorView.backgroundColor
        
        
        pickerController?.onColorChange = {(color, finished) in
            self.newColorView.backgroundColor = color
            self.changeColor = true
            
        }
        
       
        
        
    }
    
    @objc func huePickerSlider(sender: UISlider){
       huePicker.onHueChange?(CGFloat(sender.value), true)
        
    }
    
     
    
}

extension ColorPickerViewController:RgbViewDeleagete{
    func setRgbColor(color: UIColor) {
        self.newColorView.backgroundColor = color
        self.changeColor = true
    }
    
    func  setColorView3(){
        
        let h = colorView3.bounds.height - 10
        
        let w:CGFloat =  colorView3.bounds.width
        let y:CGFloat = (colorView3.bounds.height - h)/2
        let x:CGFloat =  0
        
        let frame = CGRect(x: x,
                           y: y,
                           width: w,
                           height: h)
        
        rgbView =  RgbView(frame: frame)
        rgbView.delegate = self
        
        colorView3.addSubview(rgbView)
        
    }
    
}
extension ColorPickerViewController:ColorPaletteViewDeleagete{
    func setPaletteColor(color: UIColor) {
        self.newColorView.backgroundColor = color
        self.changeColor = true
        SelectColor.color = color
    }
    
    
}





extension ColorPickerViewController{
    
    
    func  setColorView4(){
        
        let frame = CGRect(x: 0,
                           y: 0,
                           width: colorView3.bounds.width,
                           height: colorView3.bounds.height - 10)
        
        colorPaletteView =  ColorPaletteView(frame: frame)
        colorPaletteView.delegate = self
        colorView4.addSubview(colorPaletteView)
        
    }
    
}
