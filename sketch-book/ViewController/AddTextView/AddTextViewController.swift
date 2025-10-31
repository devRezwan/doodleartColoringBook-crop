//
//  AddTextViewController.swift
//  sketch-book
//
//  Created by Odyssey Apps on 11/15/22.
//

import Foundation
import UIKit
import AVKit


var globalFontSize : CGFloat = 30
var globalFont = UIFont(name: "Helvetica", size: globalFontSize)
var placeHolderText : String = "Add Text Here"
var keyboardHeight : CGFloat = 400{
    didSet{
        UserDefaults.standard.set(keyboardHeight, forKey: "keyboardHeight")
    }
}
var fontIndex_G = 0
var backgroundColorIndex_G = 0

enum TextType{
    case New,Edit
}

class AddTextViewController: UIViewController {
    var fontIndex = 0
    var backgroundColorIndex = 0
    var textAlpha:CGFloat = 1
    var blurSliderValue:Float = 3
    var X_SliderValue:Float = 0
    var Y_SliderValue:Float = 0
    
    var autocapitalizationType:UITextAutocapitalizationType = .words
    var isBold = false
    var isItalic = false
    var isUnderline = false
    var isStrikethrough = false
    
    
    
    
    @IBOutlet weak var textStyleButton:UIButton!
    @IBOutlet weak var textShadowButton:UIButton!
    
    @IBOutlet weak var fontView: UIView!
    @IBOutlet weak var textColorView: UIView!
    @IBOutlet weak var textBgColorView: UIView!
    @IBOutlet weak var textStyleView: UIView!
    @IBOutlet weak var textShadowView: UIView!
    
    @IBOutlet weak var fontCollectionView: UICollectionView!
    @IBOutlet weak var textColorCollectionView: UICollectionView!
    @IBOutlet weak var textBgColorCollectionView: UICollectionView!
    
    var isKeyboardActive = false
    var changeFont = false
    var newFontName = ""
    var cashLabel = UILabel()
    
    @IBOutlet weak var textView: UITextView! {
            didSet {
                _ = textView.layoutManager

            }
        }
    
    
    
    @IBOutlet weak var textBackgroundView: UIView!
    @IBOutlet weak var textSuperView: UIView!
    
    
    @IBOutlet weak var textViewBottomConstraint: NSLayoutConstraint!
    var textFonts = [String]()
    
    var delegate:AddTextViewDelegate?
  
     var textLabel: UILabel!
   
    
    
    //*******
    let selectionBorderWidth : CGFloat = 1
    let selectionRadius : CGFloat = 8
    
    var textAlphaLabel = UILabel()
    var textShadowBlurLabel = UILabel()
    var textShadowOffset_X_Label = UILabel()
    var textShadowOffset_Y_Label = UILabel()
    
    var textAlphaValueLabel = UILabel()
    var textShadowBlurValueLabel = UILabel()
    var textShadowOffset_X_ValueLabel = UILabel()
    var textShadowOffset_Y_ValueLabel = UILabel()
    
    
    var textAlphaSlider = UISlider()
    var textShadowBlurSlider = UISlider()
    var textShadowOffset_X_Slider = UISlider()
    var textShadowOffset_Y_Slider = UISlider()
    
    var testSlider1 = UISlider()
    var testSlider2 = UISlider()
    //---
    var textFormat_boldButton = UIButton()
    var textFormat_italicsButton = UIButton()
    var textFormat_underlineButton = UIButton()
    var textFormat_strikeThroughButton = UIButton()
    var textFormat_allCapsModeButton = UIButton()
    var textFormat_wordsCapModeButton = UIButton()
    var textFormat_allSmallModeButton = UIButton()
    var textFormat_leftAlignmentButton = UIButton()
    var textFormat_centerAlignementButton = UIButton()
    var textFormat_rightAlignmentButton = UIButton()
    var topSection = UIView()
    var bottomLeftSection = UIView()
    var bottomRightSection = UIView()
    
    
    
  
    var textType:TextType = .New
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        fontCollectionView.register(FontCell.self, forCellWithReuseIdentifier: "FontCell")
        textColorCollectionView.register(TextColorCell.self, forCellWithReuseIdentifier: "TextColorCell")
        textBgColorCollectionView.register(TextColorCell.self, forCellWithReuseIdentifier: "TextBgCell")
        
        textColorCollectionView.selectItem(at: IndexPath(row: 0, section: 0), animated: true, scrollPosition: .left)
        textBgColorCollectionView.selectItem(at: IndexPath(row: 0, section: 0), animated: true, scrollPosition: .left)
        
