//
//  BrushViewController.swift
//  sketch-book
//
//  Created by Rezwan on 3/27/24.
//

import UIKit
import AVKit

typealias SelectBrush = (brush:Int, texture:Int)

class BrushViewController: UIViewController {
    var delegate:BrushViewControllerDelegate?
    
    @IBOutlet weak var mainbackground: UIView!
    @IBOutlet weak var dismissBackground: UIView!
    
    
    @IBOutlet weak var sizelabel: UILabel!
    @IBOutlet weak var opacitylabel: UILabel!
    
    @IBOutlet weak var sizeUISlider: UISlider!
    @IBOutlet weak var opacityUISlider: UISlider!
    
    @IBOutlet weak var shapeCollectionView: UICollectionView!
    @IBOutlet weak var textureCollectionView: UICollectionView!
    
    @IBOutlet weak var selectImage: UIImageView!
    var brush:BrushShape = brushList[0]
    
    var selectItem:SelectBrush = (brush:0, texture:0)
    
    var lineColor:UIColor = .black
    var clorActive:Bool = true
    
    
    @IBOutlet weak var selectImageWidth: NSLayoutConstraint!
    @IBOutlet weak var selectImageHeight: NSLayoutConstraint!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        mainbackground.layer.cornerRadius = 10
        shapeCollectionView.layer.cornerRadius = 6
        textureCollectionView.layer.cornerRadius = 6
        selectImage.layer.cornerRadius = 21
        selectImage.clipsToBounds = true
        
        dismissBackground.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(dismissAction)))
        
        
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .horizontal
        
        let layout2 = UICollectionViewFlowLayout()
        layout2.scrollDirection = .horizontal
        self.shapeCollectionView.collectionViewLayout = layout
        self.textureCollectionView.collectionViewLayout = layout2
        self.shapeCollectionView.contentInset = .init(top: 0, left: 10, bottom: 0, right: 10)
        self.textureCollectionView.contentInset = .init(top: 0, left: 10, bottom: 0, right: 10)
        
        let nib = UINib(nibName: "BrushCell", bundle: nil)
        self.shapeCollectionView.register(nib, forCellWithReuseIdentifier: "BrushCell")
        self.textureCollectionView.register(nib, forCellWithReuseIdentifier: "BrushCell")
        
        self.shapeCollectionView.selectItem(at: IndexPath(item: selectItem.brush, section: 0), animated: false, scrollPosition: .right)
        self.textureCollectionView.selectItem(at: IndexPath(item: selectItem.texture, section: 0), animated: false, scrollPosition: .centeredHorizontally)
        
        DispatchQueue.main.async{
            self.crateImage()
        }
        setSize2()
        setOpacity2()
        
        
        
        
    }
