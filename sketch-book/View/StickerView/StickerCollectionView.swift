//
//  StickerCollectionView.swift
//  sketch-book
//
//  Created by Odyssey Apps on 11/6/22.
//


import Foundation
import UIKit

protocol StickerCollectionViewDelegate{
    func setStickerImage(image:UIImage)
    func openIAP()
    
}

class StickerCollectionView:UIView{
    
    var collectionView:UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        //        layout.minimumLineSpacing = 0
        //        layout.minimumInteritemSpacing = 0
        layout.scrollDirection = .vertical
        let view  = UICollectionView(frame: .zero, collectionViewLayout: layout)
        view.showsHorizontalScrollIndicator = false
        view.showsVerticalScrollIndicator = false
        view.backgroundColor = .clear
        let nib = UINib(nibName: "StickerCell", bundle: nil)
        view.register(nib, forCellWithReuseIdentifier: "StickerCell")
        return view
    }()
    
    
   
    
    let categorySC: CustomSegmentedControl = {
        let category = DataAssets.allSticker.map{$0.name}
        let sc = CustomSegmentedControl(items: category)
        sc.selectedSegmentIndex = 0
        let titleTextAttributes = [NSAttributedString.Key.foregroundColor: UIColor.white]
        sc.setTitleTextAttributes(titleTextAttributes, for: .selected)
        let titleTextAttributes2 = [NSAttributedString.Key.foregroundColor: UIColor.white]
        sc.setTitleTextAttributes(titleTextAttributes2, for: .normal)
        return sc
    }()
    
    
    let category = DataAssets.allSticker
    
    var delagate:StickerCollectionViewDelegate?
    
    required init(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)!
        initSubviews()
        
        
    }
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        initSubviews()
        self.addSubview(collectionView)
        self.addSubview(categorySC)
        categorySC.addTarget(self, action: #selector(indexChanged(_:)), for: .valueChanged)
        
        NotificationCenter.default.addObserver(self, selector: #selector(successIap), name: Notification.Name("DidPurchased"), object: nil)
        
        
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
            
            
            category.enumerated().forEach { (index, item) in
                let image = UIImage(named: item.name)!.resize(CGSize(width: 30, height: 30))
                categorySC.setImage(image , forSegmentAt: index)
            }
            
        }
    }
    
    
    
    func initSubviews() {
        collectionView.delegate   = self
        collectionView.dataSource = self
        collectionView.contentInset.top = 10
        
        self.layer.cornerRadius = 10
        self.shadoW()
        
        
        
    }
    
    @objc func successIap(){
        collectionView.reloadData()
    }
    
    
    
}



extension StickerCollectionView :UICollectionViewDelegateFlowLayout, UICollectionViewDataSource,UICollectionViewDelegate{
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView
            .dequeueReusableCell(withReuseIdentifier: "StickerCell", for:indexPath) as! StickerCell
        let stickercategory =  category[categorySC.selectedSegmentIndex]
        let image = stickercategory.stickers[indexPath.row]
        
        cell.imageView.image = UIImage(named: image)
        cell.imageView.contentMode = .scaleAspectFill
        cell.backgroundColor = .white
        cell.layer.cornerRadius = 5
        
        if isPurchase(){
            cell.lockImageView.isHidden = true
        }else{
            cell.lockImageView.isHidden = stickercategory.isPurchase
            
            
        }
        
        
        return  cell
    }
    
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
       let stickercategory =  category[categorySC.selectedSegmentIndex]
        return stickercategory.stickers.count
    }
    
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let w = (collectionView.frame.width / 9) - 10
        return CGSize(width: w, height: w)
    }
    
    
    
    
    
    //    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumLineSpacingForSectionAt section: Int) -> CGFloat {
    //        return (self.frame.height - CGFloat(colorList.count * 40)) /  CGFloat(colorList.count - 1)
    //
    //    }
    //
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let stickercategory =  category[categorySC.selectedSegmentIndex]
        let image = stickercategory.stickers[indexPath.row]
        
        
        if isPurchase(){
            delagate?.setStickerImage(image: UIImage(named: image)!)
        }else{
            if stickercategory.isPurchase {
                delagate?.setStickerImage(image: UIImage(named: image)!)
            }else{
                delagate?.openIAP()
            }
            
        }
    }
    
    
    
    
}

extension StickerCollectionView{
    @objc func indexChanged(_ sender: UISegmentedControl) {
        collectionView.reloadData()
        collectionView.scrollToItem(at: IndexPath(row: 0, section: 0), at: .top, animated: false)
        
    }
}


