//
//  ShapeCollectionView.swift
//  sketch-book
//
//  Created by Odyssey Apps on 11/17/22.
//

import Foundation
import UIKit

protocol ShapeViewDelegate{
    func setShape(type:SketchToolType, size:Float,opacity:Float)
    func changeShape(size:Float,opacity:Float)
    func openIAP()
    
}

class ShapeCollectionView:UIView{
    
    var collectionView:UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .vertical
        let view  = UICollectionView(frame: .zero, collectionViewLayout: layout)
        view.showsHorizontalScrollIndicator = false
        view.showsVerticalScrollIndicator = false
        view.backgroundColor = .clear
        let nib = UINib(nibName: "ShapeCell", bundle: nil)
        view.register(nib, forCellWithReuseIdentifier: "ShapeCell")
        return view
    }()
    
    
    var sizeView:UIView = {
        let view = UIView()
        view.backgroundColor = .clear
        return view
    }()
    
    var sizeSlider:UISlider = {
        let view = UISlider()
        view.minimumValue = 1
        view.maximumValue = 80
        view.value = 5
        return view
    }()
    
    var opacitySlider:UISlider = {
        let view = UISlider()
        view.minimumValue = 0.01
        view.maximumValue = 1.0
        view.value = 1
        return view
    }()
    
    var imageBackground:UIView = {
        let view = UIView()
        view.backgroundColor = .white
        return view
    }()
    
    var sizeImageView:UIView = {
        let view = UIView()
        view.backgroundColor = .black
        return view
    }()
    
    var sizeLabel:UILabel = {
        let view = UILabel()
        view.text = "Line Size"
        view.textAlignment = .left
        view.minimumScaleFactor = 0.5
        view.font = .systemFont(ofSize: 9)
        view.textColor = .black
        return view
    }()
    var opacityLabel:UILabel = {
        let view = UILabel()
        view.text = "Opacity"
        view.textAlignment = .left
        view.minimumScaleFactor = 0.5
        view.font = .systemFont(ofSize: 9)
        view.textColor = .black
        return view
    }()
    
    
    
    var sizePLabel:UILabel = {
        let view = UILabel()
        view.text = "5%"
        view.textAlignment = .right
        view.minimumScaleFactor = 0.5
        view.font = .systemFont(ofSize: 9)
        view.textColor = .black
        return view
    }()
    var opacityPLabel:UILabel = {
        let view = UILabel()
        view.text = "100%"
        view.textAlignment = .right
        view.minimumScaleFactor = 0.5
        view.font = .systemFont(ofSize: 9)
        view.textColor = .black
        return view
    }()
    
    
    
    
    let categorySC: CustomSegmentedControl = {
        let category = DataAssets.allShape.map{$0.name}
        let sc = CustomSegmentedControl(items: category)
        sc.selectedSegmentIndex = 0
        let titleTextAttributes = [NSAttributedString.Key.foregroundColor: UIColor.white]
        sc.setTitleTextAttributes(titleTextAttributes, for: .selected)
        let titleTextAttributes2 = [NSAttributedString.Key.foregroundColor: UIColor.white]
        sc.setTitleTextAttributes(titleTextAttributes2, for: .normal)
        return sc
    }()
    
    
    
    let title:UILabel={
        let view = UILabel()
        view.text = "Shape"
        view.textColor = .white
        view.backgroundColor = UIColor.menu
        view.textAlignment = .center
        view.layer.cornerRadius = 10
        view.clipsToBounds = true
        return view
    }()
    
    
    var delagate:ShapeViewDelegate?
    let category = DataAssets.allShape
    var selectIndex = 0
    
    required init(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)!
        initSubviews()
        
        
    }
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        initSubviews()
        self.addSubview(categorySC)
        self.addSubview(collectionView)
        
        self.addSubview(sizeView)
        sizeView.addSubview(sizeSlider)
        sizeView.addSubview(opacitySlider)
        sizeView.addSubview(imageBackground)
        sizeView.addSubview(sizeLabel)
        sizeView.addSubview(opacityLabel)
        sizeView.addSubview(sizePLabel)
        sizeView.addSubview(opacityPLabel)
        imageBackground.addSubview(sizeImageView)
        
        categorySC.addTarget(self, action: #selector(indexChanged(_:)), for: .valueChanged)
        
        NotificationCenter.default.addObserver(self, selector: #selector(successIap), name: Notification.Name("DidPurchased"), object: nil)
        
        opacitySlider.addTarget(self, action: #selector(opacityChange(_:)), for: .valueChanged)
        sizeSlider.addTarget(self, action: #selector(sizeChange(_:)), for: .valueChanged)
        
    }
    
    override var isHidden: Bool{
        didSet{
            //  shapeReload()
        }
    }
    override var frame: CGRect{
        didSet{
            
            
            categorySC.frame = CGRect(
                x: 10,
                y: 5,
                width: self.bounds.width - 20,
                height: 30)
            
            collectionView.frame = CGRect(
                x: 10,
                y: 40,
                width: self.bounds.width - 20,
                height: self.bounds.height -  50)
            
            sizeView.frame = CGRect(
                x: 10,
                y: 40,
                width: self.bounds.width - 20,
                height: self.bounds.height -  50)
            
            
            let sliderW:CGFloat = sizeView.bounds.width / 2.5
            let sliderX:CGFloat = (sizeView.bounds.width - (sliderW + 176))/2
            let slidery:CGFloat = (sizeView.bounds.height - 116)/2
            
            
            
            sizeLabel.frame = CGRect(
                x: sliderX,
                y: slidery,
                width: 100,
                height: 11)
            
            
            let p = sliderW - 100
            sizePLabel.frame = CGRect(
                x: sliderX + p,
                y: slidery,
                width: 100,
                height: 11)
            
            sizeSlider.frame = CGRect(
                x: sliderX,
                y: slidery + 11,
                width: sliderW,
                height: 31.0)
            
            opacityLabel.frame = CGRect(
                x: sliderX,
                y: slidery + 42 + 10,
                width: 100,
                height: 11)
            
            opacityPLabel.frame = CGRect(
                x: sliderX+p,
                y: slidery + 42 + 10,
                width: 100,
                height: 11)
            
            
            
            let opY:CGFloat = slidery + 53 + 10
            opacitySlider.frame = CGRect(
                x: sliderX,
                y: opY,
                width: sliderW,
                height: 31.0)
            
            let bgX:CGFloat = sliderW + sliderX + 60
            imageBackground.frame = CGRect(
                x: bgX,
                y: slidery,
                width: 116,
                height: 116)
            
            
            let x:CGFloat = CGFloat((116 - sizeSlider.value)/2)
            sizeImageView.frame = CGRect(x: x, y: 18, width: CGFloat(sizeSlider.value), height: 80)
            
        }
    }
    
    
    
    func initSubviews() {
        collectionView.delegate   = self
        collectionView.dataSource = self
        collectionView.contentInset.top = 10
        collectionView.isHidden = false
        
        sizeView.isHidden = true
        
        self.layer.cornerRadius = 10
        //self.clipsToBounds = true
        
        self.shadoW()
        
        
        
        sizeImageView.alpha = CGFloat(opacitySlider.value)
        
        
    }
    
    
    @objc func successIap(){
        collectionView.reloadData()
        sizeView.isHidden = true
        collectionView.isHidden = false
    }
    
    @objc func shapeReload(){
        categorySC.selectedSegmentIndex = 0
        selectIndex = 0
        collectionView.reloadData()
        collectionView.isHidden = false
        sizeView.isHidden = true
        
    }
    
    
}

extension ShapeCollectionView :UICollectionViewDelegateFlowLayout, UICollectionViewDataSource,UICollectionViewDelegate{
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView
            .dequeueReusableCell(withReuseIdentifier: "ShapeCell", for:indexPath) as! ShapeCell
        
        
        
        let category =  category[selectIndex]
        let image =  category.shapes[indexPath.row].image
        
        cell.imageView.image = UIImage(named: image)
        cell.imageView.contentMode = .scaleAspectFit
        cell.backgroundColor = .white
        cell.lockImageView.isHidden = true
        if isPurchase(){
            cell.lockImageView.isHidden = true
        }else{
            cell.lockImageView.isHidden = !(indexPath.row >= Limit.openShape)
            
            
        }
        
        
        
        return  cell
    }
    
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        let category =  category[selectIndex]
        return category.shapes.count
    }
    
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let w = (collectionView.frame.width / 9) - 10
        return CGSize(width: w, height: w)
    }
    
    
    
    
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let category =  category[selectIndex]
        let shape = category.shapes[indexPath.row]
        
        if isPurchase(){
            delagate?.setShape(type: shape.type,size: sizeSlider.value,opacity: opacitySlider.value)
        }else{
            if(indexPath.row >= Limit.openShape){
                delagate?.openIAP()
                
            }else{
                delagate?.setShape(type: shape.type, size: sizeSlider.value,opacity: opacitySlider.value)
            }
            
        }
        
    }
    
    
    
    
}


