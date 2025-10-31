//
//  IapViewController.swift
//  PhotoSlideVersion2
//
//  Created by MacSSD on 12/18/19.
//  Copyright © 2019 Odyssey Apps. All rights reserved.
//

import UIKit
import SwiftyStoreKit
import SVProgressHUD
import StoreKit


enum PurchaseType {
    case purchased
    case failed
    case restored
    case restoreFailed
    case nothingToRestore
}

let MONTH_KEY = "DoodleArtMonthly"
let YEAR_KEY = "DoodleArtYearly"

@objcMembers
class InAppPurchaseController: UIViewController {
    

    
    let features = ["Unlock All Coloring Images".localize(),
                    "Unlimited Color Palette".localize(),
                    "Create Color Palette".localize(),
                    "No Advertisement".localize(),
                    "Offline Usage".localize(),
    ]
    
    
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var subTitlelabel: UILabel!
    
    @IBOutlet weak var backButton: UIButton!
    @IBOutlet weak var restoreButton: UIButton!
    

    @IBOutlet weak var detailsLabel: UILabel!
  //  @IBOutlet weak var pricelabel: UILabel!
    
   
    
   
    
    

    
    @IBOutlet weak var monthButton: UIButton!
    @IBOutlet weak var yearButton: UIButton!
    
    @IBOutlet weak var privacyStackView: UIStackView!
    @IBOutlet weak var privacyButton: UIButton!
    @IBOutlet weak var termButton: UIButton!
    @IBOutlet weak var purchaseDescriptionLabel: UILabel!
    

    
 

    
   
  
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setView()
 
        setMonthelyButtonText(price: 4.99)
        setYearlyButtonText(price: 39.99)
        setPrice()
        