        if !isPurchase(){
           textStyleButton.setImage(UIImage(named: "text-style-lock"), for: .normal)
           textShadowButton.setImage(UIImage(named: "text-shadow-lock"), for: .normal)
        }
        
        
        NotificationCenter.default.addObserver(self, selector: #selector(successIap), name: Notification.Name("DidPurchased"), object: nil)
        
        NotificationCenter.default.addObserver(self, selector: #selector(openHomeView), name: Notification.Name("StartCrossView"), object: nil)
        
        
        textFonts = FontList()
        textFonts.swapAt(36, 0)
        
        
        
        
        fontView.isHidden = false
        textColorView.isHidden = true
        textBgColorView.isHidden = true
        textStyleView.isHidden = true
        textShadowView.isHidden = true
        textView.font = UIFont(name: "Helvetica", size: globalFontSize)
        textView.textColor = .black
        textView.autocorrectionType = .no
        textView.backgroundColor = .clear
        
        textView.delegate = self
        
        addDoneButtonOnKeyboard()
        
        DispatchQueue.main.asyncAfter(deadline: .now()+0.5) {
            self.textView.becomeFirstResponder()
            self.fitTextView(self.textView)
            
          
        }
        self.textBackgroundView.isHidden = true
        
        
        if textLabel != nil{
            textView.text = textLabel.text
            textBackgroundView.backgroundColor = textLabel.backgroundColor
            textView.textColor = textLabel.textColor
            textView.font = UIFont(name: textLabel.font.fontName, size: globalFontSize)
            newFontName = textFonts[fontIndex]
            textView.textAlignment = textLabel.textAlignment
            changeFont = true
            textView.alpha = textAlpha
            
            textAlpha = textAlpha_G
            blurSliderValue = blurSliderValue_G
            X_SliderValue = X_SliderValue_G
            Y_SliderValue = Y_SliderValue_G
            autocapitalizationType = autocapitalizationType_G
            isBold = isBold_G
            isItalic = isItalic_G
            isUnderline = isUnderline_G
            isStrikethrough = isStrikethrough_G
            fontIndex = fontIndex_G
            backgroundColorIndex = backgroundColorIndex_G
            TextColor.backgroundColorIndex = backgroundColorIndex
            DispatchQueue.main.asyncAfter(deadline: .now()+0.1) {
                print("font index -> \(self.fontIndex)")
                self.fontCollectionView.selectItem(at: IndexPath(row: self.fontIndex, section: 0), animated: false, scrollPosition: .left)
                let colorRow = DataAssets.TEXT_COLORS.firstIndex(of: self.textLabel.textColor) ?? 0
                
                
                self.textColorCollectionView.selectItem(at: IndexPath(row: colorRow, section: 0), animated: true, scrollPosition: .left)
                self.textBgColorCollectionView.selectItem(at: IndexPath(row: self.backgroundColorIndex, section: 0), animated: true, scrollPosition: .left)
                
            }
            
            
        }else{
            fontIndex_G = 0
            textAlpha_G = 1
            blurSliderValue_G = 3
            X_SliderValue_G = 0
            Y_SliderValue_G = 0
            newFontName = "Helvetica"
            autocapitalizationType_G = .words
            isBold_G = false
            isItalic_G = false
            isUnderline_G = false
            isStrikethrough_G = false
            backgroundColorIndex_G = 0
            TextColor.backgroundColorIndex = backgroundColorIndex_G
            DispatchQueue.main.asyncAfter(deadline: .now()+0.1) {
                self.fontCollectionView.selectItem(at: IndexPath(row: self.fontIndex, section: 0), animated: false, scrollPosition: .left)
                
            }
            
        }
        
      
        
        
        DispatchQueue.main.asyncAfter(deadline: .now()+0.2) {
            self.createViewsForFormatView()
            self.createViewsForShadowView()
            
            
            
        }
        
        setOpenHomeView()
        
        
    }
    
    
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        NotificationCenter.default.addObserver(self, selector:#selector(keyboardWillShowHandle(_:)), name: UIResponder.keyboardDidShowNotification, object: nil)
        NotificationCenter.default.addObserver(self, selector:#selector(keyboardWillHideHandle), name: UIResponder.keyboardWillHideNotification, object: nil)
        
    }
    
    
    @IBAction func backAction(_ sender: Any) {
        delegate!.setAddTextCancle()
        self.dismiss(animated: true)
        
    }
    
  
    
    
    
    @IBAction func doneAction(_ sender: Any) {
        
        if isKeyboardActive{
            doneButtonAction()
        }else{
            if let textImage = createTextImage(){
                print("------>View \(view.frame.size)")
                print("------>Image \(textImage.size)")
                
               delegate?.setAddTextImage(image: textImage, label: cashLabel, type: textType)
               
                
                fontIndex_G = fontIndex
                backgroundColorIndex_G  = backgroundColorIndex
                TextColor.backgroundColorIndex = backgroundColorIndex_G
                textAlpha_G = textAlpha
                blurSliderValue_G = blurSliderValue
                X_SliderValue_G = X_SliderValue
                Y_SliderValue_G = Y_SliderValue
                
                autocapitalizationType_G = autocapitalizationType
                isBold_G = isBold
                isItalic_G = isItalic
                isUnderline_G = isUnderline
                isStrikethrough_G = isStrikethrough
                
                
                self.dismiss(animated: true)
            }
        }
        
    }
    
    @IBAction func textViewSelectAction(_ sender: Any) {
        self.textView.becomeFirstResponder()
    }
    
    @IBAction func fontBtnAction(_ sender: Any) {
        fontView.isHidden = false
        textColorView.isHidden = true
        textBgColorView.isHidden = true
        textStyleView.isHidden = true
        textShadowView.isHidden = true
    }
    
    @IBAction func textColorBtnAction(_ sender: Any) {
        fontView.isHidden = true
        textColorView.isHidden = false
        textBgColorView.isHidden = true
        textStyleView.isHidden = true
        textShadowView.isHidden = true
    }
    
    
    @IBAction func textBgColorBtnAction(_ sender: Any) {
        fontView.isHidden = true
        textColorView.isHidden = true
        textBgColorView.isHidden = false
        textStyleView.isHidden = true
        textShadowView.isHidden = true
    }
    
    
    @IBAction func textStyleBtnAction(_ sender: Any) {
        fontView.isHidden = true
        textColorView.isHidden = true
        textBgColorView.isHidden = true
        textStyleView.isHidden = false
        textShadowView.isHidden = true
        if !isPurchase(){
            textStyleView.isUserInteractionEnabled = false
            textStyleView.alpha = 0.5
           openIAP()
        }
    }
    
    
    @IBAction func textShadowBtnAction(_ sender: Any) {
        fontView.isHidden = true
        textColorView.isHidden = true
        textBgColorView.isHidden = true
        textStyleView.isHidden = true
        textShadowView.isHidden = false
        
        if !isPurchase(){
            textShadowView.isUserInteractionEnabled = false
            textShadowView.alpha = 0.5
            openIAP()
        }
        
    }
    
    
    
    
}




extension  AddTextViewController: UICollectionViewDataSource, UICollectionViewDelegate, UICollectionViewDelegateFlowLayout{
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        if collectionView == fontCollectionView{
            return CGSize(width: 160, height: 70)
        }else if collectionView == textColorCollectionView{
            return CGSize(width: 53.25, height: 70)
        }else{
            return CGSize(width: 53.25, height: 70)
        }
        
        
        
    }
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        
        if collectionView == fontCollectionView{
            return  textFonts.count
        }else if collectionView == textColorCollectionView{
            return DataAssets.TEXT_COLORS.count
        }else{
            return DataAssets.TEXT_BACKGROUND_COLORS.count
        }
        
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        
        if collectionView == fontCollectionView{
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "FontCell", for: indexPath) as! FontCell
            //  cell.subviews.forEach { $0.removeFromSuperview() }
            
            cell.label.text = textFonts[indexPath.row]
            cell.label.font = UIFont(name: textFonts[indexPath.row], size: 20)
            
            
            if indexPath.row >= Limit.openFont && !isPurchase(){
                cell.lockImage.isHidden = false
            }else{
                cell.lockImage.isHidden = true
            }
            
            
            
            return cell
        }else if collectionView == textColorCollectionView{
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "TextColorCell", for: indexPath) as! TextColorCell
            