extension ShapeCollectionView{
    
    @objc func sizeChange(_ sender: UISlider) {
        
        let minRange = sender.minimumValue
        let maxRange = sender.maximumValue
        let value = sender.value
        
        let percentage = Double(value - minRange) / Double(maxRange - minRange) * 100
        if Int(percentage) == 0{
            sizePLabel.text = "\(1)%"
        }else{
            sizePLabel.text = "\(Int(percentage))%"
        }
        
        
        
        let x:CGFloat = CGFloat((116 - sizeSlider.value)/2)
        sizeImageView.frame = CGRect(x: x, y: 18, width: CGFloat(sizeSlider.value), height: 80)
        delagate?.changeShape(size: sizeSlider.value, opacity: opacitySlider.value)
    }
    @objc func opacityChange(_ sender: UISlider) {
        
        let p = Int(100*sender.value)
        opacityPLabel.text = "\(p)%"
        
        
        sizeImageView.alpha = CGFloat(opacitySlider.value)
        delagate?.changeShape(size: sizeSlider.value, opacity: opacitySlider.value)
    }
    
    
    @objc func indexChanged(_ sender: UISegmentedControl) {
        DispatchQueue.main.async { [self] in
            if categorySC.selectedSegmentIndex == 2{
                sizeView.isHidden = false
                collectionView.isHidden = true
            }else{
                sizeView.isHidden = true
                collectionView.isHidden = false
                selectIndex = categorySC.selectedSegmentIndex
                collectionView.reloadData()
            }
            
            
        }
        
    }
    
    
    
}