        openATT()
        
        
    }
    
    fileprivate func setPrice() -> InAppRequest {
        return SwiftyStoreKit.retrieveProductsInfo([MONTH_KEY]) { result in
            if let product = result.retrievedProducts.first {
                self.setMonthelyButtonText(price: product.price.doubleValue, product:product)
                
            }
            else if let invalidProductId = result.invalidProductIDs.first {
                print("Invalid product identifier: \(invalidProductId)")
            }
            else {
                print("Error: \(result.error)")
            }
        }
        
        return SwiftyStoreKit.retrieveProductsInfo([YEAR_KEY]) { result in
            if let product = result.retrievedProducts.first {
                self.setYearlyButtonText(price: product.price.doubleValue, product:product)
                
            }
            else if let invalidProductId = result.invalidProductIDs.first {
                print("Invalid product identifier: \(invalidProductId)")
            }
            else {
                print("Error: \(result.error)")
            }
        }
    }
    
    fileprivate func setMonthelyButtonText(price:Double, product:SKProduct? = nil) {
        var originalPrice:Double = price*2
        var currentPrice = "$\(price)"
        var currency = "$"
        
        if let product = product {
            originalPrice = ((product.price.doubleValue * 2) + 0.01).rounded(toPlaces: 2)
            currentPrice = product.localizedPrice!
            currency = "\(currentPrice.first ?? "$")"
            
        }
        monthButton.setTitle("\(currentPrice)/month".localize(), for: .normal)
    }
    
    fileprivate func setYearlyButtonText(price:Double, product:SKProduct? = nil) {
        var originalPrice:Double = price*2
        var currentPrice = "$\(price)"
        var currency = "$"
        
        if let product = product {
            originalPrice = ((product.price.doubleValue * 2) + 0.01).rounded(toPlaces: 2)
            currentPrice = product.localizedPrice!
            currency = "\(currentPrice.first ?? "$")"
            
        }
        yearButton.setTitle("\(currentPrice)/year".localize(), for: .normal)
    }
    
    
    
    
    func openATT(){
        DispatchQueue.main.asyncAfter(deadline: .now()+0.5){
            if !ReceiptManager.isSubscribed {
                
                if !AppTracking.isCalled(){
                     AppTracking.requestIDFA { (permission) in
                         if UserDefaults.standard.bool(forKey: "EUAlert"){
                             ColoringBookAuthority.isAdReady = true
                        }
                      
                    }
                }
                
            }
        }
    }
    
    

    
    fileprivate func setView() {
       // purchaseButton.setTitle("PURCHASE".localize(), for: .normal)
        restoreButton.setTitle("Restore".localize(), for: .normal)
        titleLabel.text = "Premium Version".localize()
        subTitlelabel.text = "Enjoy Our Exclusive Sale of The Year".localize()
        
        var details = ""
        features.forEach { item in
            details.append(item)
            details.append("\n")
        }
        
        detailsLabel.text = details
       
        
         
        detailsLabel.spacing = 6
      
    }
    
  
    fileprivate func setPurchaseButtonText(button:UILabel, price:Double, product:SKProduct? = nil) {}
    
    fileprivate func setPurchaseButtonText2(button:UILabel, price:Double, product:SKProduct? = nil) {
        var originalPrice:Double = price*2 + 0.01
        var currentPrice = "$\(price)"
        var currency = "$"
        
        if let product = product {
            originalPrice = (product.price.doubleValue * 2).rounded(toPlaces: 2) + 0.01
            currentPrice = product.localizedPrice!
            currency = "\(currentPrice.first ?? "$")"
          
        }
       
        let attributedString = NSMutableAttributedString()
        
        let off = "For Lifetime".localize()
       
        attributedString.append(NSMutableAttributedString(string:  " \(currency)\(originalPrice)", attributes: [NSAttributedString.Key.strikethroughStyle : 1 ,NSAttributedString.Key.baselineOffset : 0]))
        
        attributedString.append(NSMutableAttributedString(string: "  \(currentPrice)"))
        attributedString.append(NSMutableAttributedString(string: " \(off)"))
        
        button.attributedText = attributedString
     }
    
    
 
  
    
    @IBAction func backAction(_ sender: Any) {
        dismiss(animated: true) {
            NotificationCenter.default.post(name:Notification.Name(rawValue: "EuAlertMessage"), object: nil)
        }
    }
    
    
    @IBAction func privacyPolicyButton(_ sender: Any) {
       
        self.OpenURL(url: "http://zalgotech.com/privacy-policy")
        
    }
    @IBAction func termsOfUseButton(_ sender: Any) {
       
        self.OpenURL(url: "http://zalgotech.com/terms-of-use")
        
    }
    
    
  
    
    
  
    
}


extension InAppPurchaseController{
    
    

 
    
    
    
