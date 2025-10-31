//
//  RightMenuView.swift
//  sketch-book-new
//
//  Created by Odyssey Apps on 11/1/22.
//



import Foundation
import UIKit



class RightMenuView:UIView{
    
    var collectionView:UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        layout.minimumLineSpacing = 0
        layout.minimumInteritemSpacing = 0
        layout.scrollDirection = .vertical
        let view  = UICollectionView(frame: .zero, collectionViewLayout: layout)
        view.showsHorizontalScrollIndicator = false
        view.showsVerticalScrollIndicator = false
        view.isScrollEnabled = false
        view.backgroundColor = .clear
        let nib = UINib(nibName: "MenuCell", bundle: nil)
        view.register(nib, forCellWithReuseIdentifier: "MenuCell")
        view.allowsMultipleSelection = true
        return view
    }()
    
    var menuList = DataAssets.getRighttmenu
    var delagate:MenuCollectionDelegate?
    
    required init(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)!
        initSubviews()
       
        
    }

    override init(frame: CGRect) {
        super.init(frame: frame)
        initSubviews()
        self.addSubview(collectionView)
       
       
    }
    
    
    override var frame: CGRect{
        didSet{
            collectionView.frame = CGRect(x: 0, y: 5, width: frame.width, height: frame.height - 5)
           
        }
    }
    
    

    func initSubviews() {
        collectionView.delegate   = self
        collectionView.dataSource = self
    
    }
    
    func selectItem(_ type:MenuType){
        DispatchQueue.main.async { [self] in
        let index:Int = menuList.firstIndex(where: {$0.type == type})!
        collectionView.selectItem(at: IndexPath(item: index, section: 0), animated: false, scrollPosition: .top)
        }
    }
    func deselectItem(_ type:MenuType){
        DispatchQueue.main.async { [self] in
            let index:Int = menuList.firstIndex(where: {$0.type == type})!
            collectionView.deselectItem(at: IndexPath(item: index, section: 0), animated: false)
        }
       
    }
    
    func undoActive(_ active:Bool){
        let index:Int = menuList.firstIndex(where: {$0.type == .Undo})!
        if menuList[index].active != active{
            menuList[index].active = active
            collectionView.reloadItems(at:  [IndexPath(item: index, section: 0)])
        }
    }
    
    func redoActive(_ active:Bool){
        let index:Int = menuList.firstIndex(where: {$0.type == .Redo})!
        if menuList[index].active != active{
            menuList[index].active = active
            collectionView.reloadItems(at:  [IndexPath(item: index, section: 0)])
        }
    }
    
    
    
}

extension RightMenuView :UICollectionViewDelegateFlowLayout, UICollectionViewDataSource,UICollectionViewDelegate{
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView
            .dequeueReusableCell(withReuseIdentifier: "MenuCell", for:indexPath) as! MenuCell
        let menu  = menuList[indexPath.row]
        cell.imageView.image = UIImage(named: menu.image)
        cell.menu = menu
        cell.isActive = menu.active
        return  cell
    }
    
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return menuList.count
    }
    
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let w = self.frame.width
        return CGSize(width: w, height: w)
    }
    
   

    
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumLineSpacingForSectionAt section: Int) -> CGFloat {
        let w = self.frame.width
        return (self.frame.height - (CGFloat(menuList.count) * w) - 5) /  CGFloat(menuList.count - 1)
        
    }
    
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let menu  = menuList[indexPath.row]
        delagate?.didsetMenuCollection(menu: menu)
    }
    
    func collectionView(_ collectionView: UICollectionView, didDeselectItemAt indexPath: IndexPath) {
        let menu  = menuList[indexPath.row]
        if (menu.type == .Curve){
            selectItem(.Curve)
            delagate?.didsetMenuCollection(menu: menu)
        }else if(menu.type == .Canvas){
            selectItem(.Canvas)
            delagate?.didsetMenuCollection(menu: menu)
        }else if(menu.type == .Shape){
            selectItem(.Shape)
            delagate?.didsetMenuCollection(menu: menu)
            
        
        }else if(menu.type == .Import){
            selectItem(.Import)
        }else if(menu.type == .Undo){
            delagate?.didsetMenuCollection(menu: menu)
        }else if(menu.type == .Redo){
            delagate?.didsetMenuCollection(menu: menu)
        }
    }
    
    
    
    
}


