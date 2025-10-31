//
//  BackgroundCollectionView.swift
//  sketch-book
//
//  Created by Odyssey Apps on 11/6/22.
//


import Foundation
import UIKit

protocol BackgroundCollectionViewDelegate{
    func setBackgroundImage(image:UIImage)
    func setBackgroundColorImage(image:UIImage)
    func setGalleryAction()
    func setCameraAction()
    func openIAP()
    
}

class BackgroundCollectionView:UIView{
    
    var collectionView:UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .vertical
        let view  = UICollectionView(frame: .zero, collectionViewLayout: layout)
        view.showsHorizontalScrollIndicator = false
        view.showsVerticalScrollIndicator = false
        view.backgroundColor = .clear
        let nib = UINib(nibName: "BackgroundCell", bundle: nil)
        view.register(nib, forCellWithReuseIdentifier: "BackgroundCell")
        return view
    }()
    
    
    let categorySC: CustomSegmentedControl = {
        let category = DataAssets.allBackground.map{$0.name}
        let sc = CustomSegmentedControl(items: category)
        sc.selectedSegmentIndex = 0
        let titleTextAttributes = [NSAttributedString.Key.foregroundColor: UIColor.white]
        sc.setTitleTextAttributes(titleTextAttributes, for: .selected)
        let titleTextAttributes2 = [NSAttributedString.Key.foregroundColor: UIColor.white]
        sc.setTitleTextAttributes(titleTextAttributes2, for: .normal)
        return sc
    }()
    
    
    let gallery:UILabel = {
        let view = UILabel()
        view.backgroundColor = .white
        view.text = "Gallery"
        view.textColor = UIColor.menu
        view.textAlignment = .center
        view.layer.cornerRadius = 10
        view.clipsToBounds = true
        return view
        
    }()
    
    
    let camera:UILabel = {
        let view = UILabel()
        view.backgroundColor = .white
        view.text = "Camera"
        view.textColor = UIColor.menu
        view.textAlignment = .center
        view.layer.cornerRadius = 10
        view.clipsToBounds = true
        return view
        
    }()
    
    
    
    
    
    let category = DataAssets.allBackground
    
    
    var delagate:BackgroundCollectionViewDelegate?
    
    required init(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)!
        initSubviews()
        
        
    }
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        initSubviews()
        self.addSubview(collectionView)
        self.addSubview(gallery)
        self.addSubview(camera)
        self.addSubview(categorySC)
        categorySC.addTarget(self, action: #selector(indexChanged(_:)), for: .valueChanged)
        
        gallery.isUserInteractionEnabled = true
        gallery.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(openGallery)))
        
        camera.isUserInteractionEnabled = true
        camera.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(openCamera)))
        
        NotificationCenter.default.addObserver(self, selector: #selector(successIap), name: Notification.Name("DidPurchased"), object: nil)
        
        
        NotificationCenter.default.addObserver(self, selector:#selector(backgroundReload), name: UIApplication.willEnterForegroundNotification, object: nil)

        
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
            
            
            
            let y = (collectionView.frame.height)/2
            let x = (collectionView.frame.width)/2
            
            gallery.frame = CGRect(
                x: x,
                y: y,
                width: 140,
                height: 50)
            
           
            camera.frame = CGRect(
                x: 10,
                y: y,
                width: 140,
                height: 50)
            
            let space = collectionView.frame.width/10
            gallery.center.x = collectionView.center.x - space*2
            camera.center.x = collectionView.center.x + space*2
//
           
//            gallery.center.x = ((self.center.x - gallery.frame.width)/2) + space
//            camera.center.x = (self.center.x + (gallery.frame.width/2)) - space
            
            gallery.isHidden = true
            camera.isHidden = true
            
            
            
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
    
    @objc func backgroundReload(){
        categorySC.selectedSegmentIndex = 0
        collectionView.reloadData()
        gallery.isHidden = true
        camera.isHidden = true
     }
    
    
}

extension BackgroundCollectionView :UICollectionViewDelegateFlowLayout, UICollectionViewDataSource,UICollectionViewDelegate{
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView
            .dequeueReusableCell(withReuseIdentifier: "BackgroundCell", for:indexPath) as! BackgroundCell
        let category =  category[categorySC.selectedSegmentIndex]
        let image =  (categorySC.selectedSegmentIndex == 0) ? category.colors![indexPath.row].image() : UIImage(named: category.stickers[indexPath.row])
        
        cell.imageView.image = image
        cell.imageView.contentMode = .scaleAspectFill
        cell.backgroundColor = .white
        cell.layer.cornerRadius = 5
        if isPurchase(){
            cell.lockImageView.isHidden = true
        }else{
            if categorySC.selectedSegmentIndex == 0{
                // Background color
                cell.lockImageView.isHidden = !(indexPath.row >= Limit.openBackgroundColor)
               
            }else  if categorySC.selectedSegmentIndex == 1{
                // Gradient
                
                let gLimit = isPurchase() ? Limit.infinity : Limit.openGradient
                cell.lockImageView.isHidden = !(indexPath.row >= gLimit)
                
            }else  if categorySC.selectedSegmentIndex == 2{
                // Pattern
                let pLimit = isPurchase() ? Limit.infinity : Limit.openPattern
                cell.lockImageView.isHidden = !(indexPath.row >= pLimit)
            }else{
                // photo
                cell.lockImageView.isHidden = true
            }
            
        }
        
        
        return  cell
    }
    
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        let category =  category[categorySC.selectedSegmentIndex]
        return (categorySC.selectedSegmentIndex == 0) ? category.colors!.count : category.stickers.count
    }
    
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let w = (collectionView.frame.width / 9) - 10
        return CGSize(width: w, height: w)
    }
    
    
 
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let category =  category[categorySC.selectedSegmentIndex]
        let image =  (categorySC.selectedSegmentIndex == 0) ? category.colors![indexPath.row].image() : UIImage(named: category.stickers[indexPath.row])
        
        
        
        
        if isPurchase(){
            if (categorySC.selectedSegmentIndex == 0){
                delagate?.setBackgroundColorImage(image: image!)
            }else{
                delagate?.setBackgroundImage(image: image!)
            }
        }else{
            if categorySC.selectedSegmentIndex == 0{
                // Background color
                if (indexPath.row >= Limit.openBackgroundColor){
                    delagate?.openIAP()
                }else{
                    delagate?.setBackgroundColorImage(image: image!)
                   
                }
               
            }else  if categorySC.selectedSegmentIndex == 1{
                // Gradient
                let gLimit = isPurchase() ? Limit.infinity : Limit.openGradient
                if (indexPath.row >= gLimit){
                    delagate?.openIAP()
                }else{
                    delagate?.setBackgroundImage(image: image!)
                }
                
            }else  if categorySC.selectedSegmentIndex == 2{
                // Pattern
                let pLimit = isPurchase() ? Limit.infinity : Limit.openPattern
               if (indexPath.row >= pLimit){
                   delagate?.openIAP()
                }else{
                    delagate?.setBackgroundImage(image: image!)
                }
            }
            
        }
        
        
        
    }
    
    
    
    
}



extension BackgroundCollectionView{
    @objc func indexChanged(_ sender: UISegmentedControl) {
        DispatchQueue.main.async { [self] in
            collectionView.reloadData()
            
            if sender.selectedSegmentIndex == 3{
                gallery.isHidden = false
                camera.isHidden = false
               
            }else{
                collectionView.scrollToItem(at: IndexPath(row: 0, section: 0), at: .top, animated: false)
                gallery.isHidden = true
                camera.isHidden = true
            }
        }
        
    }
    
    @objc func openGallery(){
        delagate?.setGalleryAction()
    }
    @objc func openCamera(){
        delagate?.setCameraAction()
    }
    
}