    @IBAction func monthlyPurchaseButton(_ sender: Any) {
        if Reachability.isConnectedToNetwork() {
            showIndicatorDefault()
            
            SwiftyStoreKit.purchaseProduct(MONTH_KEY, quantity: 1, atomically: true) { result in
                self.hideIndicator()
               
                switch result {
                case .success(let purchase):
                    UserDefaults.standard.set(true, forKey: "COLORBOOK")
                    UserDefaults.standard.set(true, forKey: MONTH_KEY)
                    NotificationCenter.default.post(name: NSNotification.Name.init("reloadFSPagerView"), object: nil)
                   // NotificationCenter.default.post(name: NSNotification.Name.init("rr"), object: nil)
                    self.showPurchasedAlert(purchaseType: .purchased)
                    
                case .error(let error):
                    switch error.code {
                    case .unknown: print("Unknown error. Please contact support")
                    case .clientInvalid: print("Not allowed to make the payment")
                    case .paymentCancelled: break
                    case .paymentInvalid: print("The purchase identifier was invalid")
                    case .paymentNotAllowed: print("The device is not allowed to make the payment")
                    case .storeProductNotAvailable: print("The product is not available in the current storefront")
                    case .cloudServicePermissionDenied: print("Access to cloud service information is not allowed")
                    case .cloudServiceNetworkConnectionFailed: print("Could not connect to the network")
                    case .cloudServiceRevoked: print("User has revoked permission to use this cloud service")
                    default: print((error as NSError).localizedDescription)
                    }
                    self.showPurchasedAlert(purchaseType: .failed)
                }
            }
        }else {
            Alert.info(title: "No Internet Connection",
                       message: "Purchase can't be made without internet. Make sure your device is connected to the internet.", vc: self)
           
        }
    }
    @IBAction func YearlyPurchaseButton(_ sender: Any) {
        if Reachability.isConnectedToNetwork() {
            showIndicatorDefault()
            
            SwiftyStoreKit.purchaseProduct(YEAR_KEY, quantity: 1, atomically: true) { result in
                self.hideIndicator()
               
                switch result {
                case .success(let purchase):
                    UserDefaults.standard.set(true, forKey: "COLORBOOK")
                    UserDefaults.standard.set(true, forKey: YEAR_KEY)
                    NotificationCenter.default.post(name: NSNotification.Name.init("reloadFSPagerView"), object: nil)
                   // NotificationCenter.default.post(name: NSNotification.Name.init("rr"), object: nil)
                    self.showPurchasedAlert(purchaseType: .purchased)
                    
                case .error(let error):
                    switch error.code {
                    case .unknown: print("Unknown error. Please contact support")
                    case .clientInvalid: print("Not allowed to make the payment")
                    case .paymentCancelled: break
                    case .paymentInvalid: print("The purchase identifier was invalid")
                    case .paymentNotAllowed: print("The device is not allowed to make the payment")
                    case .storeProductNotAvailable: print("The product is not available in the current storefront")
                    case .cloudServicePermissionDenied: print("Access to cloud service information is not allowed")
                    case .cloudServiceNetworkConnectionFailed: print("Could not connect to the network")
                    case .cloudServiceRevoked: print("User has revoked permission to use this cloud service")
                    default: print((error as NSError).localizedDescription)
                    }
                    self.showPurchasedAlert(purchaseType: .failed)
                }
            }
        }else {
            Alert.info(title: "No Internet Connection",
                       message: "Purchase can't be made without internet. Make sure your device is connected to the internet.", vc: self)
           
        }
    }
    
    @IBAction func restoreAction(_ sender: Any) {
        if Reachability.isConnectedToNetwork() {
            showIndicatorDefault()
            
            
            SwiftyStoreKit.restorePurchases(atomically: true) { results in
                self.hideIndicator()
                
                if results.restoreFailedPurchases.count > 0 {
                    self.showPurchasedAlert(purchaseType: .restoreFailed)
                }
                else if results.restoredPurchases.count > 0 {
                    UserDefaults.standard.set(true, forKey: "COLORBOOK")
                    NotificationCenter.default.post(name: NSNotification.Name.init("reloadFSPagerView"), object: nil)
                   // NotificationCenter.default.post(name: NSNotification.Name.init("rr"), object: nil)
                    self.showPurchasedAlert(purchaseType: .restored)
                    
                }
                else {
                    self.showPurchasedAlert(purchaseType: .nothingToRestore)
                    print("Nothing to Restore")
                }
            }
            
            
            
            
        }else {
            Alert.info(title: "No Internet Connection!",
                       message: "Purchase can't be made without internet. Make sure your device is connected to the internet.", vc: self)
           
        }
    }
    
    func showPurchasedAlert(purchaseType : PurchaseType){
        DispatchQueue.main.async {
            switch purchaseType {
            case .purchased:
                let alert = UIAlertController(title: "Purchased Successfully".localize(), message: "", preferredStyle: .alert)

                alert.addAction(UIAlertAction(title: "OK".localize(), style: .default, handler: {_ in
                    self.dismiss(animated: true) {
                        NotificationCenter.default.post(name: NSNotification.Name.init("open"), object: nil)
                    }
                }))

                self.present(alert, animated: true)
            case .failed:
                let alert = UIAlertController(title: "Purchasing Failed".localize(), message: "", preferredStyle: .alert)

                alert.addAction(UIAlertAction(title: "OK".localize(), style: .default, handler: nil))
                self.present(alert, animated: true)
            case .restored:
                
                let alert = UIAlertController(title: "Restored Successfully".localize(), message: "", preferredStyle: .alert)

                alert.addAction(UIAlertAction(title: "OK".localize(), style: .default, handler: {_ in
                    self.dismiss(animated: true) {
                        NotificationCenter.default.post(name: NSNotification.Name.init("open"), object: nil)
                    }
                }))
                self.present(alert, animated: true)
            case .restoreFailed:
                let alert = UIAlertController(title: "Restoring Failed".localize(), message: "", preferredStyle: .alert)

                alert.addAction(UIAlertAction(title: "OK".localize(), style: .default, handler: {_ in
                    self.dismiss(animated: true, completion: nil)
                }))
                self.present(alert, animated: true)
            case .nothingToRestore:
                let alert = UIAlertController(title: "Nothing was found to restore".localize(), message: "", preferredStyle: .alert)

                alert.addAction(UIAlertAction(title: "OK".localize(), style: .default, handler: {_ in
                    self.dismiss(animated: true, completion: nil)
                }))
                self.present(alert, animated: true)
            }
        }
    }
}


