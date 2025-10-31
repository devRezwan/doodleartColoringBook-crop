//
//  NewViewController.swift
//  ColoringBook
//
//  Created by Admin on 2017-09-25.
//  Copyright © 2017 Odyssey. All rights reserved.
//
import QuartzCore
import UIKit
import FSPagerView
import StoreKit
import MessageUI
import IronSource
import CoreImage
import SafariServices
import UserMessagingPlatform
import AdSupport
import AppTrackingTransparency



@objcMembers
public class ColoringBookAuthority: NSObject {
    public static var isAdReady : Bool = false
    
    public func setIsAdReady(isReady : Bool){
        ColoringBookAuthority.isAdReady = isReady
    }
}

@objcMembers
class NewViewController:
    UIViewController ,
    UIScrollViewDelegate ,
    FSPagerViewDataSource,
    FSPagerViewDelegate ,
    UITableViewDelegate ,
    UITableViewDataSource ,
    MFMailComposeViewControllerDelegate{
    
    //native advanced
//    var banner = GADNativeAdView()
//    var adLoader: GADAdLoader!
    
    var test = 10
    static var selfCopy = NewViewController()
    
   
    @IBOutlet var upperViewHolder: UIView!
    let scrollView = FSPagerView()
    let scrollTitle = UILabel()
    @IBOutlet var upDownButton: UIButton!
    @IBOutlet var deleteMyArtWorkButton: UIButton!
    
   
    @IBOutlet var downViewHolder: UIView!
    let tableView = UITableView()
    
    var myArtWork = [Artwork]()
    
    
    @IBOutlet weak var emptyLabel: UILabel!
    
    var isDEBUG = false
    
    
    var upperViewHolderFrameCopy = CGRect()
    var downViewHolderFrameCopy = CGRect()
    
   
    
    var startingImages = [#imageLiteral(resourceName: "bird8"),#imageLiteral(resourceName: "machinist8"),#imageLiteral(resourceName: "fashion7"),#imageLiteral(resourceName: "fun4")]
    var startingImageKeys = [String]()
    var colorsNPointsArrayForStartingImages = [[(UIColor,CGPoint,UIColor)]]()
    var dataDictionary = [String : [UIImage]]()
    
    var animalImages = [UIImage]()
    var aquaticImages = [UIImage]()
    var birdsImages = [UIImage]()
    var cultureImages = [UIImage]()
    var fantasyImages = [UIImage]()
    var funImages = [UIImage]()
    var geomatricImages = [UIImage]()
    var fashionImages  = [UIImage]()
    var machinistImages = [UIImage]()
    var mandalaImages = [UIImage]()
    var foodImages = [UIImage]()
    var skullImages = [UIImage]()
    var vacationImages = [UIImage]()
    var butterflyImages = [UIImage]()
    var flowerImages = [UIImage]()
    var zodiacImages = [UIImage]()
    var miscellaneousImages = [UIImage]()
    let lockImageView = UIImageView()
    
    
    var selectedImage:UIImage!
    var transparentImage:UIImage!
    
    func setImage(name:String)->UIImage{
        let i  = UIImage(named: name)!
        i.name = name
        return i
       
    }
    
    
   
    
    
    func buildDataDictionary(){
        butterflyImages = Array(1...14).map{setImage(name: "butterfly\($0)")}
        dataDictionary["Butterfly".localize()] = butterflyImages
        
        zodiacImages = Array(1...12).map{setImage(name: "zodiac\($0)")}
        dataDictionary["Zodiac".localize()] = zodiacImages
        
        
        
      miscellaneousImages = Array(1...8).map{setImage(name: "miscellaneous\($0)")}
       dataDictionary["Miscellaneous".localize()] = miscellaneousImages
        
        
        for i in 1...10{
            if let image = UIImage(named: "flower-\(i)"){
                image.name = "flower-\(i)"
                flowerImages.append(image)

            }
        }
        
       
        dataDictionary["Flower".localize()] = flowerImages
        
        
        
        
        for i in stride(from: 1, through: 34, by: 1){
            if let image = UIImage(named: "_animal\(i)"){
                image.name = "_animal\(i)"
                animalImages.append(image)

            }
            
            
            
            
        }
        dataDictionary["Animal".localize()] = animalImages
        
        
        
        
        for i in stride(from: 1, through: 17, by: 1){
            if let image = UIImage(named: "aquatic\(i)"){
                image.name = "aquatic\(i)"
                aquaticImages.append(image)

            }
            
             
        }
        dataDictionary["Aquatic".localize()] = aquaticImages
        
        for i in stride(from: 1, through: 27, by: 1){
            if let image = UIImage(named: "_bird\(i)"){
                image.name = "_bird\(i)"
                birdsImages.append(image)

            }
            
            
        }
        dataDictionary["Bird".localize()] = birdsImages
        
        
        for i in stride(from: 1, through: 10, by: 1){
            if let image = UIImage(named: "culture\(i)"){
                image.name = "culture\(i)"
                cultureImages.append(image)

            }
           
           
        }
        dataDictionary["Culture".localize()] = cultureImages
        
        
        
        for i in stride(from: 1, through: 15, by: 1){
            if let image = UIImage(named: "fantasy\(i)"){
                image.name = "fantasy\(i)"
                fantasyImages.append(image)

            }
           
            
        }
        dataDictionary["Fantasy".localize()] = fantasyImages
        
        
        for i in stride(from: 1, through: 17, by: 1){
            if let image = UIImage(named: "fun\(i)"){
                image.name = "fun\(i)"
                funImages.append(image)

            }
            
           
        }
        dataDictionary["Fun".localize()] = funImages
        
        
        for i in stride(from: 1, through: 13, by: 1){
            if let image = UIImage(named: "geometric\(i)"){
                image.name = "geometric\(i)"
                geomatricImages.append(image)

            }
            
            
        }
        dataDictionary["Geometric".localize()] = geomatricImages
        
        for i in stride(from: 1, through: 16, by: 1){
            if let image = UIImage(named: "fashion\(i)"){
                image.name = "fashion\(i)"
                fashionImages.append(image)

            }
           
            
        }
        dataDictionary["Fashion".localize()] = fashionImages
        
        for i in stride(from: 1, through: 12, by: 1){
            if let image = UIImage(named: "machinist\(i)"){
                image.name = "machinist\(i)"
                machinistImages.append(image)

            }
           
           
        }
        dataDictionary["Machinist".localize()] = machinistImages
        
        for i in stride(from: 1, through: 52, by: 1){
            if let image = UIImage(named: "mandala\(i)"){
                image.name = "mandala\(i)"
                mandalaImages.append(image)

            }
           
            
        }
        dataDictionary["Mandala".localize()] = mandalaImages
        
        
        for i in stride(from: 1, through: 10, by: 1){
            if let image = UIImage(named: "food\(i)"){
                image.name = "food\(i)"
                foodImages.append(image)

            }
           
            
        }
        dataDictionary["Food".localize()] = foodImages
        
        
        for i in stride(from: 1, through: 9, by: 1){
            if let image = UIImage(named: "skull\(i)"){
                image.name = "skull\(i)"
                skullImages.append(image)

            }
           
            
        }
        dataDictionary["Skull".localize()] = skullImages
        
        
        for i in stride(from: 1, through: 9, by: 1){
            if let image = UIImage(named: "vacation\(i)"){
                image.name = "vacation\(i)"
                vacationImages.append(image)

            }
           
            
        }
        dataDictionary["Vacation".localize()] = vacationImages
        
        
    }
    
    
    
    
    @IBAction func upDownButtonAction(_ sender: UIButton, forEvent event: UIEvent){
        let topSafeArea = UIApplication.shared.keyWindow?.safeAreaInsets.top ?? 0
        
        if self.upperViewHolder.center.y > self.view.frame.minY {
            UIView.animate(withDuration: 0.5 , animations: {
                
                
                self.upperViewHolder.translatesAutoresizingMaskIntoConstraints = true
                self.downViewHolder.translatesAutoresizingMaskIntoConstraints = true
                
                self.upperViewHolder.frame = CGRect(x: 0,
                                                    y: 165 + topSafeArea - self.upperViewHolderFrameCopy.height ,
                                                    width: self.upperViewHolderFrameCopy.width,
                                                    height: self.upperViewHolderFrameCopy.height)
                
                
                
                self.downViewHolder.frame = CGRect(x: 0,
                                                   y: 165 + topSafeArea ,
                                                   width: self.downViewHolderFrameCopy.width,
                                                   height: self.downViewHolderFrameCopy.height)
                
                
               
                
                
              
                
                
            } , completion :{(_:Bool) in
                UIView.animate(withDuration: 0.25) {
                    self.upDownButton.rotate(angle: 180)
                }
            })
            
          
            homeButton.isHidden = true
            
        }else{
            // If downViewHolder at top .
            
            
            UIView.animate(withDuration: 0.5 , animations: {
                self.upperViewHolder.frame = CGRect(x: 0, y: 0 , width: self.upperViewHolderFrameCopy.width, height: self.upperViewHolderFrameCopy.height)
                self.downViewHolder.frame = CGRect(x: 0, y: self.downViewHolderFrameCopy.minY , width: self.downViewHolderFrameCopy.width, height: self.downViewHolderFrameCopy.height)
                
            } , completion :{(_:Bool) in
                UIView.animate(withDuration: 0.25) { [self] in
                    self.upDownButton.rotate(angle: 180)
                    homeButton.isHidden = false
                }})
            
           
            
           
            
            
            if myArtWork.count != 0
            {
                self.emptyLabel.isHidden = true
            }else{
                self.emptyLabel.isHidden = false
            }
            
            
        }
        
        
        
        
    }
    
    @IBOutlet weak var colorItButton: UIButton!
    
    @IBAction func colorItButtonAction(_ sender: UIButton, forEvent event: UIEvent)
    {
        if currentProductKey == "Draft" && myArtWork.count < 1{
            // Do nothing
        }
        else
        {
            pagerView(scrollView, didSelectItemAt: scrollView.currentIndex)
        }
        
    }
    
    
    
  
    
    
  
    
    @IBAction func deleteButtonAction(_ sender: UIButton)
    {
        if myArtWork.count != 0
        {
            
            self.createWarningAlert()
        }
        
        
    }
    
    
    
    // MARK: -  Outlets & Action Methods in Down View
    
    @IBOutlet var button1: UIButton!
    
    @IBOutlet var button2: UIButton!
    
    @IBOutlet var button3: UIButton!
    
    @IBOutlet var button4: UIButton!
    
    var menuDidSelected = true
    
   
    func prepareButtons(forButtonNo selectedIndex : Int){
        
        if selectedIndex == 1
        {
            tableView.separatorColor = UIColor.white
            self.menuDidSelected = true
            self.button1.backgroundColor = UIColor.white
            // self.button1.setCorner(withRadius: 5)
            self.button2.backgroundColor = UIColor.white
            self.button2.setCorner(withRadius: 0)
            self.button3.backgroundColor = UIColor.white
            self.button4.backgroundColor = UIColor.white
            //=button2.currentImage
        }
        else if selectedIndex == 2
        {
            tableView.separatorColor = UIColor.white
            self.menuDidSelected = false
            self.button1.backgroundColor = UIColor.white
            self.button1.setCorner(withRadius: 0)
            self.button2.backgroundColor = UIColor.white
            //  self.button2.setCorner(withRadius: 5)
            self.button3.backgroundColor = UIColor.white
            self.button4.backgroundColor = UIColor.white
            
        }
        
        
    }
    
    @IBAction func button1Action(_ sender: UIButton, forEvent event: UIEvent)
    {
        prepareButtons(forButtonNo: 1)
        menuDidSelected = true
        tableView.reloadData()
    }
    @IBAction func button2Action(_ sender: Any, forEvent event: UIEvent)
    {
        prepareButtons(forButtonNo: 2)
        menuDidSelected = false
        tableView.reloadData()
    }
    @IBAction func button3Action(_ sender: UIButton, forEvent event: UIEvent)
    {
        DispatchQueue.main.async {
           self.performSegue(withIdentifier: "toIAP", sender: self)
        }
    }
    @IBAction func button4Action(_ sender: UIButton, forEvent event: UIEvent)
    {
        DispatchQueue.main.async {
            let vc = MoreAppsViewController()
            vc.modalPresentationStyle = .fullScreen
            self.present(vc, animated: true, completion: nil)
        }
        
    }
    
    
    
    
    
    // MARK: - Setting Up Upper View Holder
    
    func setupUpperViewHolder()
    {
        upperViewHolder.frame =  self.view.frame
        upperViewHolderFrameCopy = upperViewHolder.frame // Need for animation
        setupScrollView()
        deleteMyArtWorkButton.isHidden  = true
        
    }
    
    func setupScrollView()
    {
        let screenSize = UIScreen.main.bounds
        
        
        
        scrollView.frame.size = CGSize(width: screenSize.width, height: screenSize.width)
        //scrollView.backgroundColor = UIColor.black
        scrollView.center = upperViewHolder.center //CGPoint(x: screenSize.width/2 , y: screenSize.height/2)
        scrollView.dataSource = self
        scrollView.delegate = self
        scrollView.register(FSPagerViewCell.self, forCellWithReuseIdentifier: "cell")
        scrollView.interitemSpacing = 10
        scrollView.itemSize = CGSize(width: screenSize.width - 20 , height: screenSize.width - 20)
        
        //scrollTitle.text = "Bl"
        scrollTitle.frame = CGRect(x: 10, y: scrollView.frame.origin.y - 50 , width: screenSize.width - 20 , height: 50 )
        scrollTitle.textAlignment = NSTextAlignment.center
        scrollTitle.font = UIFont.boldSystemFont(ofSize: 18)
        //scrollTitle.backgroundColor = UIColor.gray
        
        
        upperViewHolder.addSubview(scrollTitle)
        upperViewHolder.addSubview(scrollView)
        
    }
    
    
    
    // MARK: - SettingUp Down View Holder
    
    
    
    func setupDownViewHolder(){
        
        let topSafeArea = UIApplication.shared.keyWindow?.safeAreaInsets.top ?? 0
        let bottomSafeArea = UIApplication.shared.keyWindow?.safeAreaInsets.bottom ?? 0
        
        downViewHolder.frame = CGRect(x: 0,
                                      y: 165 + topSafeArea,
                                      width: self.view.frame.width,
                                      height: self.view.frame.height - 165 - topSafeArea)
        
        downViewHolderFrameCopy = downViewHolder.frame // Need for animation
        
        // Now By Default Menu Table should be build
        tableView.frame = CGRect(x: 0, y: 60, width: downViewHolderFrameCopy.width, height: downViewHolderFrameCopy.height)
        tableView.dataSource = self
        tableView.delegate = self
        tableView.backgroundColor = .white
        downViewHolder.addSubview(tableView)
        
        tableView.contentInset.bottom = bottomSafeArea + 60
    }
    
   
    
    var startingImagesSuscribedCopy = [UIImage]()
    var startingImageKeysSubscribedCopy = [String]()
    
    var startingImagesUnsubscribedCopy = [UIImage]()
    var startingImageKeysUnsubscribedCopy = [String]()
    
    
    func startingImagesReSetup()
    {
        if ReceiptManager.isSubscribed
        {
            startingImages = startingImagesSuscribedCopy
            startingImageKeys = startingImageKeysSubscribedCopy
        }
        else if startingImagesUnsubscribedCopy.count > 0
        {
            startingImages = startingImagesUnsubscribedCopy
            startingImageKeys = startingImageKeysUnsubscribedCopy
        }
        else
        {
//            let len = startingImages.count+(Int)((Double)(startingImages.count-1)/3.0)
//            for i in stride(from: 0, through: len, by: 1){
//
//                if i%4==0 && i>0{
//                    startingImages.insert(#imageLiteral(resourceName: "whitebg"), at: i-1)
//                    startingImageKeys.insert("White", at: i-1)
//                }
//            }
            startingImagesUnsubscribedCopy = startingImages
            startingImageKeysUnsubscribedCopy = startingImageKeys
            
        }
    }
    
    func statingImagesSetUp(){
        startingImages = []
        startingImageKeys = []
        var freeImages =
            [
                animalImages[0],
                aquaticImages[0],
                butterflyImages[0],
                birdsImages[0],
                cultureImages[0],
                fantasyImages[0],
                flowerImages[0],
                funImages[0],
                geomatricImages[0],
                fashionImages[0],
                machinistImages[0],
                mandalaImages[0],
                foodImages[0],
                skullImages[0],
                vacationImages[0],
                zodiacImages[0],
                miscellaneousImages[0]
            ]
        
        var freeImageKeys =
            [
                "Animal".localize(),
                "Aquatic".localize(),
                "Butterfly".localize(),
                "Bird".localize(),
                "Culture".localize(),
                "Fantasy".localize(),
                "Flower".localize(),
                "Fun".localize(),
                "Geometric".localize(),
                "Fashion".localize(),
                "Machinist".localize(),
                "Mandala".localize(),
                "Food".localize(),
                "Skull".localize(),
                "Vacation".localize(),
                "Zodiac".localize(),
                "Miscellaneous".localize()
            ]
        
        
        for _ in freeImages
        {
            let A = Int.random(lower: 0, freeImages.count - 1 )
            let B = Int.random(lower: 0, freeImages.count - 1 )
            
            let tempImage = freeImages[A]
            freeImages[A] = freeImages[B]
            freeImages[B] = tempImage
            
            let tempImageKeys = freeImageKeys[A]
            freeImageKeys[A] =  freeImageKeys[B]
            freeImageKeys[B] = tempImageKeys
            
        }
        
        startingImages +=  freeImages
        startingImageKeys += freeImageKeys
        
        startingImages += animalImages.filter{ $0 != animalImages[0] }
        startingImageKeys += [String](repeating:  "Animal".localize() , count: animalImages.count - 1 )
        
        startingImages += aquaticImages.filter{ $0 != aquaticImages[0] }
        startingImageKeys += [String](repeating: "Aquatic".localize() , count: aquaticImages.count - 1 )
        
        startingImages += butterflyImages.filter{ $0 != butterflyImages[0] }
        startingImageKeys += [String](repeating: "Butterfly".localize() , count: butterflyImages.count - 1 )
        
        startingImages += birdsImages.filter{ $0 != birdsImages[0] }
        startingImageKeys += [String](repeating: "Bird".localize() , count: birdsImages.count - 1 )
        
        startingImages += cultureImages.filter{ $0 != cultureImages[0] }
        startingImageKeys += [String](repeating: "Culture".localize() , count: cultureImages.count - 1 )
        
        startingImages += fantasyImages.filter{ $0 != fantasyImages[0] }
        startingImageKeys += [String](repeating: "Fantasy".localize() , count: fantasyImages.count - 1 )
        
        
        startingImages += flowerImages.filter{ $0 != flowerImages[0] }
        startingImageKeys += [String](repeating: "Flower".localize() , count: flowerImages.count - 1 )
        
        startingImages += funImages.filter{ $0 != funImages[0] }
        startingImageKeys += [String](repeating: "Fun".localize() , count: funImages.count - 1 )
        
        startingImages += geomatricImages.filter{ $0 != geomatricImages[0] }
        startingImageKeys += [String](repeating: "Geometric".localize() , count: geomatricImages.count - 1 )
        
        startingImages += fashionImages.filter{ $0 != fashionImages[0] }
        startingImageKeys += [String](repeating: "Fashion".localize() , count: fashionImages.count - 1 )
        
        startingImages += machinistImages.filter{ $0 != machinistImages[0] }
        startingImageKeys += [String](repeating:  "Machinist".localize() , count: machinistImages.count - 1 )
        
        startingImages += mandalaImages.filter{ $0 != mandalaImages[0] }
        startingImageKeys += [String](repeating:   "Mandala".localize() , count:  mandalaImages.count - 1 )
        
        startingImages += foodImages.filter{ $0 != foodImages[0] }
        startingImageKeys += [String](repeating:   "Food".localize() , count:  foodImages.count - 1 )
        
        startingImages += skullImages.filter{ $0 != skullImages[0] }
        startingImageKeys += [String](repeating:   "Skull".localize() , count:  skullImages.count - 1 )
        
        startingImages += vacationImages.filter{ $0 != vacationImages[0] }
        startingImageKeys += [String](repeating:   "Vacation".localize() , count:  vacationImages.count - 1 )
        
        startingImages += zodiacImages.filter{ $0 != zodiacImages[0] }
        startingImageKeys += [String](repeating:   "Zodiac".localize() , count:  zodiacImages.count - 1 )
        
        startingImages += miscellaneousImages.filter{ $0 != miscellaneousImages[0] }
        startingImageKeys += [String](repeating:   "Miscellaneous".localize() , count:  miscellaneousImages.count - 1 )
        
        
        for _ in startingImages
        {
            let A = Int.random(lower: 13, startingImages.count - 1 )
            let B = Int.random(lower: 13, startingImages.count - 1 )
            
            let tempImage = startingImages[A]
            startingImages[A] = startingImages[B]
            startingImages[B] = tempImage
            
            let tempImageKeys = startingImageKeys[A]
            startingImageKeys[A] = startingImageKeys[B]
            startingImageKeys[B] = tempImageKeys
        }
        startingImagesSuscribedCopy = startingImages
        startingImageKeysSubscribedCopy = startingImageKeys
        
        print(startingImages.count)
        if !ReceiptManager.isSubscribed{
            
//            let len = startingImages.count+(Int)((Double)(startingImages.count-1)/3.0)
//
//            for i in stride(from: 0, through: len, by: 1){
//                if (i)%4==0 && i>0 {
//
//                    startingImages.insert(#imageLiteral(resourceName: "whitebg"), at: i-1)
//                    startingImageKeys.insert("White", at: i-1)
//                }
//
//            }
            startingImagesUnsubscribedCopy = startingImages
            startingImageKeysUnsubscribedCopy = startingImageKeys
            
        }
        
        
    }
    
    // MARK: - Google AdMob
 

   
    var interstitialAd: LPMInterstitialAd! = nil
     var isAdLoading = false
    
    //native advanced
    
    var heightConstraint : NSLayoutConstraint?
    var homeButton:UIButton!
  
    
   
    
    
    var isadRemoved = false
   
    
    func getCurrentTitle() -> String
    {
        switch currentProductKey
        {
        case "" :
            if startingImageKeys[self.scrollView.currentIndex] == "White"
            {
                return " "
            }
            return startingImageKeys[self.scrollView.currentIndex]
        case "White": return " "
        case "Draft": return "My Artworks"
        default: return currentProductKey
        }
    }
    
    func executionTimeInterval(block: () -> ()) -> CFTimeInterval
    {
        let start = CACurrentMediaTime()
        block();
        let end = CACurrentMediaTime()
        return end - start
    }
    
    var indexPath: IndexPath!
    
    override func viewDidLoad(){
        super.viewDidLoad()
        prepareTableLabels()
        DispatchQueue.main.asyncAfter(deadline: .now()+0.2){
            self._viewDidLoad()
        }
    }
    func _viewDidLoad(){
       
       
        emptyLabel.isHidden = true
        emptyLabel.text = "No Artwork Found".localize()
        emptyLabel.textColor = .black
        
        setupUpperViewHolder()
        downViewHolder.center = CGPoint(x: 0, y: 0)
        buildDataDictionary()
        statingImagesSetUp()
        NewViewController.selfCopy = self
        prepareTableLabels()
        
        scrollTitle.text = self.getCurrentTitle()
        scrollTitle.textColor = .black
        removeAllRewardImage()
        
       
        
        let topSafeArea = UIApplication.shared.windows.first!.safeAreaInsets.top
        homeButton = UIButton(frame: CGRect(x: view.frame.width - 50, y: topSafeArea, width: 50, height: 50))
        homeButton.setImage(UIImage(named: "home"), for: .normal)
       
        homeButton.addTarget(self, action: #selector(reloadHome2), for: .touchUpInside)
        view.addSubview(homeButton)
       
        tableView.showsVerticalScrollIndicator = false
        
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(self.expired(notification :)),
            name: NSNotification.Name.init("FixPurchasedOrNot"),
            object: nil
        )
        
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(self.reloadFSPagerView),
            name: NSNotification.Name.init("reloadFSPagerView"),
            object: nil
        )
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(self.open),
            name: NSNotification.Name.init("open"),
            object: nil
        )
        
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(self.rr),
            name: NSNotification.Name.init("rr"),
            object: nil
        )
        
        
        //RAFSAN
        
        DispatchQueue.main.asyncAfter(deadline: .now()+0.5){
            if !ReceiptManager.isSubscribed {
                
                if !AppTracking.isCalled(){
                    DispatchQueue.main.async {
                       self.performSegue(withIdentifier: "toIAP", sender: self)
                    }
                }
                else{
                    if ColoringBookAuthority.isAdReady{
//                        self.showAdMobBanner()
//                        self.createAndLoadInterstital(adDestination: .NewViewController_AfterSelectingArtWork)
                        self.loadRewardedAd()
                        print("ColoringBookAuthority.isAdReady = \(ColoringBookAuthority.isAdReady) [Ads Loaded]")
                    }
                    else{
                        print("ColoringBookAuthority.isAdReady = \(ColoringBookAuthority.isAdReady) [No Ads loaded]")
                    }
                    
                }
            }
        }

        
       
       
        
        
        if UserDefaults.standard.bool(forKey: "EUAlert"){
            NotificationCenter.default.addObserver(
                self,
                selector: #selector(self.isUpdate),
                name: UpdateApp.update,
                object: nil)
           
        }
        
        NotificationCenter.default.addObserver(
                    self,
                    selector: #selector(euAlert),
                    name: Notification.Name(rawValue: "EuAlertMessage"),
                    object: nil)
                
        NotificationCenter.default.addObserver(
                    self,
                    selector: #selector(checkAppbackgroundUpdate),
                    name: UpdateApp.updateBackground,
                    object: nil)
        
        DispatchQueue.main.asyncAfter(deadline: .now()+1) {
           // self.checkAppUpdate()
        }
        
        
       

        
    }
    
    func updateAlert(){
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(self.isUpdate),
            name: UpdateApp.update,
            object: nil)
    }
    
    
    @objc func euAlert(){
      self.checkEuPermission{_ in
            
//            self.showAdMobBanner()
            ColoringBookAuthority.isAdReady = true
            
            if !UserDefaults.standard.bool(forKey: "EUAlert"){
                self.updateAlert()
                UserDefaults.standard.setValue(true, forKey: "EUAlert")
                
            }
            
        }
        
    }
    
    @objc func reloadHome2(sender: UIButton!){
        dismiss(animated: true)
    }
    @objc func reloadHome(sender: UIButton!){
            print("isSubscribed --> \(ReceiptManager.isSubscribed)")
            let secondViewController = self.storyboard?.instantiateViewController(withIdentifier: "NewViewController") as! NewViewController
            secondViewController.modalPresentationStyle = .fullScreen
            self.present(secondViewController, animated: false, completion: nil)
        
        
    }
    
    
    
    var didViewAppeared = false
    override func viewDidAppear(_ animated: Bool)
    {
        // Cause It works perfect here . Storyboard load here .
        button1.imageView?.contentMode = .scaleAspectFit
        button2.imageView?.contentMode = .scaleAspectFit
        button3.imageView?.contentMode = .scaleAspectFit
        button4.imageView?.contentMode = .scaleAspectFit
        
        if !didViewAppeared
        {   prepareButtons(forButtonNo: 1)
            setupDownViewHolder()
            didViewAppeared = true
        }
        print("View Did Appear")
    }
    
    override func viewWillAppear(_ animated: Bool){
       
        
        print("View Wil Appear")
        
    }
    
    
    override func viewWillDisappear(_ animated: Bool)
    {
        print("View Wil DisAppear")
    }
    
    override func didReceiveMemoryWarning(){
        super.didReceiveMemoryWarning()
      
    }
    
    func goToColorViewController(_ id:Int){
        
        showActivityIndicator()
        DispatchQueue.global(qos: .background).async { [self] in
            
            print("(*) = (currentProductKey)")
            
            if currentProductKey == "Draft"{
                let image = startingImages[scrollView.currentIndex]
                selectedImage = image
                transparentImage = UIImage(named: myArtWork[scrollView.currentIndex].name)
                
            }else{
                let image = startingImages[scrollView.currentIndex]
                selectedImage = image.addWhitePixels()
                transparentImage = image
            }
            
            DispatchQueue.main.async {
                hideActivityIndicator()
                if !ReceiptManager.isSubscribed && AppTracking.isCalled(){
                    
                    if ColoringBookAuthority.isAdReady{
                        self.showInterstitial()
                    }
                    else{
                        self.didDismissInterstitial()
                    }
                    
                }
                else{
                    self.didDismissInterstitial()
                }
            }
           
            
  
            
        }
        
      
        
       
    }
    
    func goToColorViewController_PRO(){
        showActivityIndicator()
        DispatchQueue.global(qos: .background).async { [self] in
            
            print("(*) = (currentProductKey)")
            
            if currentProductKey == "Draft"{
                let image = startingImages[scrollView.currentIndex]
                selectedImage = image
                transparentImage = UIImage(named: myArtWork[scrollView.currentIndex].name)
                
            }else{
                let image = startingImages[scrollView.currentIndex]
                selectedImage = image.addWhitePixels()
                transparentImage = image
            }
            
            DispatchQueue.main.async {
                hideActivityIndicator()
                didDismissInterstitial()
            }
           
            
  
            
        }
        
      
        
       
    }

    
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?){
       
        
        if segue.identifier == "toColor"{
            test = 1
            if let target = segue.destination as? ColorViewController{
                target.vc = self
                target.transparentImage = transparentImage
                target.dataImage = selectedImage
                if let str = transparentImage{
                    target.imageName = str.name
                }
                else{
                    target.imageName = "transparentImage.name"
                }
                if currentProductKey == "Draft"{
                    let colorsNPoints = colorsNPointsArrayForStartingImages[scrollView.currentIndex]
                    
                    let colorsMutableArray = NSMutableArray()
                    let locationMutableArray = NSMutableArray()
                    let colorsMutableArrayPre = NSMutableArray()
                    
                    for each in colorsNPoints{
                        colorsMutableArray.add(each.0)
                        locationMutableArray.add(each.1)
                        colorsMutableArrayPre.add(each.2)
                        
                    }
                    
                    target.locations = locationMutableArray
                    target.colors = colorsMutableArray
                    target.colorsPre = colorsMutableArrayPre
                    
                    target.database = myArtWork[scrollView.currentIndex]
                    target.indicator = "Draft"
                    target.imageName = myArtWork[scrollView.currentIndex].name
                    
                    
                }
                
                
            }
            
        }
        else if segue.identifier == "toIAP"{
           
            
        }
        
        
        
    }
    
    
    
    
    
    
    
    // MARK: - FSPager View Delegates
    
    var currentProductKey = ""
    
    public func numberOfItems(in pagerView: FSPagerView) -> Int{
        return startingImages.count
    }
    
    
    
    
    
    
    func add( view child :UIView , on mother  : UIView )
    {
        mother.addSubview(child)
    }
    
    
    
    public func pagerView(_ pagerView: FSPagerView, cellForItemAt index: Int) -> FSPagerViewCell{
        self.emptyLabel.isHidden =  startingImages.count != 0
        
        //previousCell.imageView?.removeFromSuperview()
        let cell = pagerView.dequeueReusableCell(withReuseIdentifier: "cell", at: index)
        cell.imageView?.backgroundColor = .white
        cell.imageView?.image = self.startingImages[index].resize(targetSize: CGSize(width: 600, height: 600))
        
        let v1 = UIImageView()
        v1.frame = CGRect(x: 0 , y: -5, width: 50 , height: 50)
        v1.image = #imageLiteral(resourceName: "coloring-image-lock")
        
        let lockImageView = UIView(frame: CGRect(x: cell.frame.width - 50 , y: 0, width: 50 , height: 50))
        lockImageView.clipsToBounds = true
        
        
        if unlockUI(index: index){
            cell.addSubview(lockImageView)
        }else{
            for view in cell.subviews{
                if view.tag == 100{
                    print("-------------------12")
                    view.removeFromSuperview()
                }
                if view.tag == 200{
                    print("-------------------11")
                    view.removeFromSuperview()
                }

            }
        }
       
        
        
        lockImageView.addSubview(v1)
        lockImageView.tag = 100
        lockImageView.isHidden = true
       print("-------------------6")
//        let adView = UIView(frame: CGRect(x: 0 , y: 0, width: cell.frame.width , height: cell.frame.height))
//        banner.frame = adView.bounds
//       // adView.layer.cornerRadius = 20
//        adView.clipsToBounds = true
//        adView.tag = 2020
        if !ReceiptManager.isSubscribed{
            if (startingImageKeys[index] == "White"){
//                cell.addSubview(adView)
//                adView.addSubview(banner)
//                adView.isHidden = false
            }else{
                for view in cell.subviews{
                    if view.tag == 2020{
                        view.removeFromSuperview()
                    }
                    
                    
                }
            }
        }else{
            for view in cell.subviews{
                if view.tag == 2020{
                    view.removeFromSuperview()
                }
                
                
            }
        }
        
        if (index >= 13 && isFirstTimeLoad){
            lockImageView.tag = 200
           // print("-------------------155")
        }
        

        
        
        
        if ReceiptManager.isSubscribed{
            print("tada --->> hidden")
            lockImageView.isHidden = true
           // adView.isHidden = true
           // print("-------------------7")
            
           
        }
        else{
            if(scrollTitle.text == "My Artworks".localize()){
                lockImageView.isHidden = true
            }else{
                if index > 0{
                    if unlockUI(index: index){
                        lockImageView.isHidden = false
                    }else{
                        lockImageView.isHidden = true
                    }
                    
                   
                   // print("-------------------2")
                }
                else{
                    lockImageView.isHidden = true
                    //print("-------------------1")

                }
            }
            
            
//            if startingImageKeys[index] == "White"{
//                adView.isHidden = false
//                lockImageView.isHidden = true
//            }else{
//                adView.isHidden = true
//                lockImageView.isHidden = false
//
//            }
            
            
            
        }
        
        
        
        
        
        
        cell.imageView?.setCorner(withRadius: 5.0)
        
        return cell
    }
    
    
    func unlockUI(index: Int)->Bool{
        if let name = startingImages[index].name{
            let vc  = ProAlertViewController()
           
            if isOpenRewardImage(name: name){
                return false
            }else{
                return true
            }
            
            
//            if eimage == "butterfly2"{
//                return false
//            }else{
//               return true
//            }
        }else{
            return true
        }
    }
    
    
    
    func pagerView(_ pagerView: FSPagerView, shouldHighlightItemAt index: Int) -> Bool
    {
        return true
    }
    
    
    
    func pagerView(_ pagerView: FSPagerView, didHighlightItemAt index: Int)
    {
        
    }
    
    func pagerView(_ pagerView: FSPagerView, shouldSelectItemAt index: Int) -> Bool{
       return true
    }
    
    
    
    
    var isFirstTimeLoad : Bool = true
    func pagerView(_ pagerView: FSPagerView, didSelectItemAt index: Int)
    {
        
        print("----index \(index)")
        if Reachability.isConnectedToNetwork(){
            
            
            var freeIndex = 0
            if currentProductKey == ""{
                freeIndex = 12
                if ReceiptManager.isSubscribed{
                    freeIndex = 300
                }
            }
            
            if (index <= freeIndex) || (currentProductKey == "Draft") {
                if self.upperViewHolder.center.y < self.view.frame.minY
                {
                    // If downViewHolder at down .
                    UIView.animate(
                        withDuration: 0.5 ,
                        animations:
                            {
                                self.upperViewHolder.frame = CGRect(
                                    x: 0,
                                    y: 0 ,
                                    width: self.upperViewHolderFrameCopy.width,
                                    height: self.upperViewHolderFrameCopy.height
                                )
                                self.downViewHolder.frame = CGRect(
                                    x: 0,
                                    y: self.downViewHolderFrameCopy.minY ,
                                    width: self.downViewHolderFrameCopy.width,
                                    height: self.downViewHolderFrameCopy.height
                                )
                            } ,
                        completion :
                            {
                                (_:Bool) in
                                UIView.animate(
                                    withDuration: 0.25,
                                    animations:
                                        {
                                            self.upDownButton.rotate(angle: 180)
                                        },
                                    completion :
                                        {
                                            (_:Bool) in
                                            
                                            if !ReceiptManager.isSubscribed && AppTracking.isCalled(){
                                                
                                                if ColoringBookAuthority.isAdReady{
                                                    //self.showInterstitial()
                                                    self.goToColorViewController(1)
                                                    print("ColoringBookAuthority.isAdReady = \(ColoringBookAuthority.isAdReady) [Ads Called]")
                                                }
                                                else{
                                                    self.didDismissInterstitial()
                                                    
                                                    print("ColoringBookAuthority.isAdReady = \(ColoringBookAuthority.isAdReady) [No Ads Called]")
                                                }
                                                
                                            }else{
                                                self.goToColorViewController_PRO()
                                            }
                                            
                                        }
                                )
                            }
                    )
                    
                }
                else{
                    
                    if !ReceiptManager.isSubscribed && AppTracking.isCalled(){
                        
                        if ColoringBookAuthority.isAdReady{
                            //self.showInterstitial()
                          
                            if !(startingImageKeys[index] == "White"){
                                self.goToColorViewController(2)
                            }
                            
                            
                            print("ColoringBookAuthority.isAdReady = \(ColoringBookAuthority.isAdReady) [Ads Called]")
                        }
                        else{
                            self.goToColorViewController(3)
                           // self.didDismissInterstitial()
                            
                            print("ColoringBookAuthority.isAdReady = \(ColoringBookAuthority.isAdReady) [No Ads Called]2")
                        }
                        
                    }else{
                        self.goToColorViewController_PRO()
                    }
                    
                    
                }
            }
            else{
                
                if self.upperViewHolder.center.y < self.view.frame.minY{
                    
                    UIView.animate(
                        withDuration: 0.5 ,
                        animations:
                            {
                                self.upperViewHolder.frame = CGRect(
                                    x: 0,
                                    y: 0 ,
                                    width: self.upperViewHolderFrameCopy.width,
                                    height: self.upperViewHolderFrameCopy.height
                                )
                                self.downViewHolder.frame = CGRect(
                                    x: 0,
                                    y: self.downViewHolderFrameCopy.minY ,
                                    width: self.downViewHolderFrameCopy.width,
                                    height: self.downViewHolderFrameCopy.height
                                )
                                
                            } ,
                        completion :
                            {
                                (_:Bool) in
                                UIView.animate(
                                    withDuration: 0.25,
                                    animations:
                                        {
                                            self.upDownButton.rotate(angle: 180)
                                        } ,
                                    completion :
                                        {
                                            (_:Bool) in
                                            if !ReceiptManager.isSubscribed
                                            {
                                                self.openProAlert()
                                            }
                                            else{
                                                self.rewardedAdd()
                                                self.goToColorViewController(4)
                                            }
                                            
                                        }
                                )
                                
                            }
                    )
                    
                }else{
                    if !ReceiptManager.isSubscribed{
                        openProAlert()
                    }else{
                        rewardedAdd()
                        goToColorViewController(5)
                    }
                }
            }
            scrollView.deselectItem(at: index, animated: true)
            
        }
        else{
            //Alert.offline(vc: self)
            
            if !ReceiptManager.isSubscribed{
                self.scrollView.deselectItem(at: index, animated: true)
                Alert.offline(vc: self) {
                    self.performSegue(withIdentifier: "toIAP", sender: self)
                }

            }
            else{
                
                
                var freeIndex = 0
                if currentProductKey == ""
                {
                    freeIndex = 12
                    if ReceiptManager.isSubscribed
                    {
                        freeIndex = 300
                    }
                }
                
                if (index <= freeIndex) || (currentProductKey == "Draft")
                {
                    if self.upperViewHolder.center.y < self.view.frame.minY
                    {
                        // If downViewHolder at down .
                        UIView.animate(
                            withDuration: 0.5 ,
                            animations:
                                {
                                    self.upperViewHolder.frame = CGRect(
                                        x: 0,
                                        y: 0 ,
                                        width: self.upperViewHolderFrameCopy.width,
                                        height: self.upperViewHolderFrameCopy.height
                                    )
                                    self.downViewHolder.frame = CGRect(
                                        x: 0,
                                        y: self.downViewHolderFrameCopy.minY ,
                                        width: self.downViewHolderFrameCopy.width,
                                        height: self.downViewHolderFrameCopy.height
                                    )
                                } ,
                            completion :
                                {
                                    (_:Bool) in
                                    UIView.animate(
                                        withDuration: 0.25,
                                        animations:
                                            {
                                                self.upDownButton.rotate(angle: 180)
                                            },
                                        completion :
                                            {
                                                (_:Bool) in
                                                
                                                if !ReceiptManager.isSubscribed && AppTracking.isCalled(){
                                                    
                                                    if ColoringBookAuthority.isAdReady{
                                                        //self.showInterstitial()
                                                        self.goToColorViewController(9)
                                                        print("ColoringBookAuthority.isAdReady = \(ColoringBookAuthority.isAdReady) [Ads Called]")
                                                    }
                                                    else{
                                                        self.didDismissInterstitial()
                                                        
                                                        print("ColoringBookAuthority.isAdReady = \(ColoringBookAuthority.isAdReady) [No Ads Called]")
                                                    }
                                                    
                                                }else{
                                                    self.goToColorViewController_PRO()
                                                }
                                                
                                            }
                                    )
                                }
                        )
                        
                    }
                    else
                    {
                        
                        if !ReceiptManager.isSubscribed && AppTracking.isCalled(){
                            
                            if ColoringBookAuthority.isAdReady{
                                //self.showInterstitial()
                                self.goToColorViewController(6)
                                print("ColoringBookAuthority.isAdReady = \(ColoringBookAuthority.isAdReady) [Ads Called]")
                            }
                            else{
                                self.didDismissInterstitial()
                                
                                print("ColoringBookAuthority.isAdReady = \(ColoringBookAuthority.isAdReady) [No Ads Called]")
                            }
                            
                        }else{
                            self.goToColorViewController_PRO()
                        }
                        
                        
                    }
                }
                else{
                    
                    if self.upperViewHolder.center.y < self.view.frame.minY{
                        
                        UIView.animate(
                            withDuration: 0.5 ,
                            animations:
                                {
                                    self.upperViewHolder.frame = CGRect(
                                        x: 0,
                                        y: 0 ,
                                        width: self.upperViewHolderFrameCopy.width,
                                        height: self.upperViewHolderFrameCopy.height
                                    )
                                    self.downViewHolder.frame = CGRect(
                                        x: 0,
                                        y: self.downViewHolderFrameCopy.minY ,
                                        width: self.downViewHolderFrameCopy.width,
                                        height: self.downViewHolderFrameCopy.height
                                    )
                                    
                                } ,
                            completion :
                                {
                                    (_:Bool) in
                                    UIView.animate(
                                        withDuration: 0.25,
                                        animations:
                                            {
                                                self.upDownButton.rotate(angle: 180)
                                            } ,
                                        completion :
                                            {
                                                (_:Bool) in
                                                if !ReceiptManager.isSubscribed{
                                                    self.openProAlert()
                                                }
                                                else{
                                                    self.rewardedAdd()
                                                    self.goToColorViewController(7)
                                                }
                                                
                                            }
                                    )
                                    
                                }
                        )
                        
                    }else{
                        if !ReceiptManager.isSubscribed{
                            openProAlert()
                        }else{
                            rewardedAdd()
                            goToColorViewController(8)
                        }
                    }
                }
                scrollView.deselectItem(at: index, animated: true)
                
            }
        }
      
        
        
    }
    
    @objc func rr(){
        print("----------->> rr")
        self.scrollView.reloadData()
        self.tableView.reloadData()
    }
    
 
    
    func openProAlert(){
       
        DispatchQueue.main.async { [self] in
            
            let image = startingImages[scrollView.currentIndex]
           
            transparentImage = image
            
            let vc  = ProAlertViewController()
            vc.modalPresentationStyle = .overCurrentContext
            if isOpenRewardImage(name: image.name){
                didDismissInterstitial()
            }else{
                self.present(vc, animated: false)
            }
            
            vc.lodeImage = {
                self.selectedImage = image.addWhitePixels()
            }
           
           
            
            vc.proActionCall = {
                vc.dismiss(animated: true) {
                    self.performSegue(withIdentifier: "toIAP", sender: self)
                }
                
            }
            
            vc.unlockActionCall = {
                print("Unlocak action")
                vc.dismiss(animated: true) {
                    vc.startTimmer { count in
                        if count <= 3{
                            if false{
                                self.saveRewardImage(name: image.name, index: count)
                               
                                self.showRewardedAd()
                            }else{
                                self.loadRewardedAd()
                                let ProCount = "PROKEYCount"
                                let count =  UserDefaults.standard.integer(forKey: ProCount)
                                let i = count - 1
                                UserDefaults.standard.set(i, forKey: ProCount)
                                
                                
                                Alert.info(title: "Failed!".localize(), message: "Something wrong with the internet connection. Check your network settings and try again.".localize(), vc: self)
                            }
                           
                            
                          
                           
                            
                        }else{
                            Alert.dailyLimit(vc: self) {
                                self.performSegue(withIdentifier: "toIAP", sender: self)
                            }
                        }
                    }
                    
                }
                
            }
        }
       
    }
    
    
    func rewardedAdd(){
        
        if !ReceiptManager.isSubscribed {
              
        }
    }
    
    
    
    func pagerView(_ pagerView: FSPagerView, willDisplay cell: FSPagerViewCell, forItemAt index: Int)
    {
        if index < 1{
            for view in cell.subviews{
                if view.tag == 100{
                   // print("-------------------12")
                    view.removeFromSuperview()
                }
                if view.tag == 200{
                 //   print("-------------------11")
                    view.removeFromSuperview()
                }

            }
        }
        
        if isFirstTimeLoad{
            for view in cell.subviews{
                if view.tag == 100{
                  //  print("-------------------13")
                    view.removeFromSuperview()
                }
                if index >= 13 {

                }
                else{
                    if view.tag == 200{
                        print("-------------------14")
                        view.removeFromSuperview()
                    }
                }
            }
        }
        
        if(scrollTitle.text == "My Artworks".localize()){
            for view in cell.subviews{
                if view.tag == 100{
                    print("-------------------16")
                    view.removeFromSuperview()
                }
            }
        }
        
        
        if ReceiptManager.isSubscribed{
            for view in cell.subviews{
                if view.tag == 100 || view.tag == 200{
                    print("-------------------15")
                    view.removeFromSuperview()
                }
            }
        }
        
    }
    
    func pagerView(_ pagerView: FSPagerView, didEndDisplaying cell: FSPagerViewCell, forItemAt index: Int)
    {
        // ReceiptManager.isSubscribed
        // reloadNowCheck()
        
    }
    func pagerViewWillBeginDragging(_ pagerView: FSPagerView)
    {
        
    }
    
    func pagerViewWillEndDragging(_ pagerView: FSPagerView, targetIndex: Int)
    {
        
    }
    func pagerViewDidScroll(_ pagerView: FSPagerView)
    {
        //        pagerView.currentIndex % 3 == 0 && pagerView.currentIndex > 0 && (currentProductKey != "Draft") && !ReceiptManager.isSubscribed
        
        if false{
            
            DispatchQueue.main.async
            {
                UIView.animate(
                    withDuration: 0.3,
                    animations:
                        {
                            self.colorItButton.alpha = 0
                        }
                )
            }
        }
        else
        {
            DispatchQueue.main.async
            {
                UIView.animate(
                    withDuration: 0.3,
                    animations:
                        {
                            self.colorItButton.alpha = 1
                        }
                )
            }
        }
        //------------ ScrollTitle Fixing ----------------
        
        DispatchQueue.main.async
        {
            UIView.animate(
                withDuration: 0.3,
                animations:
                    {
                        self.scrollTitle.text = self.getCurrentTitle()
                    }
            )
        }
    }
    
    func pagerViewDidEndScrollAnimation(_ pagerView: FSPagerView)
    
    {
        
    }
    func pagerViewDidEndDecelerating(_ pagerView: FSPagerView)
    
    {
        
    }
    
    
    // MARK: - Table View Delegates and DataSources
    
    
    let menuSections = ["ARTWORKS".localize() , "CATEGORIES".localize()]
    let menuRow1 = ["My Artworks".localize()]
    let menuRow1Icons = [#imageLiteral(resourceName: "my-artwork")]
    let menuRow2 = [
        "Animal".localize(),
        "Aquatic".localize(),
        "Bird".localize(),
        "Butterfly".localize(),
        "Culture".localize(),
        "Fantasy".localize(),
        "Fashion".localize(),
        "Flower".localize(),
        "Food".localize(),
        "Fun".localize(),
        "Geometric".localize(),
        "Machinist".localize(),
        "Mandala".localize(),
        "Skull".localize(),
        "Vacation".localize(),
        "Zodiac".localize(),
        "Miscellaneous".localize(),
        
    ]
    let menuRow2Icons = [
        UIImage(named: "animal")!,
        UIImage(named: "aquatic")!,
        UIImage(named: "bird")!,
        UIImage(named: "butterfly")!,
        UIImage(named: "culture")!,
        UIImage(named: "fantasy")!,
        UIImage(named: "fashion")!,
        UIImage(named: "flower")!,
        UIImage(named: "food")!,
        UIImage(named: "fun")!,
        UIImage(named: "geomatric")!,
        UIImage(named: "machinist")!,
        UIImage(named: "mandala")!,
        UIImage(named: "skull")!,
        UIImage(named: "vacation")!,
        UIImage(named: "zodiac")!,
        UIImage(named: "miscellaneous")!,
        
    ]
    var menu = [(rowNames : [String], rowIcons : [UIImage])]()
    
    
    
    let settingSectionHeaders = ["HELP & SUPPORT".localize()/*,"FOLLOW US ON".localize()*/]
    let settingRow1 = ["Help".localize()]
    let settingRow1Icons = [#imageLiteral(resourceName: "settings-help")]
    let settingRow2 = ["Tutorial".localize(),"Help".localize(),"Tell A Friend".localize(),"Contact Us".localize(),"Share This App".localize(),"Give Us A Review".localize(),"Privacy Policy".localize(),"Terms of Use".localize()]
    let settingRow2Icons = [#imageLiteral(resourceName: "settings-tutorial"),#imageLiteral(resourceName: "settings-help"),#imageLiteral(resourceName: "settings-tell-a-friend"),#imageLiteral(resourceName: "settings-contact-us"),#imageLiteral(resourceName: "settings-share-app"),#imageLiteral(resourceName: "settings-review"),#imageLiteral(resourceName: "settings-privacy"),#imageLiteral(resourceName: "settings-terms")]
    //let settingRow3 = ["Facebook".localize(),"Twitter".localize(),"Instagram".localize(),"LinkedIn".localize()]
    //let settingRow3Icons = [#imageLiteral(resourceName: "settings-facebook"),#imageLiteral(resourceName: "settings-twitter"),#imageLiteral(resourceName: "settings-instagram"),#imageLiteral(resourceName: "settings-linkedin")]
    var setting = [(rowNames : [String], rowIcons : [UIImage])]()
    
    
    
    func prepareTableLabels()
    {
        
        print("-----------LL")
        menu = [(menuRow1,menuRow1Icons),(menuRow2,menuRow2Icons)]
        setting = [(settingRow2,settingRow2Icons)/*,(settingRow3,settingRow3Icons)*/]
    }
    
    
    func numberOfSections(in tableView: UITableView) -> Int
    {
        self.tableView.tableFooterView = UIView()
        
        if !menuDidSelected
        {
            return setting.count
        }
        else
        {
            return menuSections.count
        }
        
    }
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int
    {
        
        
        if !menuDidSelected
        {
            return setting[section].rowNames.count
        }
        else
        {
            print(section)
            print(menu)
            return menu[section].rowNames.count
        }
        
    }
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat
    {
        return 60
    }
    
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell
    {
        
        
        let cell = Bundle.main.loadNibNamed("MenuViewCell", owner: self, options: nil)?.first as! MenuViewCell
        cell.iconLeftInset.constant = self.tableView.separatorInset.left
        if !menuDidSelected
        {
            cell.title.text = setting[indexPath.section].rowNames[indexPath.row]
            cell.title.textColor = .black
            cell.icon.image = setting[indexPath.section].rowIcons[indexPath.row]
            return cell
        }
        else
        {
            let itemName = menu[indexPath.section].rowNames[indexPath.row]
            cell.title.text = itemName
            cell.title.textColor = .black
            cell.icon.image = menu[indexPath.section].rowIcons[indexPath.row] //UIImage(named: itemName + ".png")
            return cell
        }
        
    }
    
    func tableView(_ tableView: UITableView, willDisplayHeaderView view: UIView, forSection section: Int) {
        guard let tableView = view as? UITableViewHeaderFooterView else { return }
        tableView.contentView.backgroundColor = UIColor(displayP3Red: 193/255, green: 193/255, blue: 193/255, alpha: 1)
        tableView.textLabel?.textColor = .white
    }
    
    func tableView(_ tableView: UITableView, titleForHeaderInSection section: Int) -> String? {
        if !menuDidSelected
        {
            return settingSectionHeaders[section]
        }
        else{
            
            return menuSections[section]
        }
    }
    
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        print("------ \(indexPath.row)")
        // lock image view Show and hide
        if !ReceiptManager.isSubscribed {
            if indexPath.section == 0 {
                lockImageView.isHidden = true
              //  print("-------------------4")
            }else{
                lockImageView.isHidden = false
              //  print("-------------------5")
            }
        }
        
        
        
        // MARK: - Settings Table
        tableView.deselectRow(at: indexPath, animated: true)
        if !menuDidSelected
        {
            // MARK: - Section 0 : Settings Table
            if indexPath.section == 0
            {
                // MARK: - Row 0
                if indexPath.row == 0
                {
                    
                   
                    
                    //perform segue to root view
                    let secondViewController = self.storyboard?.instantiateViewController(withIdentifier: "HelpScreenViewController") as! HelpScreenViewController
                    secondViewController.modalPresentationStyle = .fullScreen
                    self.present(secondViewController, animated: false, completion: nil)
                    
                    
                    
                }
                
                // MARK: - Row 1
                else if indexPath.row == 1
                {
                    
                    performSegue(withIdentifier: "toHelp", sender: self)
                    
                    
                    
                }
                
                // MARK: - Row 1
                else if indexPath.row == 2
                {
                    if !ReceiptManager.isSubscribed
                    {
                        
                        if ReachabilityX.isConnectedToNetwork()
                        {
                            mailToTellAFriend()
                        }
                        else
                        {
                            DispatchQueue.main.async
                            {
                                self.noInternetConnectionAlert()
                            }
                        }
                        
                    }
                    else
                    {
                        mailToTellAFriend()
                    }
                    
                    
                }
                // MARK: - Row 2
                else  if indexPath.row == 3
                {
                    if !ReceiptManager.isSubscribed
                    {
                        
                        if ReachabilityX.isConnectedToNetwork()
                        {
                            mail()
                        }
                        else
                        {
                            DispatchQueue.main.async
                            {
                                self.noInternetConnectionAlert()
                            }
                        }
                    }
                    else
                    {
                        mail()
                    }
                }
                // MARK: - Row 3
                else if indexPath.row == 4
                {
                    
                    
                    if !ReceiptManager.isSubscribed
                    {
                        
                        if ReachabilityX.isConnectedToNetwork()
                        {
                            
                            DispatchQueue.main.async(execute: {
                                let objectsToShare:URL = URL(string: "http://itunes.apple.com/US/app/id1316861057")!
                                let sharedObjects:[AnyObject] = [objectsToShare as AnyObject]
                                let activityViewController = UIActivityViewController(activityItems : sharedObjects, applicationActivities: nil)
                                activityViewController.popoverPresentationController?.sourceView = self.view
                                activityViewController.popoverPresentationController?.sourceRect = CGRect(x: self.view.frame.midX, y: self.view.frame.midY, width: 0, height: 0)
                                self.present(activityViewController, animated: true, completion: nil)
                                
                            })
                            
                        }
                        else
                        {
                            DispatchQueue.main.async
                            {
                                self.noInternetConnectionAlert()
                            }
                        }
                        
                        
                        
                    }
                    else
                    {
                        
                        DispatchQueue.main.async(execute: {
                            let objectsToShare:URL = URL(string: "http://itunes.apple.com/US/app/id1316861057")!
                            let sharedObjects:[AnyObject] = [objectsToShare as AnyObject]
                            let activityViewController = UIActivityViewController(activityItems : sharedObjects, applicationActivities: nil)
                            activityViewController.popoverPresentationController?.sourceView = self.view
                            activityViewController.popoverPresentationController?.sourceRect = CGRect(x: self.view.frame.midX, y: self.view.frame.midY, width: 0, height: 0)
                            self.present(activityViewController, animated: true, completion: nil)
                            
                        })
                        
                        
                    }
                    
                }
                
                // MARK: - Row 4
                else if indexPath.row == 5{
                    let appId : Int = 1316861057

                    DispatchQueue.main.async {
                        let vc = SKStoreProductViewController()
                        vc.loadProduct(withParameters: [SKStoreProductParameterITunesItemIdentifier : NSNumber(value: appId)], completionBlock: nil)
                        self.present(vc, animated: true)
                    }
                }
                else if indexPath.row == 6{
                   openURL("https://zalgotech.com/privacy-policy/")
                }
                else if indexPath.row == 7{
                    openURL("https://zalgotech.com/terms-of-use/")
                }
                
                
                
            }
            
            if indexPath.section == 1{
               
                if indexPath.row == 0{
                 //  openURL("http://www.facebook.com/Odyssey-Apps-Ltd-1430982826963290/")
                    
                }
               if indexPath.row == 1{
                   openURL("http://twitter.com/odysseyappsltd")
                    
                }
                if indexPath.row == 2{
                  //  openURL("http://www.instagram.com/odysseyapps/?hl=en")
                    
                }
                
                if indexPath.row == 3{
                    
                  //  openURL("http://www.linkedin.com/company/13280895/")
                    
                    
                }
            }
            
            
            
            
            
        }
        // MARK: - Menu Table
        else
        {
            // For Menu
            if indexPath.section == 0 // My ArtWorks
            {
                if indexPath.row == 0
                {
                    UIView.animate(
                        withDuration: 0.3,
                        animations:
                            {
                                self.deleteMyArtWorkButton.isHidden = false
                                
                                
                                
                            }
                    )
                    
                    DispatchQueue.main.async
                    {
                        
                        let dataBase = DataMGMT.extractData()
                        self.startingImages = dataBase.images
                        self.colorsNPointsArrayForStartingImages = dataBase.colorsNPointsArray
                        self.myArtWork = dataBase.artworks
                        self.currentProductKey = "Draft"
                        self.scrollView.reloadData()
                        
                        if self.startingImages.count > 1
                        {
                            self.scrollView.scrollToItem(at: 0, animated: false)
                        }
                        
                        self.upDownButtonAction(UIButton(), forEvent: UIEvent())
                        self.scrollTitle.text = self.getCurrentTitle()
                        
                    }
                }
            }
            else if indexPath.section == 1 // Rest All
            {
                isFirstTimeLoad = false
                
                UIView.animate(
                    withDuration: 0.3,
                    animations:
                        {
                            self.deleteMyArtWorkButton.isHidden = true
                        }
                )
                
                self.indexPath = indexPath
                
                print("----------->>> 111")
                
                startingImages =  dataDictionary[menu[indexPath.section].rowNames[indexPath.row]]!
                currentProductKey = menu[indexPath.section].rowNames[indexPath.row]
                
                if !ReceiptManager.isSubscribed
                {
                    let len = startingImages.count+(Int)((Double)(startingImages.count-1)/3.0)
                    for i in stride(from: 0, through: len, by: 1)
                    {
                        if i%4==0 && i>0{
                            
                            startingImages.insert(#imageLiteral(resourceName: "whitebg"), at: i-1)
                            //print("Here Is the Index \(i)")
                        }
                       
                       // mandalaImages.append(UIImage(named: "mandala\(i).png")!)
                        print("Here Is the Problem \(startingImages.count - 1)")
                    }
                    if startingImages.count == 28
                    {
                        let xindex = startingImages.count - 1
                        startingImages.insert(#imageLiteral(resourceName: "whitebg"), at: xindex)
                    }
                    else if startingImages.count == 49
                    {
                        let xindex = startingImages.count - 1
                        startingImages.insert(#imageLiteral(resourceName: "whitebg"), at: xindex)
                    }
                }
                
                DispatchQueue.main.asyncAfter(deadline: .now()+0.1) {
                    self.scrollView.reloadData()
                    if self.scrollView.currentIndex > 0
                    {
                        //print(self.scrollView.currentIndex)
                        self.scrollView.scrollToItem(at: 0, animated: false)
                    }
                    
                    self.upDownButtonAction(UIButton(), forEvent: UIEvent())
                    self.scrollTitle.text = self.getCurrentTitle()
                }

            }
        }
    }
    
    
    func tableView(didSelectRowAt indexPath: IndexPath) {
        print("------ \(indexPath.row)")
        // lock image view Show and hide
        if !ReceiptManager.isSubscribed {
            if indexPath.section == 0 {
                lockImageView.isHidden = true
              //  print("-------------------4")
            }else{
                lockImageView.isHidden = false
              //  print("-------------------5")
            }
        }
        
        
        
        // MARK: - Settings Table
     //   tableView.deselectRow(at: indexPath, animated: true)
        if !menuDidSelected
        {
            // MARK: - Section 0 : Settings Table
            if indexPath.section == 0
            {
                // MARK: - Row 0
                if indexPath.row == 0
                {
                    
                   
                    
                    //perform segue to root view
                    let secondViewController = self.storyboard?.instantiateViewController(withIdentifier: "HelpScreenViewController") as! HelpScreenViewController
                    secondViewController.modalPresentationStyle = .fullScreen
                    self.present(secondViewController, animated: false, completion: nil)
                    
                    
                    
                }
                
                // MARK: - Row 1
                else if indexPath.row == 1
                {
                    
                    performSegue(withIdentifier: "toHelp", sender: self)
                    
                    
                    
                }
                
                // MARK: - Row 1
                else if indexPath.row == 2
                {
                    if !ReceiptManager.isSubscribed
                    {
                        
                        if ReachabilityX.isConnectedToNetwork()
                        {
                            mailToTellAFriend()
                        }
                        else
                        {
                            DispatchQueue.main.async
                            {
                                self.noInternetConnectionAlert()
                            }
                        }
                        
                    }
                    else
                    {
                        mailToTellAFriend()
                    }
                    
                    
                }
                // MARK: - Row 2
                else  if indexPath.row == 3
                {
                    if !ReceiptManager.isSubscribed
                    {
                        
                        if ReachabilityX.isConnectedToNetwork()
                        {
                            mail()
                        }
                        else
                        {
                            DispatchQueue.main.async
                            {
                                self.noInternetConnectionAlert()
                            }
                        }
                    }
                    else
                    {
                        mail()
                    }
                }
                // MARK: - Row 3
                else if indexPath.row == 4
                {
                    
                    
                    if !ReceiptManager.isSubscribed
                    {
                        
                        if ReachabilityX.isConnectedToNetwork()
                        {
                            
                            DispatchQueue.main.async(execute: {
                                let objectsToShare:URL = URL(string: "http://itunes.apple.com/US/app/id1316861057")!
                                let sharedObjects:[AnyObject] = [objectsToShare as AnyObject]
                                let activityViewController = UIActivityViewController(activityItems : sharedObjects, applicationActivities: nil)
                                activityViewController.popoverPresentationController?.sourceView = self.view
                                activityViewController.popoverPresentationController?.sourceRect = CGRect(x: self.view.frame.midX, y: self.view.frame.midY, width: 0, height: 0)
                                self.present(activityViewController, animated: true, completion: nil)
                                
                            })
                            
                        }
                        else
                        {
                            DispatchQueue.main.async
                            {
                                self.noInternetConnectionAlert()
                            }
                        }
                        
                        
                        
                    }
                    else
                    {
                        
                        DispatchQueue.main.async(execute: {
                            let objectsToShare:URL = URL(string: "http://itunes.apple.com/US/app/id1316861057")!
                            let sharedObjects:[AnyObject] = [objectsToShare as AnyObject]
                            let activityViewController = UIActivityViewController(activityItems : sharedObjects, applicationActivities: nil)
                            activityViewController.popoverPresentationController?.sourceView = self.view
                            activityViewController.popoverPresentationController?.sourceRect = CGRect(x: self.view.frame.midX, y: self.view.frame.midY, width: 0, height: 0)
                            self.present(activityViewController, animated: true, completion: nil)
                            
                        })
                        
                        
                    }
                    
                }
                
                // MARK: - Row 4
                else if indexPath.row == 5{
                    let appId : Int = 1316861057

                    DispatchQueue.main.async {
                        let vc = SKStoreProductViewController()
                        vc.loadProduct(withParameters: [SKStoreProductParameterITunesItemIdentifier : NSNumber(value: appId)], completionBlock: nil)
                        self.present(vc, animated: true)
                    }
                }
                else if indexPath.row == 6{
                   openURL("http://www.odysseyapps.com/privacy-policy/")
                }
                else if indexPath.row == 7{
                    openURL("http://www.odysseyapps.com/terms-of-use/")
                }
                
                
                
            }
            
            if indexPath.section == 1{
               
              
            }
            
            
            
            
            
        }
        // MARK: - Menu Table
        else
        {
            // For Menu
            if indexPath.section == 0 // My ArtWorks
            {
                if indexPath.row == 0
                {
//                    UIView.animate(
//                        withDuration: 0.3,
//                        animations:
//                            {
//                                self.deleteMyArtWorkButton.isHidden = false
//
//
//
//                            }
//                    )
                    
                    DispatchQueue.main.async
                    {
                        
                        let dataBase = DataMGMT.extractData()
                        self.startingImages = dataBase.images
                        self.colorsNPointsArrayForStartingImages = dataBase.colorsNPointsArray
                        self.myArtWork = dataBase.artworks
                        self.currentProductKey = "Draft"
                        self.scrollView.reloadData()
                        
                        if self.startingImages.count > 1
                        {
                            self.scrollView.scrollToItem(at: 0, animated: false)
                        }
                        
                       // self.upDownButtonAction(UIButton(), forEvent: UIEvent())
                        self.scrollTitle.text = self.getCurrentTitle()
                        
                    }
                }
            }
            else if indexPath.section == 1 // Rest All
            {
                isFirstTimeLoad = false
                
//                UIView.animate(
//                    withDuration: 0.3,
//                    animations:
//                        {
//                            self.deleteMyArtWorkButton.isHidden = true
//                        }
//                )
                
                self.indexPath = indexPath
                
                print("----------->>> 111")
                
                startingImages =  dataDictionary[menu[indexPath.section].rowNames[indexPath.row]]!
                currentProductKey = menu[indexPath.section].rowNames[indexPath.row]
                
                if !ReceiptManager.isSubscribed
                {
                    let len = startingImages.count+(Int)((Double)(startingImages.count-1)/3.0)
                    for i in stride(from: 0, through: len, by: 1)
                    {
                        if i%4==0 && i>0{
                            
                            startingImages.insert(#imageLiteral(resourceName: "whitebg"), at: i-1)
                            //print("Here Is the Index \(i)")
                        }
                       
                       // mandalaImages.append(UIImage(named: "mandala\(i).png")!)
                        print("Here Is the Problem \(startingImages.count - 1)")
                    }
                    if startingImages.count == 28
                    {
                        let xindex = startingImages.count - 1
                        startingImages.insert(#imageLiteral(resourceName: "whitebg"), at: xindex)
                    }
                    else if startingImages.count == 49
                    {
                        let xindex = startingImages.count - 1
                        startingImages.insert(#imageLiteral(resourceName: "whitebg"), at: xindex)
                    }
                }
                
                DispatchQueue.main.asyncAfter(deadline: .now()+0.1) {
                    self.scrollView.reloadData()
                    if self.scrollView.currentIndex > 0
                    {
                        //print(self.scrollView.currentIndex)
                        self.scrollView.scrollToItem(at: 0, animated: false)
                    }
                    
                   // self.upDownButtonAction(UIButton(), forEvent: UIEvent())
                    self.scrollTitle.text = self.getCurrentTitle()
                }

            }
        }
    }
    
    
    
    // MARK: - Mail
    
    
    func mail()
    {
        if MFMailComposeViewController.canSendMail()
        {
            
            let mailComposer = MFMailComposeViewController()
            let modelName = UIDevice.modelName
            let systemVersion = UIDevice.current.systemVersion
            let appname = "ColoringBook"
            let message = NSLocalizedString("Compose your message here.", comment: "title")
            let av = NSLocalizedString("App Version:", comment: "title")
            let dm = NSLocalizedString("Device Model:", comment: "title")
            let sv = NSLocalizedString("System Version:", comment: "title")
            let version = Bundle.main.infoDictionary?["CFBundleShortVersionString"]
            mailComposer.mailComposeDelegate = self
            mailComposer.setToRecipients(["support@odysseyapps.com"])
            mailComposer.setSubject("\(appname)")
            mailComposer.setMessageBody( "<p>\(message)<br><br><br><br><br><br><br><br><br><br><br>\(av) \( version!)<br>\(dm) \(modelName)<br>\(sv) \(systemVersion)</p>", isHTML: true)
            mailComposer.modalPresentationStyle = UIModalPresentationStyle.overCurrentContext
            present(mailComposer, animated: true, completion: nil)
        }
        else
        {
            let alert = UIAlertController(title: NSLocalizedString("NO MAIL ACCOUNT", comment: "title"), message: NSLocalizedString("Please check your mail account settings and try again", comment: "title"), preferredStyle: UIAlertController.Style.alert)
            alert.addAction(UIAlertAction(title: NSLocalizedString("OK", comment: "title"), style: UIAlertAction.Style.default, handler: nil))
            self.present(alert, animated: true, completion: nil)
            
        }
    }
    
    
    func mailToTellAFriend()
    {
        
        if MFMailComposeViewController.canSendMail()
        {
            
            let mailComposer = MFMailComposeViewController()
            let sub = NSLocalizedString("ColoringBook", comment: "title")
            let appLink = NSLocalizedString("App Link", comment: "title")
            let message = NSLocalizedString("I find this app very helpful. I think you may like it too! Check it out:", comment: "title")
            mailComposer.mailComposeDelegate = self
            mailComposer.setSubject("\(sub)")
            mailComposer.setMessageBody( "<p>\(message)</p><a href='http://itunes.apple.com/us/app/id1316861057'>\(appLink)</a>", isHTML: true)
            
            
            
            let imgDate = UIImage(named: "Icon")!.resize(targetSize: CGSize(width: 150, height: 150)).jpegData(compressionQuality: CGFloat(1.0))
            
            mailComposer.addAttachmentData(imgDate!, mimeType: "image/jpeg", fileName:  "test.jpeg")
            mailComposer.modalPresentationStyle = UIModalPresentationStyle.overCurrentContext
            present(mailComposer, animated: true, completion: nil)
            
        }
        else{
            DispatchQueue.main.async {
                let alert = UIAlertController(title: "NO MAIL ACCOUNT".localize(), message: "Please check your mail account settings and try again".localize(), preferredStyle: .alert)
                alert.addAction(UIAlertAction(title: "OK".localize(), style: .cancel, handler: nil))
                self.present(alert, animated: true, completion: nil)
            }
            
            
            
            
        }
        
    }
    
    
    
    
    
    
    func mailComposeController(_ controller:MFMailComposeViewController, didFinishWith result:MFMailComposeResult, error:Error?)
    {
        controller.dismiss(animated: true)
        
        if !Reachability.isConnectedToNetwork(){
            DispatchQueue.main.async {
                let alert = UIAlertController(title: "No Internet Connection!".localize(), message: "Make sure your device is connected to the internet".localize(), preferredStyle: .alert)
                alert.addAction(UIAlertAction(title: "OK".localize(), style: .cancel, handler: nil))
                self.present(alert, animated: true, completion: nil)
            }
        }
        else{
            if result == .sent{
                controller.dismiss(animated: true) {
                    DispatchQueue.main.async {
                        let alert = UIAlertController(title: "Mail has been sent!".localize(), message: nil, preferredStyle: .alert)
                        alert.addAction(UIAlertAction(title: "OK".localize(), style: .cancel, handler: nil))
                        self.present(alert, animated: true, completion: nil)
                    }
                }
            }
        }
        
        
    }
    
    
    
    
    
    
    
    // MARK: - Communication between ColorViewController and NewViewController
    
    static func helloNewVC(_ image : UIImage)  {
        NewViewController.selfCopy.startingImages[NewViewController.selfCopy.scrollView.currentIndex] = image
        NewViewController.selfCopy.scrollView.reloadData()
    }
    
    
    
    

    
    
    
    
    // MARK: - Activity Indicator
    
    var activityIndicator: UIActivityIndicatorView = UIActivityIndicatorView()
    var container: UIView = UIView()
    var loadingView: UIView = UIView()
    
    
    
    
 
    
    
    // MARK: Notification Center
    func expired(notification : Notification ){
        
        guard let id = notification.userInfo?["productID"]
        else
        {
            return
        }
        let pid = id as! String
        guard currentProductKey != "Draft" && pid == "FoundNoActiveProductKey"
        else
        {
            return
        }
        
        
        let count =  startingImages.count
        if((count == 34 && currentProductKey == "Animal".localize())
                || (count == 17 && currentProductKey == "Aquatic".localize())
                || (count == 27 && currentProductKey == "Bird".localize())
                || (count == 10 && currentProductKey == "Culture".localize())
                || (count == 15 && currentProductKey == "Fantasy".localize())
                || (count == 17 && currentProductKey == "Fun".localize())
                || (count == 13 && currentProductKey == "Geometric".localize())
                || (count == 16  && currentProductKey == "Fashion".localize())
                || (count == 12 && currentProductKey == "Machinist".localize())
                || (count == 52 && currentProductKey == "Mandala".localize())
                || (count == 10 && currentProductKey == "Food".localize())
                || (count == 9 && currentProductKey == "Skull".localize())
                || (count == 9 && currentProductKey == "Vacation".localize())
                || (count == 237 && currentProductKey == "")
        )
        {
            
            print("func reloadNowCheck( )")
            if currentProductKey == ""
            {
                self.startingImagesReSetup()
            }
            DispatchQueue.main.async
            {
                self.scrollView.reloadData()
                // self.showBannerAdOn(self.view)
                print("done")
            }
            
            
        }
        
        
        
    }
    
    @objc func open(){
       // didDismissInterstitial()
        
          
        
    }
    
    @objc func reloadFSPagerView(){
        //UserDefaults.standard.set(true, forKey: "COLORBOOK")
        statingImagesSetUp()
        DispatchQueue.main.asyncAfter(deadline: .now()+1) { [self] in
          //  self.scrollView.reloadData()
          //  self.tableView.reloadData()
            self.rr()
            
            if let image = transparentImage{
                if let name = image.name{
                    for i in 0..<startingImages.count{
                        if startingImages[i].name == name{
                            scrollView.scrollToItem(at: i, animated: false)
                        }
                    }
                }
            }
            
          
            if let indexPath = self.indexPath{
                self.tableView(didSelectRowAt: indexPath)
                print("----->>> \(indexPath.row)")
                
                 
            }
        }
       
        
        
        
        
       
    }
    
    func reloadNowCheck( ){
        
        guard currentProductKey != "Draft"
        else
        {
            return
        }
        
        let count =  startingImages.count
        if(
            (count == 34 && currentProductKey == "Animal".localize())
                || (count == 17 && currentProductKey == "Aquatic".localize())
                || (count == 27 && currentProductKey == "Bird".localize())
                || (count == 10 && currentProductKey == "Culture".localize())
                || (count == 15 && currentProductKey == "Fantasy".localize())
                || (count == 17 && currentProductKey == "Fun".localize())
                || (count == 13 && currentProductKey == "Geometric".localize())
                || (count == 16  && currentProductKey == "Fashion".localize())
                || (count == 12 && currentProductKey == "Machinist".localize())
                || (count == 52 && currentProductKey == "Mandala".localize())
                || (count == 10 && currentProductKey == "Food".localize())
                || (count == 9 && currentProductKey == "Skull".localize())
                || (count == 9 && currentProductKey == "Vacation".localize())
                || (count == 237 && currentProductKey == "")
        )
        {
            
            print("func reloadNowCheck( )")
            if currentProductKey == ""
            {
                self.startingImagesReSetup()
            }
            DispatchQueue.main.async
            {
                self.scrollView.reloadData()
                // self.showBannerAdOn(self.view)
                print("done")
            }
            
            
        }
        
        
        
    }
    
}



extension NewViewController{
    /*
    func showAdMobBanner() {
        
        
        //native advanced
        guard let nibObjects = Bundle.main.loadNibNamed("NatAdvUnifiedLarge", owner: nil, options: nil),
              let adView = nibObjects.first as? GADNativeAdView else {
            assert(false, "Could not load nib file for adView")
            return
        }
        
        //        set Ad View
        banner = adView
        
        //hide all content
        for view in banner.subviews {
            if view is UILabel {
                let label = view as! UILabel
                if label.text == "Ad" {
                    label.isHidden = true
                }
            }
        }
        banner.headlineView?.isHidden = true
        banner.bodyView?.isHidden = true
        banner.callToActionView?.isHidden = true
        
        //request Ad
        adLoader = GADAdLoader(adUnitID:Settings.native_id_2, rootViewController: self,
                               adTypes: [ .native ], options: nil)
        adLoader.delegate = self
        adLoader.load(GADRequest())
        
        
        banner.frame = CGRect(x: 0, y: 0,
                              width: 300, height: 300)
        
//        bannerHeight = banner.frame.size.height
//        bannerBG = UIView(frame: CGRect(x: 0,
//                                        y: Devices.topSafeArea,
//                                        width: banner.frame.size.width,
//                                        height: banner.frame.size.height))
//        bannerBG.backgroundColor = UIColor.black
//        view.addSubview(bannerBG)
//        bannerBG.addSubview(banner)
        
        
    }
     */
}
/*
extension NewViewController: GADNativeAdLoaderDelegate,GADNativeAdDelegate {
    func adLoader(_ adLoader: GADAdLoader, didFailToReceiveAdWithError error: Error) {
        
    }
    
    
    func adLoader(_ adLoader: GADAdLoader, didReceive nativeAd: GADNativeAd) {
        banner.nativeAd = nativeAd
        
        nativeAd.delegate = self
        
        // Populate the native ad view with the native ad assets.
        // Some assets are guaranteed to be present in every native ad.
        (banner.headlineView as? UILabel)?.text = nativeAd.headline
        (banner.bodyView as? UILabel)?.text = nativeAd.body
        (banner.callToActionView as? UIButton)?.setTitle(nativeAd.callToAction, for: .normal)
        
        //show all content
        for view in banner.subviews {
            if view is UILabel {
                let label = view as! UILabel
                if label.text == "Ad" {
                    label.textColor = UIColor.black
                    label.layer.borderWidth = 0.5
                    label.layer.borderColor = UIColor.black.cgColor
                    label.layer.cornerRadius = 3
                    label.clipsToBounds = true
                    label.isHidden = false
                }
                
                if view.tag == 100{
                    view.isUserInteractionEnabled = true
                    view.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(testLL)))
                }
            }
            
            
            
            
        }
        banner.headlineView?.isHidden = false
        banner.bodyView?.isHidden = false
        banner.callToActionView?.isHidden = false
        
        let size = banner.frame.size
        let testView = UIView(frame: CGRect(origin: .zero, size: CGSize(width: 1000, height: size.height -  50)))
        banner.addSubview(testView)
        testView.isUserInteractionEnabled = true
        testView.backgroundColor = .clear
        testView.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(testLL)))
        
        // These assets are not guaranteed to be present, and should be checked first.
        //icon view
        (banner.iconView as? UIImageView)?.image = nativeAd.icon?.image
        if let _ = nativeAd.icon {
            banner.iconView?.isHidden = false
        } else {
            banner.iconView?.isHidden = true
        }
        
       // (banner.starRatingView as? UIImageView)?.image = imageOfStars(from:nativeAd.starRating)
        if let _ = nativeAd.starRating {
            banner.starRatingView?.isHidden = false
        }
        else {
            
            banner.starRatingView?.isHidden = true
        }
        
        (banner.storeView as? UILabel)?.text = nativeAd.store
        if let _ = nativeAd.store {
            
            banner.storeView?.isHidden = false
        }
        else {
            
            banner.storeView?.isHidden = true
        }
        
        (banner.priceView as? UILabel)?.text = nativeAd.price
        if let _ = nativeAd.price {
            
            banner.priceView?.isHidden = false
        }
        else {
            
            banner.priceView?.isHidden = true
        }
        
        (banner.advertiserView as? UILabel)?.text = nativeAd.advertiser
        if let _ = nativeAd.advertiser {
            
            banner.advertiserView?.isHidden = false
        }
        else {
            
            banner.advertiserView?.isHidden = true
        }
        
        banner.callToActionView?.isUserInteractionEnabled = false
    }
}
*/
//native advanced

extension NewViewController{
    
    @objc func testLL(){}
    func checkEuPermission(action:@escaping (Bool)->Void){
        if #available(iOS 14, *) {
            if ATTrackingManager.trackingAuthorizationStatus != .authorized{
                action(false)
            }else{
                self.checkEuPermission2 { sucess in
                    action(sucess)
                }
            }
        } else {
            // Fallback on earlier versions
            self.checkEuPermission2 { sucess in
                action(sucess)
            }
        }
    }
    
     func checkEuPermission2(action:@escaping (Bool)->Void){
        
         
         let parameters = RequestParameters()
        if isDEBUG{
           
            let debugSettings = DebugSettings()
            debugSettings.testDeviceIdentifiers = [ASIdentifierManager.shared().advertisingIdentifier.uuidString]
            debugSettings.geography = .EEA
            parameters.debugSettings = debugSettings
            
        }else{
            // Set tag for under age of consent. false means users are not under age
            parameters.isTaggedForUnderAgeOfConsent = false
        }
            
            
            // Request an update for the consent information.
         ConsentInformation.shared.requestConsentInfoUpdate(with: parameters) {
                [weak self] requestConsentError in
                guard let self else {
                    action(false)
                    return }
                
                if let consentError = requestConsentError {
                    // Consent gathering failed.
                    action(false)
                    return print("Error: \(consentError.localizedDescription)")
                }
                
             ConsentForm.loadAndPresentIfRequired(from: self) {
                    [weak self] loadAndPresentError in
                    guard let self else {
                        action(false)
                        return }
                    
                    if let consentError = loadAndPresentError {
                        // Consent gathering failed.
                        action(false)
                        return print("Error: \(consentError.localizedDescription)")
                    }
                    
                    // Consent has been gathered.
                 if ConsentInformation.shared.canRequestAds {
                        print("---")
                        action(true)
                    }
                }
            }
          
           
        }
        

}
