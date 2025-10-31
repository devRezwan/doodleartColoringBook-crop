//
//  BackgroundEditHelpViewController.swift
//  sketch-book
//
//  Created by Odyssey Apps on 1/3/23.
//

import UIKit
import AVKit

class BackgroundEditHelp: UIViewController, FSPagerViewDataSource, FSPagerViewDelegate {
    
    //MARK: Properties
    var scrollView = UIScrollView()
    var pageControll = UIPageControl()
 

    //MARK: Methods
    override func viewDidLoad() {
        
        super.viewDidLoad()
        NotificationCenter.default.addObserver(self, selector: #selector(openHomeView), name: Notification.Name("StartCrossView"), object: nil)
        UserDefaults.standard.set(true, forKey: "HelpScreen")
        
        self.setUpView()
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
        
        //statusBar view
        let statusBarView = UIView()
        if #available(iOS 11.0, *) {
            
            statusBarView.frame = CGRect(x: (UIApplication.shared.keyWindow?.safeAreaInsets.left)!, y: (UIApplication.shared.keyWindow?.safeAreaInsets.top)!, width: self.view.frame.width - (UIApplication.shared.keyWindow?.safeAreaInsets.left)! - (UIApplication.shared.keyWindow?.safeAreaInsets.right)!, height: 50)
        } else {
            
            statusBarView.frame = CGRect(x: 0, y: 0, width: self.view.frame.width, height: 50)
        }
        self.view.addSubview(statusBarView)
        
        //back button
        let skipButton = UIButton()
        skipButton.frame = CGRect(x: 10, y: 0, width: 300, height: 50)
        skipButton.setTitle("Back".localize(), for: .normal)
        skipButton.setTitleColor(UIColor(red: 0/255, green: 118/255, blue: 183/255, alpha: 1), for: .normal)
        skipButton.titleLabel?.font = UIFont(name: "Helvetica", size: 16)
        if UIDevice.current.userInterfaceIdiom == .phone {
            
            skipButton.titleLabel?.font = UIFont(name: "Helvetica", size: 15)
        }
        skipButton.contentHorizontalAlignment = .left
        skipButton.addTarget(self, action: #selector(skipButtonAction), for: .touchDown)
        statusBarView.addSubview(skipButton)
        
        //settings label
        let midLabel = UILabel()
        midLabel.frame = CGRect(x: statusBarView.frame.width/2 - 150, y: 0, width: 300, height: 50)
        midLabel.text = "Help".localize()
        midLabel.textColor = UIColor(red: 0/255, green: 118/255, blue: 183/255, alpha: 1)
        midLabel.font = UIFont(name: "Helvetica-Bold", size: 20)
        if UIDevice.current.userInterfaceIdiom == .phone {
            
            midLabel.font = UIFont(name: "Helvetica-Bold", size: 18)
        }
        midLabel.textAlignment = .center
        statusBarView.addSubview(midLabel)
        
        //pager view
        let pagerView = FSPagerView()
        if #available(iOS 11.0, *) {
            pagerView.frame = CGRect(x: (UIApplication.shared.keyWindow?.safeAreaInsets.left)!, y: statusBarView.frame.maxY, width: statusBarView.frame.width, height: self.view.frame.height - statusBarView.frame.height - (UIApplication.shared.keyWindow?.safeAreaInsets.top)! - (UIApplication.shared.keyWindow?.safeAreaInsets.bottom)!)
        } else {
            pagerView.frame = CGRect(x: 0, y: statusBarView.frame.maxY, width: statusBarView.frame.width, height: self.view.frame.height - statusBarView.frame.height)
        }
        pagerView.register(FSPagerViewCell.self, forCellWithReuseIdentifier: "cell")
        pagerView.transformer = FSPagerViewTransformer(type: .linear)
        pagerView.interitemSpacing = 10
        pagerView.dataSource = self
        pagerView.delegate = self
        
        
        
         pagerView.itemSize = getPageSize()
         self.view.addSubview(pagerView)
         self.view.backgroundColor = #colorLiteral(red: 0.937254902, green: 0.937254902, blue: 0.937254902, alpha: 1)
    }
    
    func getPageSize()->CGSize{
        
        let width = (self.view.frame.width / 10) * 7
        let height = (self.view.frame.height / 10) * 8
        let frameSize = CGSize(width: width, height: height)
        
        return AVMakeRect(aspectRatio: CGSize(width: 1245, height: 700),
                          insideRect: CGRect(origin: .zero, size: frameSize)).size
        
    }
    
    
    //MARK: Skip button action
   @objc func skipButtonAction() {
        
        self.dismiss(animated: true, completion: nil)
    }
    
    //MARK: FSPagerView Delegate
    public func numberOfItems(in pagerView: FSPagerView) -> Int {
        
        return DataAssets.bgEditHelp.count
    }
    
    public func pagerView(_ pagerView: FSPagerView, cellForItemAt index: Int) -> FSPagerViewCell {
        let cell = pagerView.dequeueReusableCell(withReuseIdentifier: "cell", at: index)
        
        let item = DataAssets.bgEditHelp[index]
        
        cell.imageView!.animationImages = item.images
        cell.imageView!.animationDuration = item.duration
        cell.imageView!.image = item.images[0]
        cell.isUserInteractionEnabled = false
        cell.imageView?.contentMode = .scaleAspectFit
        
        if index == 0{
            cell.imageView!.startAnimating()
        }else{
            cell.imageView!.stopAnimating()
        }
        
        return cell
        
    }
    
    func pagerViewWillBeginDragging(_ pagerView: FSPagerView) {
        let index = pagerView.currentIndex
        let cell = pagerView.cellForItem(at: index)
        cell!.imageView!.stopAnimating()


    }
    
    func pagerViewDidEndDecelerating(_ pagerView: FSPagerView) {
        let index = pagerView.currentIndex
        let cell = pagerView.cellForItem(at: index)
        cell!.imageView!.startAnimating()
    }
    
    
    
    

}