//extension InAppPurchaseController: UICollectionViewDataSource,UICollectionViewDelegate,UICollectionViewDelegateFlowLayout{
//    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
//        return features.count
//    }
//
//    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
//
//        //print("---->>? \(features[indexPath.row].count)")
//        let totalHeight:CGFloat = heightForView(text: features[indexPath.row], font: UIFont(name: "Helvetica Neue", size: 20)!, width: featureCollectionView.frame.width - 35)
//
//        let numberOfLines : Int = Int(ceil(totalHeight/30))
//
//        let height : CGFloat = CGFloat(30*numberOfLines)
//
//
//        return CGSize(width: collectionView.bounds.width, height: height)
//    }
//
//    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
//        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "cell", for: indexPath) as! IapCell
//        cell.title.text = features[indexPath.row]
//        return cell
//    }
//
//
//}



extension UIView {
    
    func applyGradient(isVertical: Bool, colorArray: [UIColor]) {
        layer.sublayers?.filter({ $0 is CAGradientLayer }).forEach({ $0.removeFromSuperlayer() })
        
        let gradientLayer = CAGradientLayer()
        gradientLayer.colors = colorArray.map({ $0.cgColor })
        if isVertical {
            //top to bottom
            gradientLayer.locations = [0.0, 1.0]
        } else {
            //left to right
            gradientLayer.startPoint = CGPoint(x: 0.0, y: 0.5)
            gradientLayer.endPoint = CGPoint(x: 1.0, y: 0.5)
        }
        
        backgroundColor = .clear
        gradientLayer.frame = bounds
        layer.insertSublayer(gradientLayer, at: 0)
        clipsToBounds = true
    }
    
    
    func applyGradient2(isVertical: Bool, colorArray: [UIColor]) {
        layer.sublayers?.filter({ $0 is CAGradientLayer }).forEach({ $0.removeFromSuperlayer() })
        
        let gradientLayer = CAGradientLayer()
        gradientLayer.colors = colorArray.map({ $0.cgColor })
        if isVertical {
            //top to bottom
            gradientLayer.locations = [0.0, 1.0]
        } else {
            //left to right
            gradientLayer.startPoint = CGPoint(x: 0.0, y: 0.5)
            gradientLayer.endPoint = CGPoint(x: 1.0, y: 0.5)
        }
        
        backgroundColor = .clear
        gradientLayer.frame = bounds
        layer.insertSublayer(gradientLayer, at: 0)
        clipsToBounds = true
    }
    
}


extension UIView {
    func roundCorners(corners: UIRectCorner, radius: CGFloat) {
        let path = UIBezierPath(roundedRect: bounds, byRoundingCorners: corners, cornerRadii: CGSize(width: radius, height: radius))
        let mask = CAShapeLayer()
        mask.path = path.cgPath
        layer.mask = mask
    }
}



extension UIView {
    
//    class func image(view: UIView) -> UIImage? {
//        UIGraphicsBeginImageContextWithOptions(CGSize(width: view.frame.size.width,
//                                                      height: view.frame.height), false, 0)
//        
//        view.drawHierarchy(in: CGRect(origin: .zero, size: view.bounds.size), afterScreenUpdates: true)
//        let image: UIImage = UIGraphicsGetImageFromCurrentImageContext()!
//        UIGraphicsEndImageContext()
//        return image
//    }
//    
//    func image() -> UIImage? {
//        return UIView.image(view: self)
//    }
    
