//
//  InAppPurchase.swift
//  sketch-book
//
//  Created by Odyssey Apps on 1/4/23.
//

import UIKit
import SwiftyStoreKit
import NVActivityIndicatorView
import StoreKit

class InAppPurchase: UIViewController {
    
    var activityIndicator: NVActivityIndicatorView!
   
   
    
    
    //MARK: Methods
    override func viewDidLoad() {
        super.viewDidLoad()
        self.view.backgroundColor = .white
        self.setUpView()
        
        
        // HomeView call
        setOpenHomeView()
        
       
        
    }
    
    
    
    
    //MARK: Set up view
    func setUpView() {
        
        //statusBar view
        let statusBarView = UIView()
        statusBarView.frame = CGRect(
            x: 0,
            y: Devices.topSafeArea,
            width: Devices.Width , height: 50)
        statusBarView.backgroundColor = UIColor(red: 0/255, green: 118/255, blue: 183/255, alpha: 1)
        
        self.view.addSubview(statusBarView)
        
        let safeL = UIApplication.shared.keyWindow?.safeAreaInsets.left ?? 0
        let safeR = UIApplication.shared.keyWindow?.safeAreaInsets.right ?? 0
        
        
        //cancel button
        let cancelButton = UIButton()
        cancelButton.frame = CGRect(x: 10 + safeL, y: 0, width: 300, height: 50)
        cancelButton.setTitle("Cancel".localize(), for: .normal)
        cancelButton.setTitleColor(.white, for: .normal)
        cancelButton.titleLabel?.font = UIFont(name: "Helvetica", size: 16)
        if Devices.isIphone {
            cancelButton.titleLabel?.font = UIFont(name: "Helvetica", size: 15)
        }
        cancelButton.contentHorizontalAlignment = .left
        cancelButton.addTarget(self, action: #selector(cancelButtonAction), for: .touchUpInside)
        statusBarView.addSubview(cancelButton)
        
        
        
        
        //store label
        let storeLabel = UILabel()
        storeLabel.frame = CGRect(x: statusBarView.frame.width/2 - 150, y: 0, width: 300, height: 50)
        storeLabel.text = "Store".localize()
        storeLabel.textColor = UIColor.white
        storeLabel.font = UIFont(name: "Helvetica-Bold", size: 20)
        if UIDevice.current.userInterfaceIdiom == .phone {
            storeLabel.font = UIFont(name: "Helvetica-Bold", size: 18)
        }
        storeLabel.textAlignment = .center
        statusBarView.addSubview(storeLabel)
        
        //restore button
        let restoreButton = UIButton()
        restoreButton.frame = CGRect(x: statusBarView.frame.width - 310 - safeR, y: 0, width: 300, height: 50)
        restoreButton.setTitle("Restore".localize(), for: .normal)
        restoreButton.setTitleColor(UIColor.white, for: .normal)
        restoreButton.titleLabel?.font = UIFont(name: "Helvetica", size: 16)
        if UIDevice.current.userInterfaceIdiom == .phone {
            restoreButton.titleLabel?.font = UIFont(name: "Helvetica", size: 15)
        }
        restoreButton.contentHorizontalAlignment = .right
        restoreButton.addTarget(self, action: #selector(restoreButtonAction), for: .touchUpInside)
        statusBarView.addSubview(restoreButton)
        
        
        
        //50% image
        let imageView = UIImageView()
        let r = UIApplication.shared.keyWindow?.safeAreaInsets.right ?? 0
        imageView.frame = CGRect(x: view.frame.width - (60 + r), y: statusBarView.frame.maxY, width: 60, height: 60)
        imageView.image = UIImage(named: "50%-Off.png")
        imageView.contentMode = .scaleAspectFit
        self.view.addSubview(imageView)
        
        
        let subTitleLabelPro = UILabel()
        if Devices.isPad {
            subTitleLabelPro.frame = CGRect(x: 65, y: statusBarView.frame.maxY+200, width: view.frame.width - 130, height: 20)
            
        }else{
            subTitleLabelPro.frame = CGRect(x: 65, y: statusBarView.frame.maxY+60, width: view.frame.width - 130, height: 20)
            
        }
        
        subTitleLabelPro.text = "PREMIUM VERSION".localize()
        subTitleLabelPro.numberOfLines = 0
        subTitleLabelPro.textColor = UIColor.darkGray
        subTitleLabelPro.textAlignment = .center
        subTitleLabelPro.font = UIFont(name: "Helvetica", size: 20)
        self.view.addSubview(subTitleLabelPro)
        
        let subTitleLabel = UILabel()
        subTitleLabel.frame = CGRect(x: 65, y: subTitleLabelPro.frame.maxY, width: view.frame.width - 130, height: 72)
        
        let subtitle = "Purchase The Premium Version Now & You Save 50%".localize()
            + "\n"
            + "Unlock All The Premium Features".localize()
            + "\n"
            + "Remove Advertisement".localize()
        subTitleLabel.text = subtitle
        subTitleLabel.numberOfLines = 0
        subTitleLabel.textColor = UIColor.darkGray
        subTitleLabel.textAlignment = .center
        subTitleLabel.font = UIFont(name: "Helvetica", size: 15)
        subTitleLabel.spacing = 3
        subTitleLabel.minimumScaleFactor = 0.5
        self.view.addSubview(subTitleLabel)
        
        
        
        // Iap
        let monthButton = UIButton()
        let x = (view.frame.width/2)-100
        monthButton.frame = CGRect(x: CGFloat(x), y: subTitleLabel.frame.maxY+17, width: 200, height: 40)
        
        
        monthButton.setTitleColor(UIColor.white, for: .normal)
        monthButton.backgroundColor = UIColor(red: 0/255, green: 118/255, blue: 183/255, alpha: 1)
        monthButton.titleLabel?.textColor = .white
        monthButton.titleLabel?.font = UIFont(name: "Helvetica", size: 16)
        if Devices.isIphone {
            cancelButton.titleLabel?.font = UIFont(name: "Helvetica", size: 15)
        }
        monthButton.contentHorizontalAlignment = .center
        monthButton.layer.cornerRadius = 20
        monthButton.addTarget(self, action: #selector(monthlyPurchaseButton), for: .touchUpInside)
        self.view.addSubview(monthButton)
        
        
        let yearButton = UIButton()
      
        yearButton.frame = CGRect(x: CGFloat(x), y: monthButton.frame.maxY+17, width: 200, height: 40)
        
        
        yearButton.setTitleColor(UIColor.white, for: .normal)
        yearButton.backgroundColor = UIColor(red: 0/255, green: 118/255, blue: 183/255, alpha: 1)
        yearButton.titleLabel?.textColor = .white
        yearButton.titleLabel?.font = UIFont(name: "Helvetica", size: 16)
       
        yearButton.contentHorizontalAlignment = .center
        yearButton.layer.cornerRadius = 20
        yearButton.addTarget(self, action: #selector(YearlyPurchaseButton), for: .touchUpInside)
        self.view.addSubview(yearButton)
        
        
        

        
        setMonthelyButtonText(button: monthButton, price: 4.99)
        setYearlyButtonText(button: yearButton, price: 39.99)
        
        
         SwiftyStoreKit.retrieveProductsInfo([MONTH_KEY]) { result in
            if let product = result.retrievedProducts.first {
                self.setMonthelyButtonText(button:monthButton,price: product.price.doubleValue, product:product)
                
            }
            else if let invalidProductId = result.invalidProductIDs.first {
                print("Invalid product identifier: \(invalidProductId)")
            }
            else {
                print("Error: \(result.error)")
            }
        }
        
         SwiftyStoreKit.retrieveProductsInfo([YEAR_KEY]) { result in
            if let product = result.retrievedProducts.first {
                self.setYearlyButtonText(button:yearButton,price: product.price.doubleValue, product:product)
                
            }
            else if let invalidProductId = result.invalidProductIDs.first {
                print("Invalid product identifier: \(invalidProductId)")
            }
            else {
                print("Error: \(result.error)")
            }
        }
        
    }
    
    
   
    
    fileprivate func setMonthelyButtonText(button:UIButton, price:Double, product:SKProduct? = nil) {
        var originalPrice:Double = price*2
        var currentPrice = "$\(price)"
        var currency = "$"
        
        if let product = product {
            originalPrice = ((product.price.doubleValue * 2) + 0.01).rounded(toPlaces: 2)
            currentPrice = product.localizedPrice!
            currency = "\(currentPrice.first ?? "$")"
            
        }
        button.setTitle("\(currentPrice)/month".localize(), for: .normal)
    }
    
    fileprivate func setYearlyButtonText(button:UIButton, price:Double, product:SKProduct? = nil) {
        var originalPrice:Double = price*2
        var currentPrice = "$\(price)"
        var currency = "$"
        
        if let product = product {
            originalPrice = ((product.price.doubleValue * 2) + 0.01).rounded(toPlaces: 2)
            currentPrice = product.localizedPrice!
            currency = "\(currentPrice.first ?? "$")"
            
        }
        button.setTitle("\(currentPrice)/year".localize(), for: .normal)
    }
    
    
    
//    
//    fileprivate func setPurchaseButtonText(button:UIButton, price:Double, product:SKProduct? = nil) {
//        var originalPrice:Double = ((price*2)+0.01).rounded(toPlaces: 2)
//        var currentPrice = "$\(price)"
//        var currency = "$"
//        
//        if let product = product {
//            originalPrice = ((product.price.doubleValue * 2)+0.01 ).rounded(toPlaces: 2)
//            currentPrice = product.localizedPrice!
//            currency = "\(currentPrice.first ?? "$")"
//          
//        }
//       
//        let attributedString = NSMutableAttributedString()
//        
//        let off = "Buy".localize() + " : "
//        attributedString.append(NSMutableAttributedString(string: " \(off)"))
//        attributedString.append(NSMutableAttributedString(string:  " \(currency)\(originalPrice)", attributes: [NSAttributedString.Key.strikethroughStyle : 1 ,NSAttributedString.Key.baselineOffset : 0]))
//        
//        attributedString.append(NSMutableAttributedString(string: "  \(currentPrice)"))
//       
//        
//        button.setAttributedTitle(attributedString, for: .normal)
//     }
//    
//    
//    
    
    
    
    
    @objc func cancelButtonAction() {
         self.dismiss(animated: true)
    }
    
    @objc func restoreButtonAction() {
        showActivityIndicator()
        SwiftyStoreKit.restorePurchases(atomically: true) { results in
            self.hideActivityIndicator()
            if results.restoreFailedPurchases.count > 0 {
                Alert.alertWithMessage(self, message: "Restore Failed.".localize()) {
                    self.dismiss(animated: true, completion: nil)
                   
                }
            }
            else if results.restoredPurchases.count > 0 {
                results.restoredPurchases.forEach { (p) in
                    
                 
                    if(p.productId == MONTH_KEY){
                        // Upgrade to pro
                        UserDefaults.standard.set(true, forKey: p.productId)
                        UserDefaults.standard.set(true, forKey: "COLORBOOK")
                    }else if(p.productId == YEAR_KEY){
                        // Upgrade to pro
                        UserDefaults.standard.set(true, forKey: p.productId)
                        UserDefaults.standard.set(true, forKey: "COLORBOOK")
                    
                    }
                    

                    
                    Alert.alertWithMessage(self, message: "Restore Successful.".localize()) {
                        self.dismiss(animated: true, completion: nil)
                        NotificationCenter.default.post(
                            name: NSNotification.Name.init("DidPurchased"),
                            object: nil
                        )
                    }
                    
                    
                    
                }
                
                
                
                
                
                
                
                
            }
            else {
                Alert.alertWithMessage(self, message: "Nothing to Restore.".localize()) {
                    self.dismiss(animated: true, completion: nil)
                   
                }
               
            }
        }
        
    }
    
    
    @objc func monthlyPurchaseButton(){
        
        
        showActivityIndicator()
        SwiftyStoreKit.purchaseProduct(MONTH_KEY, quantity: 1, atomically: true) { result in
            self.hideActivityIndicator()
            switch result {
            case .success(let purchase):
                UserDefaults.standard.set(true, forKey: purchase.productId)
                Alert.alertWithMessage(self, message: "Purchase Successful.".localize()) {
                    self.dismiss(animated: true, completion: nil)
                    NotificationCenter.default.post(
                        name: NSNotification.Name.init("DidPurchased"),
                        object: nil
                    )
                }
                
                
            case .error(let error):
                Alert.alertWithMessage(self, message: "Purchase Failed.".localize()) {
                    self.dismiss(animated: true, completion: nil)
                    
                }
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
            }
        }
        
        
        
        
    }
    
    @objc func YearlyPurchaseButton(){
        
        
        showActivityIndicator()
        SwiftyStoreKit.purchaseProduct(YEAR_KEY, quantity: 1, atomically: true) { result in
            self.hideActivityIndicator()
            switch result {
            case .success(let purchase):
                UserDefaults.standard.set(true, forKey: purchase.productId)
                Alert.alertWithMessage(self, message: "Purchase Successful.".localize()) {
                    self.dismiss(animated: true, completion: nil)
                    NotificationCenter.default.post(
                        name: NSNotification.Name.init("DidPurchased"),
                        object: nil
                    )
                }
                
                
            case .error(let error):
                Alert.alertWithMessage(self, message: "Purchase Failed.".localize()) {
                    self.dismiss(animated: true, completion: nil)
                    
                }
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
            }
        }
        
        
        
        
    }
    
    
    func showActivityIndicator() {
        
        activityIndicator = NVActivityIndicatorView(frame: CGRect(x: 0, y: 0, width: 100, height: 100))
        activityIndicator.center = self.view.center
        activityIndicator.type = .ballSpinFadeLoader
        activityIndicator.color = UIColor(red: 0/255, green: 118/255, blue: 183/255, alpha: 1)
        self.view.addSubview(activityIndicator)
        
        activityIndicator.startAnimating()
        UIApplication.shared.beginIgnoringInteractionEvents()
    }
    
    func hideActivityIndicator() {
        
        DispatchQueue.main.async {
            self.activityIndicator.stopAnimating()
            self.activityIndicator.removeFromSuperview()
            UIApplication.shared.endIgnoringInteractionEvents()
        }
    }
    
    
      
    
}

extension Double {
    /// Rounds the double to decimal places value
    func rounded(toPlaces places:Int) -> Double {
        let divisor = pow(10.0, Double(places))
        return (self * divisor).rounded() / divisor
    }
}
