//
//  ColorPaletteView.swift
//  sketch-book
//
//  Created by Odyssey Apps on 12/20/22.
//

import UIKit

protocol ColorPaletteViewDeleagete {
    func setPaletteColor(color:UIColor)
    func openIAP()
}

class ColorPaletteView:UIView{
    
    var collectionView:UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        //layout.minimumLineSpacing = 0
        layout.minimumInteritemSpacing = 0
        layout.scrollDirection = .vertical
        let view  = UICollectionView(frame: .zero, collectionViewLayout: layout)
        view.showsHorizontalScrollIndicator = false
        view.showsVerticalScrollIndicator = false
        view.backgroundColor = .clear
        let nib = UINib(nibName: "ColorPaletteCell", bundle: nil)
        view.register(nib, forCellWithReuseIdentifier: "ColorPaletteCell")
        return view
    }()
    
    var vc:ColorPickerViewController!
    var pinButton: UIButton!
    
    
    var collorSet = [ColorSet]()
    var delegate:ColorPaletteViewDeleagete!
    
    
    required init(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)!
        initSubviews()
        
        
    }
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        getColorSet()
        initSubviews()
        self.addSubview(collectionView)
       
        
    }
    
    override var frame: CGRect{
        didSet{
            
            let i = Int(self.bounds.width/30)
            collectionView.frame = CGRect(x: 0, y: 0, width: i*30, height: Int(self.bounds.height))
        }
    }
    
    func initSubviews() {
        collectionView.delegate   = self
        collectionView.dataSource = self
        
        
        
        
        
    }
    
}

extension ColorPaletteView {
    
    func getColorSet(){
        
//        var colorSet =  DataAssets.getDefaultColor().map { (colorSet: ColorSet) -> ColorSet  in
//            let newSet = colorSet
//            newSet.pin = UserDefaults.standard.bool(forKey: "\(colorSet.title)_Pin")
//            return newSet
//        }
//        colorSet.append(contentsOf: Db.getAllFolder())
//        let recentColor = ColorSet(title: "Recent color", colors: DataAssets.getResentColor())
//        recentColor.recent = true
//        recentColor.pin = UserDefaults.standard.bool(forKey: "RecentPin_Pin")
//        colorSet.append(recentColor)
        collorSet = DataAssets.getDefaultColor()
        
        
        
    }
    func addNewColorPalette(){
        getColorSet()
        
        DispatchQueue.main.asyncAfter(deadline: .now()+0.2) {
            self.collectionView.reloadData()
            let lastItem = self.collectionView.numberOfItems(inSection: 0) - 2
            let index = IndexPath(item: lastItem, section: 0)
            self.collectionView.scrollToItem(at: index, at: .top, animated: true)
        }
    }
    
    
    func pinAction(){
        DispatchQueue.main.async {
           if let itemIndex =  self.collorSet.firstIndex(where: {$0.pin == true}){
              //  print("--->\(itemIndex)")
                let index = IndexPath(item: itemIndex, section: 0)
                self.collectionView.scrollToItem(at: index, at: .top, animated: true)
            }
        }
       
    }
    
    func pinButtonRefresh(){
        DispatchQueue.main.async {
           if let itemIndex =  self.collorSet.firstIndex(where: {$0.pin == true}){
             // Active
               self.vc.pinButton.setImage(UIImage(named: "color-palette-pin-on"), for: .normal)
           }else{
               // Inactive
               self.vc.pinButton.setImage(UIImage(named: "color-palette-pin-off"), for: .normal)
           }
        }
    }
    
}



extension ColorPaletteView :UICollectionViewDelegateFlowLayout,UICollectionViewDataSource,UICollectionViewDelegate{
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return collorSet.count
    }
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let i = Int(self.bounds.width/30)
        let height = Int(collectionView.bounds.width/10)*3 + 50
       
       
        return CGSize(width: i*30, height: height)
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView
            .dequeueReusableCell(withReuseIdentifier: "ColorPaletteCell", for:indexPath) as! ColorPaletteCell
        
        let palette = collorSet[indexPath.row]
        cell.palette = palette
        cell.colorIndexPath = indexPath
        cell.delagate = self
        cell.vc = self.vc
        if isPurchase(){
            cell.lockView.isHidden = true
            cell.lockAction.isHidden = true
        }else{
            if (indexPath.row == collorSet.count - 1){
                cell.lockView.isHidden = true
                cell.lockAction.isHidden = true
            }else if indexPath.row >= Limit.openColorPalet{
                cell.lockView.isHidden = false
                cell.lockAction.isHidden = false
                cell.lockAction.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(openIAP)))
            }else{
                cell.lockView.isHidden = true
                cell.lockAction.isHidden = true
            }
            

            
        }
        
        cell.updateView()
        
        
        
        
        return cell
    }
    
    @objc func openIAP() {
        self.delegate!.openIAP()
    }
    
}

extension ColorPaletteView:ColorPaletteCellDeleagete{
    func editTitleColorSet(palette: ColorSet, title: String) {
        Db.updateColorSetTitle(colorSet: palette, title: title)
        getColorSet()
        self.collectionView.reloadData()
    }
    
    func editScroll(indexPath: IndexPath) {
        self.collectionView.scrollToItem(at: indexPath, at: .top, animated: true)
    }
    
    func pinColorSet(palette: ColorSet!) {
        Db.setPin(colorSet: palette)
        getColorSet()
        self.collectionView.reloadData()
        self.pinButtonRefresh()
    }
    
    func deleteColorSet(palette: ColorSet) {
       Db.deleteColorSet(colorSet: palette)
        getColorSet()
        self.collectionView.reloadData()
//        collorSet.remove(at: index)
//        let indexPath = IndexPath(item: index, section: 0)
//        self.collectionView.deleteItems(at: [indexPath])
       
       
    }
    
    
    
    func setcustomColor(index:Int, colorIndex:Int) {
        let palette = collorSet[index]
        let selectColor = SelectColor.color
        
        Db.updateColorSetColor(colorSet: palette, colorIndex: colorIndex, color: selectColor.hexString())
        getColorSet()
        let indexPath = IndexPath(item: index, section: 0)
        self.collectionView.reloadItems(at: [indexPath])
        
        
    }
    
    func setCellColor(color: UIColor) {
        self.delegate!.setPaletteColor(color:color)
    }
    
    
    
}