//    func setSize(){
//        sizeUISlider.minimumValue = brush.setting.minSize
//        sizeUISlider.maximumValue = brush.setting.maxSize
//        let minRange = sizeUISlider.minimumValue
//        let maxRange = sizeUISlider.maximumValue
//        let value = brush.setting.size
//        
//        let percentage = Double(value - minRange) / Double(maxRange - minRange) * 100
//        if Int(percentage) == 0{
//            sizelabel.text = "\(1)%"
//        }else{
//            sizelabel.text = "\(Int(percentage))%"
//        }
//        
//        sizeUISlider.value = brush.setting.size
//        if brush.setting.dynamicDistanceActive{
//            let distance = sizeUISlider.value / sizeUISlider.maximumValue
//            if brush.setting.distance >= 1 {
//                brush.setting.distance = brush.setting.distance_ * distance
//                
//            }
//        }
//        
//        refreeSelectImage()
//      //  print("The value", value, "is", percentage, "% of the range between", minRange, "and", maxRange)
//        
//        
//    }
    
    func setSize2(){
     //  print("\(#function)")
        sizeUISlider.minimumValue = brush.setting.texture.minSize
        sizeUISlider.maximumValue = brush.setting.texture.maxSize
        let minRange = sizeUISlider.minimumValue
        let maxRange = sizeUISlider.maximumValue
        let value = brush.setting.texture.size
        
        let percentage = Double(value - minRange) / Double(maxRange - minRange) * 100
        if Int(percentage) == 0{
            sizelabel.text = "\(1)%"
        }else{
            sizelabel.text = "\(Int(percentage))%"
        }
        
        sizeUISlider.value = brush.setting.texture.size
        if brush.setting.dynamicDistanceActive{
            let distance = sizeUISlider.value / sizeUISlider.maximumValue
            if brush.setting.distance >= 1 {
                brush.setting.distance = brush.setting.distance_ * distance
                
            }
        }
        
      //  refreeSelectImage()
      //  print("The value", value, "is", percentage, "% of the range between", minRange, "and", maxRange)
        
        
    }
    
    func refreeSelectImage(){
        selectImageWidth.constant = CGFloat(brush.setting.texture.size)
        selectImageHeight.constant = CGFloat(brush.setting.texture.size)
        selectImage.layer.cornerRadius = CGFloat(brush.setting.texture.size/2)
        selectImage.clipsToBounds = true
    }
    
    
    
    
//    func setOpacity(){
//        self.selectImage.alpha = CGFloat(self.brush.setting.opacity)
//        let p = Int(100*self.brush.setting.opacity)
//        self.opacitylabel.text = "\(p)%"
//        self.opacityUISlider.value = self.brush.setting.opacity
//       
//    
//    }
    
    func setOpacity2(){
       // print("\(#function) \(brush.setting.texture)")
        opacityUISlider.minimumValue = brush.setting.texture.minOpacity
        opacityUISlider.maximumValue = brush.setting.texture.maxOpacity
        brush.setting.opacity = self.brush.setting.opacity
        self.selectImage.alpha = CGFloat(self.brush.setting.texture.opacity)
//        let p = Int(100*self.brush.setting.texture.opacity)
//        self.opacitylabel.text = "\(p)%"
        
        
        let minRange = opacityUISlider.minimumValue
        let maxRange = opacityUISlider.maximumValue
        let value = brush.setting.texture.opacity
        
        let percentage = Double(value - minRange) / Double(maxRange - minRange) * 100
        if Int(percentage) == 0{
            opacitylabel.text = "\(1)%"
        }else{
            opacitylabel.text = "\(Int(percentage))%"
        }
        
        
        self.opacityUISlider.value = self.brush.setting.texture.opacity
    }
    
    @objc func dismissAction(){
        if clorActive{
            if let image = self.brush.image{
                if let newImage =  image.maskWithColor(color: lineColor){
                    self.brush.image = newImage
                    print("--->> \(newImage.size)")
                }
                
            }
        }
        
        delegate?.updateBrush(brush: self.brush, position: selectItem)
        dismiss(animated: true)
    }
    
    
    @IBAction func opacityChange(_ sender: UISlider) {
//        selectImage.alpha = CGFloat(sender.value)
//        brush.setting.opacity = sender.value
//        let p = Int(100*sender.value)
//        opacitylabel.text = "\(p)%"
        
        
        
        selectImage.alpha = CGFloat(sender.value)
        brush.setting.texture.opacity = sender.value
        brush.setting.opacity = sender.value
//        let p = Int(100*sender.value)
//        opacitylabel.text = "\(p)%"
        
        
        let minRange = sender.minimumValue
        let maxRange = sender.maximumValue
        let value = sender.value
        
        let percentage = Double(value - minRange) / Double(maxRange - minRange) * 100
        if Int(percentage) == 0{
            opacitylabel.text = "\(1)%"
        }else{
            opacitylabel.text = "\(Int(percentage))%"
        }
        
        print("--->opacitymax \(maxRange)")
        print("--->opacityMin \(minRange)")
        print("--->opacity \(sender.value)")
        
        
        
    }
    
    @IBAction func sizeChange(_ sender: UISlider) {
       // print(sender.value)
        if  brush.setting.dynamicDistanceActive{
            let distance = sender.value / sizeUISlider.maximumValue
            if brush.setting.distance >= 1 {
                brush.setting.distance = brush.setting.distance_ * distance
                
            }
        }
        
        let minRange = sizeUISlider.minimumValue
        let maxRange = sizeUISlider.maximumValue
        let value = sender.value
        
        let percentage = Double(value - minRange) / Double(maxRange - minRange) * 100
        if Int(percentage) == 0{
            sizelabel.text = "\(1)%"
        }else{
            sizelabel.text = "\(Int(percentage))%"
        }
      
        brush.setting.size = sender.value
        brush.setting.texture.size = sender.value
        refreeSelectImage()
      
    }
    
    
    
}



