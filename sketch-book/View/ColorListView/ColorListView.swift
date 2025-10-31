//
//  ColorListView.swift
//  sketch-book-new
//
//  Created by Odyssey Apps on 11/1/22.
//

import Foundation
import UIKit

protocol ColorCollectionDelegate{
    func showLeftMenu()
    func showRightMenu()
    func changeColor(color:UIColor)
    func changeCustomColor()
    
}

class ColorListView:UIView{
    
    
    var collectionView:UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        layout.minimumLineSpacing = 0
        layout.minimumInteritemSpacing = 0
        layout.scrollDirection = .horizontal
        let view  = UICollectionView(frame: .zero, collectionViewLayout: layout)
        view.showsHorizontalScrollIndicator = false
        view.showsVerticalScrollIndicator = false
        view.isScrollEnabled = false
        view.backgroundColor = .clear
        let nib = UINib(nibName: "ColorCell", bundle: nil)
        view.register(nib, forCellWithReuseIdentifier: "ColorCell")
        return view
    }()
    
    var delagate:ColorCollectionDelegate?
    
    var colorList = DataAssets.colorItemColorList
    var selectIndex:Int = 4
    
    var castomColor = UIColor.clear
    
    
    required init(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)!
        initSubviews()
    }
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        initSubviews()
        self.addSubview(collectionView)
        colorList[selectIndex].select = true
        
    }
    
    
    override var frame: CGRect{
        didSet{
            collectionView.frame = self.bounds
        }
    }
    
    
    
    func initSubviews() {
        collectionView.delegate   = self
        collectionView.dataSource = self
        
        
    }
    
    
}

extension ColorListView :UICollectionViewDelegateFlowLayout,UICollectionViewDataSource,UICollectionViewDelegate{
    
    
    func colorSize()->CGFloat{
        return Devices.isPad ? 60 : 30
    }
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return colorList.count
    }
    
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let h = colorSize()
        return CGSize(width: h, height: h)
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView
            .dequeueReusableCell(withReuseIdentifier: "ColorCell", for:indexPath) as! ColorCell
        
        
      //  print("-----> \(Devices.Width)")
        if Devices.isPad{
            if Devices.Width >= 1366{
                cell.transform = CGAffineTransform(scaleX: 0.8, y: 0.8)
            }else{
                cell.transform = CGAffineTransform(scaleX: 0.7, y: 0.7)
            }
          
            
        }
        
        let item  = colorList[indexPath.row]
        
        switch(item.type){
        case .left:
            cell.imageView.image = UIImage(named: "right-move-black")
        case .right:
            cell.imageView.backgroundColor = .clear
            cell.imageView.image = UIImage(named: "left-move-black")
        case .custom:
            let image = (castomColor == .clear) ? "color-picker" : "color-picker-select"
            cell.imageView.image = UIImage(named: image)
            cell.imageView.backgroundColor = castomColor
        case .color:
            cell.colorSelected(item.select)
            cell.imageView.backgroundColor = item.color
        }
       
        
        return  cell
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumLineSpacingForSectionAt section: Int) -> CGFloat {
        let totalitem = DataAssets.colorItemColorList.count
        let h = colorSize()
        return (self.frame.width - (CGFloat(totalitem) * h)) /  CGFloat(totalitem - 1)
        
    }
    
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
         let item  = colorList[indexPath.row]
        
        switch(item.type){
        case .left:
            delagate?.showLeftMenu()
        case .right:
            delagate?.showRightMenu()
        case .custom:
            // Add colorPicker
            delagate?.changeCustomColor()
            print("\(#function)")
        case .color:
            colorList[selectIndex].select = false
            selectIndex = indexPath.row
            colorList[selectIndex].select = true
            delagate?.changeColor(color: item.color)
            castomColor = .clear
            collectionView.reloadData()
        }
     
    }
    
    
    func updateCustomColor(color:UIColor){
        colorList[selectIndex].select = false
        selectIndex = colorList.count - 2
        colorList[selectIndex].select = true
        delagate?.changeColor(color: color)
        castomColor = color
        collectionView.reloadData()
        
    }
    
    
    
    
   
  
    
    
}



