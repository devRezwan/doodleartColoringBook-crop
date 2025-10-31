//
//  ColorPaletteCell.swift
//  sketch-book
//
//  Created by Odyssey Apps on 12/20/22.
//

import UIKit

protocol ColorPaletteCellDeleagete {
    func setCellColor(color:UIColor)
    func setcustomColor(index:Int, colorIndex:Int)
    func deleteColorSet(palette: ColorSet)
    func editTitleColorSet(palette: ColorSet, title:String)
    func pinColorSet(palette: ColorSet!)
    func editScroll(indexPath:IndexPath)
    func openIAP()
}

class ColorPaletteCell: UICollectionViewCell {
    
    var palette: ColorSet!
    var colors = [String]()
    var colorIndexPath: IndexPath!
    var vc:UIViewController!
    
    @IBOutlet weak var titleTextField: UITextField!
    @IBOutlet weak var deleteButton: UIButton!
    @IBOutlet weak var pinButton: UIButton!
    
    var lockView:UIImageView = {
        let view = UIImageView(image: UIImage(named: "text-lock"))
        
        return view
    }()
    
    
    var collectionView:UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        layout.minimumLineSpacing = 0
        layout.minimumInteritemSpacing = 0
        layout.scrollDirection = .vertical
        let view  = UICollectionView(frame: .zero, collectionViewLayout: layout)
        view.showsHorizontalScrollIndicator = false
        view.showsVerticalScrollIndicator = false
        view.backgroundColor = .clear
        let nib = UINib(nibName: "ColorPaletteCellColor", bundle: nil)
        view.register(nib, forCellWithReuseIdentifier: "ColorPaletteCellColor")
        return view
    }()
    
    var lockAction:UIView = {
        let view  = UIView()
        view.backgroundColor = .clear
        return view
    }()
    
    
    var delagate:ColorPaletteCellDeleagete!
    
    
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
        self.layer.cornerRadius = 8
        self.clipsToBounds = true
        
        
        
        
        self.addSubview(collectionView)
        self.addSubview(lockView)
        self.addSubview(lockAction)
        collectionView.delegate   = self
        collectionView.dataSource = self
         
        
    }
    
    func updateView(){
        let w =  Int(self.bounds.width / 10)
        collectionView.frame = CGRect(x: 0, y: 50, width: w*10, height: w*3)
        lockAction.frame = CGRect(x: 0, y: 50, width: w*10, height: w*3)
        titleTextField.text = palette.title
        titleTextField.textColor = .black
        titleTextField.isEnabled = !palette.dafault
        titleTextField.isUserInteractionEnabled = true
       // titleTextField.maxLength = 25
        titleTextField.placeholder = "Untitled"
        titleTextField.placeholderColor = .darkGray
        titleTextField.delegate = self
        if Devices.isPad{
            titleTextField.font = .systemFont(ofSize: 17)
        }
        
        colors = palette.colors
        deleteButton.isHidden = palette.dafault
        collectionView.reloadData()
        
        if self.palette.pin{
            pinButton.setImage(UIImage(named: "palette-pin-on"), for: .normal)
        }else{
            pinButton.setImage(UIImage(named: "palette-pin-off"), for: .normal)
        }
        
        setTextFild()
        if !isPurchase(){
            let f = UILabel().getFrameWithAlreadySetTextAndFont(text: palette.title, font: titleTextField.font!)
            lockView.frame = CGRect(x: f.width + 15, y: titleTextField.frame.minY, width: titleTextField.frame.height, height: titleTextField.frame.height)
        }
        
       
         
    }
    
   
    
    
    @IBAction func deleteAction(_ sender: UIButton) {
        Alert.deleteColorSet(vc: vc) {
            self.delagate.deleteColorSet(palette: self.palette)
        }
        
    }
    @IBAction func pinButtonAction(_ sender: UIButton) {
        
     
       if self.palette.pin{
           print("---->1")
           if self.palette.recent{
               UserDefaults.standard.set(false, forKey: "RecentPin_Pin")
           }
           
           DataAssets.getDefaultColor().forEach{ colorSet  in
               UserDefaults.standard.set(false, forKey: "\(colorSet.title)_Pin")
           }
           
            delagate.pinColorSet(palette: nil)
        }else{
           
            UserDefaults.standard.set(self.palette.recent, forKey: "RecentPin_Pin")
           
            
            DataAssets.getDefaultColor().forEach{ colorSet  in
                if colorSet.title == self.palette.title{
                    UserDefaults.standard.set(true, forKey: "\(colorSet.title)_Pin")
                }else{
                    UserDefaults.standard.set(false, forKey: "\(colorSet.title)_Pin")
                }
               
            }
            DispatchQueue.main.asyncAfter(deadline: .now()+0.1) {
                self.delagate.pinColorSet(palette: self.palette)
            }
            
        }
        
        
        
    }
    
    
    
}







