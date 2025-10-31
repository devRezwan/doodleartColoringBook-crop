//
//  QuotesEditViewController.swift
//  sketch-book
//
//  Created by Odyssey Apps on 11/15/22.
//

import UIKit

protocol QuotesEditDelegate{
    func didSetEditQuots(image:UIImage)
}

class QuotesEditViewController: UIViewController {
    
    
    
    @IBOutlet weak var quotesImageView: UIImageView!
    @objc var quotesImage: UIImage!
    

    
    
    @IBOutlet weak var colorCollectionView: UICollectionView!
    
    var selectColor:UIColor!
    var delagate:QuotesEditDelegate?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        quotesImageView.image = quotesImage
        colorCollectionView.register(UICollectionViewCell.self, forCellWithReuseIdentifier: "Cell")
        
        colorCollectionView.contentInset.left = Devices.topSafeArea > 0 ? Devices.topSafeArea : 10
        colorCollectionView.contentInset.right = Devices.bottomSafeArea > 0 ? Devices.bottomSafeArea : 10
        
        NotificationCenter.default.addObserver(self, selector: #selector(openHomeView), name: Notification.Name("StartCrossView"), object: nil)
        setSketchBookAlert()
        
    }
    
    
    @IBAction func backAction(_ sender: Any) {
        self.dismiss(animated: true)
    }
    
    
    
    @IBAction func doneAction(_ sender: Any) {
        if let color = selectColor{
            let newImage = quotesImage.maskWithColor(color: color)!
            delagate?.didSetEditQuots(image: newImage)
        }
        
        self.dismiss(animated: true)
    }
    
    
}



extension  QuotesEditViewController: UICollectionViewDataSource, UICollectionViewDelegate, UICollectionViewDelegateFlowLayout{
    
    
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let  w = Devices.isPad ? 60 : 30
        
        return CGSize(width: w, height: w)
        
    }
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return DataAssets.canvasColorList.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "Cell", for: indexPath)
        cell.subviews.forEach { $0.removeFromSuperview() }
        
        
        cell.clipsToBounds = true
        cell.layer.cornerRadius = cell.bounds.height / 2
        let color = DataAssets.canvasColorList[indexPath.row]
        cell.backgroundColor = color
        
        let lockView = UIImageView(frame: cell.bounds)
        
        if  !isPurchase(){
            if(indexPath.row >= Limit.openQuotesColor){
                lockView.image = UIImage(named: "canvas-lock.png")
            }else{
                lockView.image = nil
            }
            
            cell.addSubview(lockView)
        }
        
        return cell
        
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        
        if  isPurchase(){
            selectColor = DataAssets.canvasColorList[indexPath.row]
            quotesImageView.image = quotesImage.maskWithColor(color: selectColor)
        }else{
            if indexPath.row < Limit.openQuotesColor{
                selectColor = DataAssets.canvasColorList[indexPath.row]
                quotesImageView.image = quotesImage.maskWithColor(color: selectColor)
            }else{
                openIAP()
  
                
            }
        }
        
        
    }
    
    
}

