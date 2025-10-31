//
//  MoreAppsViewController.swift
//  DrawPad
//
//  Created by MacSSD on 11/15/18.
//  Copyright © 2018 Cloud App. All rights reserved.
//

import UIKit
import SafariServices
import StoreKit

class MoreAppsViewController: UIViewController, FSPagerViewDataSource, FSPagerViewDelegate {


    
    
    //MARK: Methods
    override func viewDidLoad() {
        
        super.viewDidLoad()
        NotificationCenter.default.addObserver(self, selector: #selector(openHomeView), name: Notification.Name("StartCrossView"), object: nil)
        self.view.backgroundColor = UIColor.white
        
        self.setUpView()
        
        setSketchBookAlert()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        
        super.viewWillAppear(animated)
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        
        super.viewWillDisappear(animated)
    }
    
    override func didReceiveMemoryWarning() {
        
        super.didReceiveMemoryWarning()
    }
    
    //MARK: Set up view
    func setUpView() {
        
        //status bar
        let statusBarView = UIView()
        if #available(iOS 11.0, *) {
            statusBarView.frame = CGRect(x: 0, y: (UIApplication.shared.keyWindow?.safeAreaInsets.top)!, width: self.view.frame.width, height: 50)
        } else {
            // Fallback on earlier versions
        }
        statusBarView.backgroundColor = UIColor(red: 0/255, green: 118/255, blue: 183/255, alpha: 1)
        self.view.addSubview(statusBarView)
        
        let safeL = UIApplication.shared.keyWindow?.safeAreaInsets.left ?? 0
        
        //cancel button
        let cancelButton = UIButton()
        cancelButton.frame = CGRect(x: 10 + safeL, y: 0, width: 100, height: 50)
        cancelButton.setTitle("Cancel".localize(), for: .normal)
        cancelButton.setTitleColor(UIColor.white, for: .normal)
        cancelButton.titleLabel?.font = UIFont(name: "Helvetica", size: 14)
        cancelButton.contentHorizontalAlignment = .left
        cancelButton.addTarget(self, action: #selector(cancelButtonAction), for: .touchDown)
        statusBarView.addSubview(cancelButton)
        
        //more apps label
        let moreAppsLabel = UILabel()
        moreAppsLabel.frame = CGRect(x: statusBarView.frame.width/2 - 100, y: 0, width: 200, height: 50)
        moreAppsLabel.text = "More Apps".localize()
        moreAppsLabel.textAlignment = .center
        moreAppsLabel.textColor = UIColor.white
        moreAppsLabel.font = UIFont(name: "Helvetica-Bold", size: 20)
        statusBarView.addSubview(moreAppsLabel)
        
        //pager view
        let pagerView = FSPagerView()
        if #available(iOS 11.0, *) {
            pagerView.frame = CGRect(x: 0, y: statusBarView.frame.maxY, width: self.view.frame.width, height: self.view.frame.height - statusBarView.frame.height - (UIApplication.shared.keyWindow?.safeAreaInsets.top)! - (UIApplication.shared.keyWindow?.safeAreaInsets.bottom)!)
        } else {
            // Fallback on earlier versions
        }
        pagerView.register(FSPagerViewCell.self, forCellWithReuseIdentifier: "cell")
        pagerView.transformer = FSPagerViewTransformer(type: .linear)
        pagerView.interitemSpacing = 10
        pagerView.dataSource = self
        pagerView.delegate = self
        
        if UIDevice.current.userInterfaceIdiom == .pad {
            
            pagerView.itemSize = CGSize(width: (self.view.frame.height - 300)/1.776, height: self.view.frame.height - 300)
        }
        else {
            
            pagerView.itemSize = CGSize(width: (self.view.frame.height - 100)/1.776, height: self.view.frame.height - 100)
        }
        
        self.view.addSubview(pagerView)
    }
    
    @objc func cancelButtonAction() {
        
        self.dismiss(animated: true, completion: nil)
    }
    
    //MARK: FSPagerView Delegate
    public func numberOfItems(in pagerView: FSPagerView) -> Int {
        
        return moreappsList.count
    }
    
    public func pagerView(_ pagerView: FSPagerView, cellForItemAt index: Int) -> FSPagerViewCell {
        
        let cell = pagerView.dequeueReusableCell(withReuseIdentifier: "cell", at: index)
        cell.imageView?.image = moreappsList[index].appImage
        return cell
    }
    
    func pagerView(_ pagerView: FSPagerView, didSelectItemAt index: Int){
        
        pagerView.deselectItem(at: index, animated: true)
        pagerView.scrollToItem(at: index, animated: true)
        

        if #available(iOS 13, *) {
            DispatchQueue.main.async {
                let vc = SKStoreProductViewController()
                vc.loadProduct(withParameters: [SKStoreProductParameterITunesItemIdentifier : NSNumber(value: moreappsList[index].appId)], completionBlock: nil)
                self.present(vc, animated: true)
            }
        } else {
            self.OpenURL(url: moreappsList[index].appUrl)
        }
        
        
        
       
    }

}

// Helper function inserted by Swift 4.2 migrator.
fileprivate func convertToUIApplicationOpenExternalURLOptionsKeyDictionary(_ input: [String: Any]) -> [UIApplication.OpenExternalURLOptionsKey: Any] {
	return Dictionary(uniqueKeysWithValues: input.map { key, value in (UIApplication.OpenExternalURLOptionsKey(rawValue: key), value)})
}





struct MoreApps{
    var appName : String
    var appImage : UIImage
    var appUrl : String
    var appId : Int
}


let moreappsList = [
    //MoreApps(appName: "Mirror Effect", appImage: #imageLiteral(resourceName: "Mirror-Effect"), appUrl: "http://apps.apple.com/us/app/mirror-photo-effect-camera/id1544936216", appId: 1544936216),
   
    MoreApps(appName: "Cut Paste", appImage: #imageLiteral(resourceName: "cut-paste"), appUrl: "http://apps.apple.com/us/app/id1229460656", appId: 1229460656),
    MoreApps(appName: "Collaging", appImage: #imageLiteral(resourceName: "collaging"), appUrl: "http://apps.apple.com/us/app/collaging-pic-collage-maker/id979588667", appId: 979588667),
   
    MoreApps(appName: "Add Music to Video", appImage: #imageLiteral(resourceName: "add-music4"), appUrl: "http://apps.apple.com/US/app/id1212839079", appId: 1212839079),
    MoreApps(appName: "Add Text on Photo & Video", appImage: #imageLiteral(resourceName: "add-text"), appUrl: "http://apps.apple.com/us/app/id1295004121", appId: 1295004121),
    MoreApps(appName: "Photo SlideShow", appImage: #imageLiteral(resourceName: "pic-Slide"), appUrl: "http://apps.apple.com/US/app/id1191313662", appId: 1191313662),
    //MoreApps(appName: "Sketch.Book", appImage: #imageLiteral(resourceName: "sketch-Book"), appUrl: "http://apps.apple.com/US/app/id993420685", appId: 993420685),
    MoreApps(appName: "Coloring Book", appImage: #imageLiteral(resourceName: "color-story"), appUrl: "http://apps.apple.com/US/app/id1316861057", appId: 1316861057),
    MoreApps(appName: "SCANNER", appImage: #imageLiteral(resourceName: "doc-scanner"), appUrl: "http://apps.apple.com/US/app/id1192981378", appId: 1192981378),
    MoreApps(appName: "Barcos - Barcode Scanne‪r‬", appImage: #imageLiteral(resourceName: "barcos"), appUrl: "http://apps.apple.com/US/app/id738375053", appId: 738375053)
    
]