    func image(withSubview: UIView) -> UIImage? {
        
        
        
        return UIView.image(view: self)!
            .croppedImage(inRect: CGRect(origin: CGPoint(
                                            x: withSubview.frame.minX,
                                            y: withSubview.frame.minY),
                                         size: CGSize(width: withSubview.frame.size.width,
                                                      height: withSubview.frame.size.height)))
    }
    
    func radioImage(select:Bool, color:UIColor) -> UIImage?{
        let mainview = self
        mainview.layer.cornerRadius = self.bounds.height / 2
        mainview.layer.borderWidth = 6
        mainview.layer.borderColor = color.cgColor
        
        
        let x = self.bounds.width / 4
        let view = UIView(frame: CGRect(x: x, y: x, width: x + x, height: x + x))
        view.layer.cornerRadius = view.bounds.height / 2
        mainview.addSubview(view)
        if select{
            view.backgroundColor = color
            
            
        }else{
            view.backgroundColor = .clear
        }
        
        
        return UIView.image(view: mainview)
    }
    
    
    func radioImage2(select:Bool, color:UIColor) -> UIImage?{
        let imageView = UIImageView()
        imageView.frame = self.frame
        imageView.backgroundColor = .clear
        imageView.layer.borderWidth = 6
        imageView.layer.borderColor = UIColor.white.cgColor
        imageView.layer.cornerRadius = imageView.bounds.height/2
        
        return UIView.image(view: imageView)
    }

    
}





public extension UIImage {
    func croppedImage(inRect rect: CGRect) -> UIImage {
        let rad: (Double) -> CGFloat = { deg in
            return CGFloat(deg / 180.0 * .pi)
        }
        var rectTransform: CGAffineTransform
        switch imageOrientation {
        case .left:
            let rotation = CGAffineTransform(rotationAngle: rad(90))
            rectTransform = rotation.translatedBy(x: 0, y: -size.height)
        case .right:
            let rotation = CGAffineTransform(rotationAngle: rad(-90))
            rectTransform = rotation.translatedBy(x: -size.width, y: 0)
        case .down:
            let rotation = CGAffineTransform(rotationAngle: rad(-180))
            rectTransform = rotation.translatedBy(x: -size.width, y: -size.height)
        default:
            rectTransform = .identity
        }
        rectTransform = rectTransform.scaledBy(x: scale, y: scale)
        let transformedRect = rect.applying(rectTransform)
        let imageRef = cgImage!.cropping(to: transformedRect)!
        let result = UIImage(cgImage: imageRef, scale: scale, orientation: imageOrientation)
        return result
    }
    
    
    
//    
//    convenience init?(color: UIColor, size: CGSize = CGSize(width: 1, height: 1)) {
//        let rect = CGRect(origin: .zero, size: size)
//        UIGraphicsBeginImageContextWithOptions(rect.size, false, 0.0)
//        color.setFill()
//        UIRectFill(rect)
//        let image = UIGraphicsGetImageFromCurrentImageContext()
//        UIGraphicsEndImageContext()
//        
//        guard let cgImage = image?.cgImage else { return nil }
//        self.init(cgImage: cgImage)
//    }
    
    
}





func heightForView(text:String, font:UIFont, width:CGFloat) -> CGFloat{
    let label:UILabel = UILabel(frame: CGRect(x: 0, y: 0, width: width, height: CGFloat.greatestFiniteMagnitude))
   label.numberOfLines = 0
   label.lineBreakMode = NSLineBreakMode.byWordWrapping
   label.font = font
   label.text = text

   label.sizeToFit()
   return label.frame.height
}


//extension Double {
//    /// Rounds the double to decimal places value
//    func rounded(toPlaces places:Int) -> Double {
//        let divisor = pow(10.0, Double(places))
//        return (self * divisor).rounded() / divisor
//    }
//}