            let oColor = UIColor.init(red: 20/255, green: 20/255, blue: 20/255, alpha: 1)
            cell.backgroundColor = indexPath.row == 0 ? oColor : DataAssets.TEXT_COLORS[indexPath.row]
            
            if indexPath.row >= Limit.openTextColor && !isPurchase(){
                cell.lockImage.isHidden = false
            }else{
                cell.lockImage.isHidden = true
            }
            
            return cell
            
        }else{
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "TextBgCell", for: indexPath) as! TextColorCell
            
            if(indexPath.row == 0){
                cell.clearImage.isHidden = false
            }else{
                cell.clearImage.isHidden = true
                cell.backgroundColor =  DataAssets.TEXT_BACKGROUND_COLORS[indexPath.row]
                
            }
            
            if indexPath.row >= Limit.openTextBg && !isPurchase(){
                cell.lockImage.isHidden = false
            }else{
                cell.lockImage.isHidden = true
            }
            
            return cell
        }
        
        
        
        
        
        
        
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        if collectionView == fontCollectionView{
            
            if indexPath.row >= Limit.openFont && !isPurchase(){
                openIAP()
                self.fontCollectionView.selectItem(at: IndexPath(row: fontIndex, section: 0), animated: false, scrollPosition: .left)
            }else{
                changeFont = true
                fontIndex = indexPath.row
                newFontName = textFonts[indexPath.row]
                textView.font = UIFont(name: textFonts[indexPath.row], size: globalFontSize)
                
                if isBold{
                    textView.font = textView.font?.bold()
                    if isItalic{
                        textView.font = textView.font?.boldItalics()
                    }
                    
                }
                
                if isItalic{
                    textView.font = textView.font?.italic()
                    if isBold{
                        textView.font = textView.font?.boldItalics()
                    }
                   
                }
                
                fitTextView(textView)
            }
                
        }
        
        if collectionView == textColorCollectionView{
            if indexPath.row >= Limit.openTextColor && !isPurchase(){
                openIAP()
                let colorRow = DataAssets.TEXT_COLORS.firstIndex(of: self.textView.textColor!) ?? 0
                self.textColorCollectionView.selectItem(at: IndexPath(row: colorRow, section: 0), animated: true, scrollPosition: .left)
            }else{
                textView.textColor = DataAssets.TEXT_COLORS[indexPath.row]
            }
            
           
        }
        
        if collectionView == textBgColorCollectionView{
            if indexPath.row >= Limit.openTextBg && !isPurchase(){
                openIAP()
                DispatchQueue.main.async {
                  self.textBgColorCollectionView.selectItem(at: IndexPath(row: self.backgroundColorIndex, section: 0), animated: true, scrollPosition: .left)
                }
              
                
            }else{
                textBackgroundView.backgroundColor = DataAssets.TEXT_BACKGROUND_COLORS[indexPath.row]
                self.backgroundColorIndex = indexPath.row
            }
            
           
        }
    }
    
    
    
    func createTextImage()->UIImage?{
        
        if let newText = textView.text{
            if !newText.isEmpty{
                let title: NSString = NSString(string: newText)
                
                let fontSize:CGFloat = newText.count > 20 ? 100: 200
                
                var font = changeFont ? UIFont(name: newFontName, size: fontSize) : UIFont(name: "Helvetica", size: fontSize)
                
                
                
                if isBold{
                    font = textView.font?.bold(fontSize:fontSize)
                    if isItalic{
                        font = textView.font?.boldItalics(fontSize:fontSize)
                    }
                    
                }
                
                if isItalic{
                    font = textView.font?.italic(fontSize:fontSize)
                    if isBold{
                        font = textView.font?.boldItalics(fontSize:fontSize)
                    }
                    
                }
                
                
                
                
                
                
                let size = title.size(withAttributes: [NSAttributedString.Key.font: font])
                
                
                let view = UILabel(frame: CGRect(origin: .zero, size: size))
                view.font = font
                view.backgroundColor = .clear
                view.textColor = .black
                view.numberOfLines = 0
                view.textAlignment = .center
                view.text = newText
                view.textColor = textView.textColor
                view.textAlignment = textView.textAlignment
                view.alpha = textView.alpha
                view.layer.shadowOpacity = textView.layer.shadowOpacity
                view.layer.shadowRadius = textView.layer.shadowRadius*2
                view.layer.shadowColor = textView.layer.shadowColor
                view.layer.shadowOffset.width  = textView.layer.shadowOffset.width*2
                view.layer.shadowOffset.height = textView.layer.shadowOffset.height*2
                
                if isUnderline{
                    view.attributedText = view.attributedText!.addUnderline()
                }
                if isStrikethrough{
                    view.attributedText = view.attributedText!.addStrikeThrough()
                }
               
                
                cashLabel = view
                
                
                let padding:CGFloat = 10
                
                let paddingSize:CGSize = CGSize(
                    width: size.width + padding + padding,
                    height: size.height + padding + padding)
                let paddingView = UIView(frame: CGRect(origin: .zero, size: paddingSize))
                paddingView.backgroundColor = textBackgroundView.backgroundColor
                view.center = paddingView.center
                paddingView.addSubview(view)
                
                let newImage = paddingView.layer.makeSnapshot()
                cashLabel.backgroundColor = textBackgroundView.backgroundColor
                return newImage
            }else{
                return nil
            }
            
        }else{
            return nil
        }
        
        
    }
    
    
    
}



