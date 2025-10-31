//
//  QuoteCollectionView.swift
//  sketch-book
//
//  Created by Odyssey Apps on 11/3/22.
//

import Foundation
import UIKit

protocol QuoteViewDelegate{
    func setQuoteImage(image:UIImage)
    func openIAP()
    
}

class QuoteCollectionView:UIView{
    
    var collectionView:UICollectionView = {
        let layout = UICollectionViewFlowLayout()
//        layout.minimumLineSpacing = 0
//        layout.minimumInteritemSpacing = 0
        layout.scrollDirection = .vertical
        let view  = UICollectionView(frame: .zero, collectionViewLayout: layout)
        view.showsHorizontalScrollIndicator = false
        view.showsVerticalScrollIndicator = false
        view.backgroundColor = .clear
        let nib = UINib(nibName: "QuoteCell", bundle: nil)
        view.register(nib, forCellWithReuseIdentifier: "QuoteCell")
        return view
    }()
    
    let title:UILabel={
        let view = UILabel()
        view.text = "Quotes"
        view.textColor = .white
        view.backgroundColor = UIColor.menu
        view.textAlignment = .center
        view.layer.cornerRadius = 10
        view.clipsToBounds = true
        return view
    }()
    
    
    var delagate:QuoteViewDelegate?
    
    required init(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)!
        initSubviews()
        
        
    }
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        initSubviews()
        self.addSubview(collectionView)
        self.addSubview(title)
        
        NotificationCenter.default.addObserver(self, selector: #selector(successIap), name: Notification.Name("DidPurchased"), object: nil)
        
    }
    
    
    override var frame: CGRect{
        didSet{
            title.frame = CGRect(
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
        //self.clipsToBounds = true
        
        self.shadoW()
        
        
    }
    
   @objc func successIap(){
        collectionView.reloadData()
    }
    
    
}

extension QuoteCollectionView :UICollectionViewDelegateFlowLayout, UICollectionViewDataSource,UICollectionViewDelegate{
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView
            .dequeueReusableCell(withReuseIdentifier: "QuoteCell", for:indexPath) as! QuoteCell
        let image = "\(indexPath.row+1)quot"
        
        cell.imageView.image = UIImage(named: image)
        cell.imageView.contentMode = .scaleAspectFill
        cell.backgroundColor = .white
        cell.layer.cornerRadius = 5
        
        if isPurchase(){
            cell.lockImageView.isHidden = true
        }else{
            if(indexPath.row >= Limit.openQuotes){
                cell.lockImageView.isHidden = false
            }else{
                cell.lockImageView.isHidden = true
            }
        }
        
        
        
        return  cell
    }
    
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return 216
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
        let image = "\(indexPath.row+1)quot"
       
        
        if isPurchase(){
            delagate?.setQuoteImage(image: UIImage(named: image)!)
        }else{
            if(indexPath.row >= Limit.openQuotes){
                delagate?.openIAP()
            }else{
                delagate?.setQuoteImage(image: UIImage(named: image)!)
            }
        }
        
        
    }
    
    
    
    
}