extension BrushViewController:UICollectionViewDelegate,UICollectionViewDataSource, UICollectionViewDelegateFlowLayout{
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        if textureCollectionView == collectionView{
            return textureList.count
        }else{
            return brushList.count
        }
        
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView
            .dequeueReusableCell(withReuseIdentifier: "BrushCell", for:indexPath) as! BrushCell
        if textureCollectionView == collectionView{
           // cell.imageView.image =  UIImage(named: textureList[indexPath.row].image)
            cell.name.text =  textureList[indexPath.row].name
        }else{
            cell.imageView.image =  brushList[indexPath.row].icon
        }
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(width: 32, height: 32)
        
        
    }
    
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        
        if textureCollectionView == collectionView{
            selectItem.texture = indexPath.row
            brush.setting.texture = textureList[selectItem.texture]
            setSize2()
            setOpacity2()
            crateImage()
            
            DispatchQueue.main.asyncAfter(deadline: .now()+0.02) {
                self.opacityChange(self.opacityUISlider)
                self.sizeChange(self.sizeUISlider)
            }
            
        }else{
            selectItem.brush = indexPath.row
            brush = brushList[indexPath.row]
            setSize2()
            setOpacity2()
            
         
            if let index = textureList.firstIndex(of: brush.setting.texture) {
                selectItem.texture = index
                self.textureCollectionView.selectItem(at: IndexPath(item: selectItem.texture, section: 0), animated: true, scrollPosition: .centeredHorizontally)
            }
            
            
            
            crateImage()
        }
    }
    
    
    func crateImage(){
        
        if brush.setting.defaultBrush{
            self.textureCollectionView.isUserInteractionEnabled = false
            self.textureCollectionView.alpha = 0.1
            
            let shapeImage = brushList[selectItem.brush].image
            let textture = UIImage(named: "brush-texture-1")
            
            let frame =  AVMakeRect(aspectRatio: shapeImage!.size, insideRect: CGRect(origin: .zero, size: CGSize(width: 50,height: 50)))
            
            let newTextImage =  maskImage(image: textture!, withMask: shapeImage!, size: frame.size)
            self.brush.image = newTextImage
            
            selectImage.image = textture
            
        }else{
            self.textureCollectionView.isUserInteractionEnabled = true
            self.textureCollectionView.alpha = 1
            
            let shapeImage = brushList[selectItem.brush].image
            let textture = UIImage(named: textureList[selectItem.texture].image)
            
            let frame =  AVMakeRect(aspectRatio: shapeImage!.size, insideRect: CGRect(origin: .zero, size: CGSize(width: 50,height: 50)))
            
            let newTextImage =  maskImage(image: textture!, withMask: shapeImage!, size: frame.size)
            self.brush.image = newTextImage
           // self.brush.image = textture
            
            selectImage.image = textture
            
        }
        
        
        
      
        
        
        
    }
    
    
    
}




protocol BrushViewControllerDelegate{
    func updateBrush(brush:BrushShape,position:SelectBrush)
    
}