extension AddTextViewController{
    func addDoneButtonOnKeyboard(){
        let doneToolbar: UIToolbar = UIToolbar(frame: CGRect.init(x: 0, y: 0, width: UIScreen.main.bounds.width, height: 50))
        doneToolbar.barStyle = .default
        
        let flexibleSpace = UIBarButtonItem(barButtonSystemItem: .flexibleSpace,
            target: nil, action: nil)
        
        
        let doneButton = UIBarButtonItem(barButtonSystemItem: .done,
            target: self, action: #selector(doneButtonAction))
      
        
        doneToolbar.items = [flexibleSpace, doneButton]
        doneToolbar.sizeToFit()
        
        textView.inputAccessoryView = doneToolbar
    }
    @objc func doneButtonAction(){
        textView.resignFirstResponder()
    }
    
    
    @objc func keyboardWillShowHandle(_ note:NSNotification) {
        guard let keyboardRect = note.userInfo![UIResponder.keyboardFrameEndUserInfoKey] as? NSValue else { return }
        let kbFrame = keyboardRect.cgRectValue
        self.isKeyboardActive = true
        self.textBackgroundView.isHidden = false
        self.textViewBottomConstraint.constant = 10
        DispatchQueue.main.asyncAfter(deadline: .now()+0.1) {
            if let superView = self.textSuperView{
                let p =  superView.bounds.height - kbFrame.minY
                self.textViewBottomConstraint.constant = p + 40
            }
            
            self.view.layoutIfNeeded()
            self.fitTextView(self.textView)
        }
        
        
        
        
        
    }
    
    @objc func keyboardWillHideHandle() {
        
        self.isKeyboardActive = false
        self.textViewBottomConstraint.constant = 10
        view.layoutIfNeeded()
        fitTextView(textView)
    }
    
    

    
    
}

extension AddTextViewController:UITextViewDelegate {
    
