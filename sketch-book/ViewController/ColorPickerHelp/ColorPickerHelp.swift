//
//  ColorPickerHelp.swift
//  sketch-book
//
//  Created by Odyssey Apps on 1/3/23.
//

import UIKit
import AVKit

class ColorPickerHelp: UIViewController {
    
    let navView:UIView = {
        let view = UIView()
        view.backgroundColor = #colorLiteral(red: 0.1138109937, green: 0.1138114408, blue: 0.1050815657, alpha: 1)
        view.clipsToBounds = true
        view.layer.cornerRadius = 10
        return view
        
    }()
    
 
    let backButton:UIButton={
        let button = UIButton()
        button.setImage(UIImage(named: "color-picker-help-cross"), for: .normal)
        return button
    }()
    
   
    
    var items:[SlideShow] = DataAssets.colorPickerHelp
    
   
    override func viewDidLoad() {
        super.viewDidLoad()
        
        view.addSubview(navView)
        view.addSubview(backButton)
        
        view.backgroundColor = UIColor.black.withAlphaComponent(0.8)
        
        
        
        let w = Devices.isPad ?  400 : view.bounds.height - 100
        navView.frame.size = CGSize(width: w, height: w)
        navView.center = view.center
        backButton.frame.size = CGSize(width: 30, height: 30)
        backButton.frame.origin = CGPoint(x: navView.frame.maxX - 5, y: navView.frame.minY - 25)
        
        backButton.addTarget(self, action: #selector(backAction), for: .touchUpInside)
        
        
        
        
        //Add slider
        
        let imageSliderView = DXImageSliderView(
            frame: CGRect(
                x: 0,
                y: 0,
                width: navView.bounds.width,
                height: navView.bounds.height))
        imageSliderView.scrollDirection = .horizontal
        imageSliderView.delegate = self
        imageSliderView.reloadItemsCount(items.count)
        imageSliderView.itemZoomScale = 1
        imageSliderView.itemSpacing = 0
        imageSliderView.initialIndex = 0
        imageSliderView.timeInterval = 3
        imageSliderView.isAutomatic = false
        imageSliderView.isInfinite = true
        imageSliderView.itemSize = imageSliderView.bounds.size
        
        
        navView.addSubview(imageSliderView)
        
    }
    
    @objc func  backAction(){
        self.dismiss(animated: true)
    }
    
     

}


extension ColorPickerHelp :DXImageSliderViewProtocol{
    func imageSliderViewRegisterCellClasses() -> [String : AnyClass] {
        return ["CustomCollectionViewCell": CustomCollectionViewCell.self]
    }
    
    func imageSliderViewConfigureCell(
        collectionView: UICollectionView,
        cellForItemAt indexPath: IndexPath,
        realIndex: Int) -> UICollectionViewCell {
            
            let cell = collectionView.dequeueReusableCell(
                withReuseIdentifier: "CustomCollectionViewCell",
                for: indexPath) as! CustomCollectionViewCell
            let item = items[realIndex]
            
            cell.imageView.animationImages = item.images
            cell.imageView.animationDuration = item.duration
            cell.imageView.image = item.images[0]
            if indexPath.row == 0{
                cell.imageView.startAnimating()
            }else{
                cell.imageView.stopAnimating()
            }
           
            return cell
        }
    
    
    func imageSliderViewConfigurePageControl(_ imageSliderView: DXImageSliderView, pageControl: DXPageControl) {
        pageControl.isHidden = false
        
        pageControl.currentPageIndicatorTintColor =  .orange
        pageControl.pageIndicatorTintColor = .lightGray
        pageControl.dotSize = CGSize(width: 8, height: 8)
        pageControl.frame = CGRect(
            x: 0,
            y: imageSliderView.bounds.height-20,
            width: imageSliderView.bounds.width,
            height: 20)
    }
    
    
    

    
    func imageSliderViewDidScrollToIndex(_ imageSliderView: DXImageSliderView, index: Int) {
        let cell = imageSliderView.currentCell as! CustomCollectionViewCell
        let item = items[index]
        cell.imageView.animationImages = item.images
        cell.imageView.animationDuration = item.duration
        cell.imageView.startAnimating()
    }
    
   
    
    
}




class CustomCollectionViewCell: UICollectionViewCell {
    lazy var imageView = UIImageView()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        
       
        imageView.frame = CGRect(
            x: 0,
            y: 0,
            width: contentView.bounds.width,
            height: contentView.bounds.height)
        imageView.contentMode = .scaleAspectFit
       // imageView.backgroundColor = .red
        
        contentView.addSubview(imageView)
      //  contentView.addSubview(title)
       // contentView.addSubview(message)
    }
    
    required init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}


