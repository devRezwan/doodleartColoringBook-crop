//
//  StampCollectionView.swift
//  sketch-book
//
//  Created by Odyssey Apps on 11/6/22.
//


import Foundation
import UIKit

protocol StampCollectionViewDelegate{
    func setStampImage(image:UIImage)
    func openIAP()
    
}

class StampCollectionView:UIView{
    
    var collectionView:UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .vertical
        let view  = UICollectionView(frame: .zero, collectionViewLayout: layout)
        view.showsHorizontalScrollIndicator = false
        view.showsVerticalScrollIndicator = false
        view.backgroundColor = .clear
        let nib = UINib(nibName: "StampCell", bundle: nil)
        view.register(nib, forCellWithReuseIdentifier: "StampCell")
        return view
    }()
    
    
    
    let categorySC: CustomSegmentedControl = {
        let category = DataAssets.allStamp.map{$0.name}
        let sc = CustomSegmentedControl(items: category)
        sc.selectedSegmentIndex = 0
        let titleTextAttributes = [NSAttributedString.Key.foregroundColor: UIColor.white]
        sc.setTitleTextAttributes(titleTextAttributes, for: .selected)
        let titleTextAttributes2 = [NSAttributedString.Key.foregroundColor: UIColor.white]
        sc.setTitleTextAttributes(titleTextAttributes2, for: .normal)
        return sc
    }()
    
    
    let category = DataAssets.allStamp
    
    
    var delagate:StampCollectionViewDelegate?
    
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

extension StampCollectionView :UICollectionViewDelegateFlowLayout, UICollectionViewDataSource,UICollectionViewDelegate{
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView
            .dequeueReusableCell(withReuseIdentifier: "StampCell", for:indexPath) as! StampCell
        let stampcategory =  category[categorySC.selectedSegmentIndex]
        let image = stampcategory.stickers[indexPath.row]
        
        cell.imageView.image = UIImage(named: image)
        cell.imageView.contentMode = .scaleAspectFill
        cell.backgroundColor = .white
        cell.layer.cornerRadius = 5
        
        if isPurchase(){
            cell.lockImageView.isHidden = true
        }else{
            cell.lockImageView.isHidden = stampcategory.isPurchase
            
            
        }
        
        
        
        return  cell
    }
    
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        let stampcategory =  category[categorySC.selectedSegmentIndex]
       return stampcategory.stickers.count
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
        let stampcategory =  category[categorySC.selectedSegmentIndex]
        let image = stampcategory.stickers[indexPath.row]
        
        
        if isPurchase(){
            delagate?.setStampImage(image: UIImage(named: image)!)
        }else{
            if stampcategory.isPurchase{
                delagate?.setStampImage(image: UIImage(named: image)!)
            }else{
                delagate?.openIAP()
            }
            
        }
    }
    
    
    
    
}


extension StampCollectionView{
    @objc func indexChanged(_ sender: UISegmentedControl) {
        collectionView.reloadData()
        collectionView.scrollToItem(at: IndexPath(row: 0, section: 0), at: .top, animated: false)
        
    }
}