extension ColorPaletteCell :UICollectionViewDelegateFlowLayout,UICollectionViewDataSource,UICollectionViewDelegate{
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return colors.count
    }
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let w =  self.bounds.width / 10
        
        return CGSize(width: w, height: w)
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView
            .dequeueReusableCell(withReuseIdentifier: "ColorPaletteCellColor", for:indexPath) as! ColorPaletteCellColor
        DispatchQueue.main.async {
            let color = self.colors[indexPath.row]
            if color.isEmpty{
                cell.backgroundColor = UIColor.white
            }else{
                cell.backgroundColor = color.hexStringToUIColor()
            }
            
        }
        
        return cell
    }
    
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        DispatchQueue.main.async {
            let color = self.colors[indexPath.row]
            
            if self.palette.dafault{
                self.delagate.setCellColor(color: color.hexStringToUIColor())
            }else{
                let selectColor = SelectColor.color
                let exColor  = self.colors.filter{$0 == selectColor.hexString()}
                
                if(color.isEmpty ){
                    
                    if (exColor.count > 0 ){
                        Alert.message(vc: self.vc, message: "This color is already exist.")
                        
                    }else{
                        self.delagate.setcustomColor(index: self.colorIndexPath.row, colorIndex:indexPath.row)
                    }
                   
                }else{
                    self.delagate.setCellColor(color: color.hexStringToUIColor())
                }
            }
            
            
            
        }
        
    }
    
}


extension ColorPaletteCell: UITextFieldDelegate{
    
    
    func setTextFild(){
        let doubleTapGesture = UITapGestureRecognizer(target: self, action: #selector(didDoubleTap))
        doubleTapGesture.numberOfTapsRequired = 2
        titleTextField.addGestureRecognizer(doubleTapGesture)
        
        let singleTapGesture = UITapGestureRecognizer(target: self, action: #selector(didSingleTap))
        singleTapGesture.numberOfTapsRequired = 1
        titleTextField.addGestureRecognizer(singleTapGesture)
        
        addDoneButtonOnTitleTextField(titleTextField)
        
        
        
    }
    
    
    
    @objc func didSingleTap(){}
    
    @objc func didDoubleTap() {
        print("Did Double Tap")
        self.delagate.editScroll(indexPath: self.colorIndexPath)
        titleTextField.becomeFirstResponder()
    }
    
    
    func addDoneButtonOnTitleTextField(_ view:UITextField) {
       let keyboardToolbar = UIToolbar()
       keyboardToolbar.sizeToFit()
       let flexibleSpace = UIBarButtonItem(barButtonSystemItem: .flexibleSpace,
           target: nil, action: nil)
       let doneButton = UIBarButtonItem(barButtonSystemItem: .done,
           target: self, action: #selector(doneButtonActionHSL))
       keyboardToolbar.items = [flexibleSpace, doneButton]
        view.inputAccessoryView = keyboardToolbar
   }
    
    @objc func doneButtonActionHSL(){
        titleTextField.resignFirstResponder()
        let title = titleTextField.text ?? ""
        self.delagate.editTitleColorSet(palette:  self.palette, title: title)
        
        
    }
    
}