    func textViewDidChange(_ textView: UITextView) {
       fitTextView(textView)
       
        
        
        
    }
    
    
    func fitTextView(_ textView:UITextView){
        if let superView = textSuperView{
            var newSize = textView.sizeThatFits(CGSize(width: CGFloat.greatestFiniteMagnitude, height: CGFloat.greatestFiniteMagnitude))
            
            
            
            let maxWidth =  superView.bounds.width
            let maxHeight =  superView.bounds.height
            var x = false
            if newSize.width > maxWidth{
                newSize = textView.sizeThatFits(CGSize(width: maxWidth, height: CGFloat.greatestFiniteMagnitude))
                x = true
            }else{
                x = false
            }
            
            
            let width  =  newSize.width >= maxWidth ? maxWidth :  newSize.width
            let height  = newSize.height  >= maxHeight ? maxHeight :  newSize.height
            
            textBackgroundView.frame.size.width = width
            textBackgroundView.frame.size.height = height
            
          
            
            if width < maxWidth{
                textBackgroundView.center.x = superView.center.x
                if x{
                   // textBackgroundView.frame.origin.x = 0
                }
               
            }else{
                textBackgroundView.frame.origin.x = 0
            }
            
            
            if newSize.height  > maxHeight{
                textBackgroundView.frame.origin.y = 0
            }else{
                textBackgroundView.center.y = superView.center.y
            }
            textView.frame = textBackgroundView.bounds
           
            refreshText()
        }
    }
    
   @objc func successIap(){
        if isPurchase(){
           textStyleButton.setImage(UIImage(named: "text-style"), for: .normal)
           textShadowButton.setImage(UIImage(named: "text-shadow"), for: .normal)
            textStyleView.isUserInteractionEnabled = true
            textStyleView.alpha = 1
            textShadowView.isUserInteractionEnabled = true
            textShadowView.alpha = 1
            
            fontCollectionView.reloadData()
            textColorCollectionView.reloadData()
            textBgColorCollectionView.reloadData()
           
            self.fontCollectionView.selectItem(at: IndexPath(row: self.fontIndex, section: 0), animated: false, scrollPosition: .left)
            let colorRow = DataAssets.TEXT_COLORS.firstIndex(of: self.textView.textColor!) ?? 0
            self.textColorCollectionView.selectItem(at: IndexPath(row: colorRow, section: 0), animated: false, scrollPosition: .left)
            self.textBgColorCollectionView.selectItem(at: IndexPath(row: self.backgroundColorIndex, section: 0), animated: false, scrollPosition: .left)
            
            
        }
    }
    
}




 protocol AddTextViewDelegate{
     func setAddTextImage(image:UIImage, label:UILabel, type:TextType)
     func setAddTextCancle()
   
    
}

