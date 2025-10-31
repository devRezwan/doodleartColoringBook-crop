//
//  SettingsViewController.swift
//  sketch-book
//
//  Created by Odyssey Apps on 11/6/22.
//


import UIKit
import MessageUI
import StoreKit

protocol SettingsViewControllerDeleagete{
    func didsetSettingVCback()
}

class SettingsViewController: UIViewController, UITableViewDelegate, UITableViewDataSource, MFMailComposeViewControllerDelegate {
    
    //MARK: Properties
    var tableView: UITableView = UITableView()
    var headerTitles = [
        
        "Help And Support".localize(),
        //"Follow Us On".localize(),
        "Others".localize(),
        "Odyssey Apps Ltd."
    ]
    var imageArray_Section0: [UIImage] = [
        
        UIImage(named: "store")!,
        UIImage(named: "help")!,
        UIImage(named: "tellAFriend")!,
        UIImage(named: "contactUs")!,
        UIImage(named: "shareApp")!,
        UIImage(named: "writeAReview")!,
        UIImage(named: "moreApps")!
    ]
    var imageArray_Section1: [UIImage] = [
        
        UIImage(named: "settings-facebook")!,
        UIImage(named: "twitterNew")!,
        UIImage(named: "instagram")!,
        UIImage(named: "linkedIn")!
    ]
    var imageArray_Section2: [UIImage] = [
        
        UIImage(named: "privacyPolicy")!,
        UIImage(named: "termsOfUse")!
    ]
    var option_Section0: [String] = [
        
        "Store".localize(),
        "Help".localize(),
        "Tell A Friend".localize(),
        "Contact Us".localize(),
        "Share This App".localize(),
        "Give Us A Review".localize(),
        "More Apps".localize()
    ]
    var option_Section1: [String] = [
        
        "Facebook",
        "Twitter",
        "Instagram",
        "LinkedIn"
    ]
    var option_Section2: [String] = [
        
        "Privacy Policy".localize(),
        "Terms of Use".localize()
    ]
    
    
    
    var delaget:SettingsViewControllerDeleagete!

    //MARK: Methods
    override func viewDidLoad() {
        
        super.viewDidLoad()
        NotificationCenter.default.addObserver(self, selector: #selector(openHomeView), name: Notification.Name("StartCrossView"), object: nil)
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
        
        //statusBar view
        let statusBarView = UIView()
        if #available(iOS 11.0, *) {
            
            statusBarView.frame = CGRect(x: 0, y: (UIApplication.shared.keyWindow?.safeAreaInsets.top)!, width: self.view.frame.width, height: 50)
        } else {
            
            statusBarView.frame = CGRect(x: 0, y: 0, width: self.view.frame.width, height: 50)
        }
        statusBarView.backgroundColor = UIColor(red: 0/255, green: 118/255, blue: 183/255, alpha: 1)
        self.view.addSubview(statusBarView)
        
        let safeL = UIApplication.shared.keyWindow?.safeAreaInsets.left ?? 0
        
        
        //back button
        let backButton = UIButton()
        backButton.frame = CGRect(x: 10 + safeL, y: 0, width: 300, height: 50)
        backButton.setTitle("Back".localize(), for: .normal)
        backButton.setTitleColor(UIColor.white, for: .normal)
        backButton.titleLabel?.font = UIFont(name: "Helvetica", size: 16)
        if UIDevice.current.userInterfaceIdiom == .phone {
            
            backButton.titleLabel?.font = UIFont(name: "Helvetica", size: 15)
        }
        backButton.contentHorizontalAlignment = .left
        backButton.addTarget(self, action: #selector(backButtonAction), for: .touchDown)
        statusBarView.addSubview(backButton)
        
        //settings label
        let settingLabel = UILabel()
        settingLabel.frame = CGRect(x: statusBarView.frame.width/2 - 150, y: 0, width: 300, height: 50)
        settingLabel.text = "Settings".localize()
        settingLabel.textColor = UIColor.white
        settingLabel.font = UIFont(name: "Helvetica-Bold", size: 20)
        if UIDevice.current.userInterfaceIdiom == .phone {
            
            settingLabel.font = UIFont(name: "Helvetica-Bold", size: 18)
        }
        settingLabel.textAlignment = .center
        statusBarView.addSubview(settingLabel)
        
        //create table view
        if #available(iOS 11.0, *) {
            tableView.frame = CGRect(x: (UIApplication.shared.keyWindow?.safeAreaInsets.left)!, y: statusBarView.frame.maxY, width: self.view.frame.width - (UIApplication.shared.keyWindow?.safeAreaInsets.left)! - (UIApplication.shared.keyWindow?.safeAreaInsets.right)!, height: self.view.frame.height - statusBarView.frame.height - (UIApplication.shared.keyWindow?.safeAreaInsets.top)! - (UIApplication.shared.keyWindow?.safeAreaInsets.bottom)!)
        } else {
            tableView.frame = CGRect(x: 0, y: statusBarView.frame.maxY, width: self.view.frame.width, height: self.view.frame.height - statusBarView.frame.height)
        }
        tableView.delegate                = self
        tableView.dataSource              = self
        tableView.isScrollEnabled         = true
        tableView.allowsMultipleSelection = false
        tableView.separatorColor          = UIColor.black
        tableView.backgroundColor         = self.view.backgroundColor
        tableView.tableFooterView         = UIView()
       
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "cell")
        self.view.addSubview(tableView)
    }
    
    //MARK: Back button action
    @objc func backButtonAction() {
        self.dismiss(animated: true, completion: {
            self.delaget.didsetSettingVCback()
            
        })
    }
    
    //MARK: TableView delegate
    func numberOfSections(in tableView: UITableView) -> Int {
        
        return headerTitles.count
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        
        if section == 0 {
            
            return option_Section0.count
        }
            
//        else if section == 1 {
//
//            return option_Section1.count
//        }
            
        else if section == 1 {
            
            return option_Section2.count
        }
            
        else {
            
            return 0
        }
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        
        if UIDevice.current.userInterfaceIdiom == .pad {
            
            return 60
        }
        else {
            
            return 50
        }
    }
    
    func tableView(_ tableView: UITableView, willDisplay cell: UITableViewCell, forRowAt indexPath: IndexPath) {
        
        cell.backgroundColor = UIColor.white
    }
    
    func tableView(_ tableView: UITableView, titleForHeaderInSection section: Int) -> String? {
        
        return headerTitles[section]
    }
    
    func tableView(_ tableView: UITableView, willDisplayHeaderView view: UIView, forSection section: Int) {
        view.tintColor = #colorLiteral(red: 0.8980392157, green: 0.8980392157, blue: 0.8980392157, alpha: 1)
        let header = view as! UITableViewHeaderFooterView
        
        if section == 0 || section == 1{
            
            if UIDevice.current.userInterfaceIdiom == .pad {
                
                header.textLabel?.font = UIFont(name: "Helvetica-Bold", size: 20)
            }
            else {
                header.textLabel?.font = UIFont(name: "Helvetica-Bold", size: 15)
            }
            
            header.textLabel?.textAlignment = .left
        }
        else {
            
            if UIDevice.current.userInterfaceIdiom == .pad {
                
                header.textLabel?.font = UIFont(name: "Helvetica-Bold", size: 16)
            }
            else {
                
                header.textLabel?.font = UIFont(name: "Helvetica-Bold", size: 13)
            }
            
            header.textLabel?.textAlignment = .center
        }
        
        header.textLabel?.textColor = UIColor(red: 41/255, green: 41/255, blue: 41/255, alpha: 1)
    }
    
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        
        if UIDevice.current.userInterfaceIdiom == .pad {
            
            if section == 0 || section == 1 {
                
                return 60.0
            }
            else {
                
                return 70.0
            }
        }
        else {
            
            if section == 0 || section == 1{
                
                return 50.0
            }
            else {
                return 60.0
            }
        }
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let cell = UITableViewCell()
        
        //set the full width of separator
        cell.preservesSuperviewLayoutMargins = false
        cell.separatorInset = UIEdgeInsets.zero
        cell.layoutMargins = UIEdgeInsets.zero
        
        //image view
        let imageView = UIImageView()
        if UIDevice.current.userInterfaceIdiom == .pad {
            
            imageView.frame = CGRect(x: 20, y: 2.5, width: 55, height: 55)
        }
            
        else {
            
            imageView.frame = CGRect(x: 5, y: 2.5, width: 45, height: 45)
        }
        
        if indexPath.section == 0 {
            
            imageView.image = imageArray_Section0[indexPath.row]
        }
            
//        else if indexPath.section == 1 {
//
//            imageView.image = imageArray_Section1[indexPath.row]
//        }
            
        else if indexPath.section == 1 {
            
            imageView.image = imageArray_Section2[indexPath.row]
        }
        
        //option name label
        let nameLabel = UILabel()
        if UIDevice.current.userInterfaceIdiom == .pad {
            
            nameLabel.frame = CGRect(x: imageView.frame.maxX + 5, y: 2.5, width: cell.frame.width - 80, height: 55)
        }
            
        else {
            
            nameLabel.frame = CGRect(x: imageView.frame.maxX + 5, y: 2.5, width: cell.frame.width - 55, height: 45)
        }
        
        nameLabel.textAlignment = .left
        nameLabel.textColor = UIColor(red: 56/255, green: 56/255, blue: 56/255, alpha: 1)
        
        if UIDevice.current.userInterfaceIdiom == .pad {
            
            nameLabel.font = UIFont(name: "Helvetica", size: 20)
        }
        else {
            
            nameLabel.font = UIFont(name: "Helvetica", size: 15)
        }
        
        if indexPath.section == 0 {
            
            nameLabel.text = option_Section0[indexPath.row]
        }
            
//        else if indexPath.section == 1 {
//
//            nameLabel.text = option_Section1[indexPath.row]
//        }
            
        else if indexPath.section == 1 {
            
            nameLabel.text = option_Section2[indexPath.row]
        }
        
        cell.accessoryType = .disclosureIndicator
        
        cell.addSubview(imageView)
        cell.addSubview(nameLabel)
        
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        
        let cell = tableView.cellForRow(at: indexPath as IndexPath)
        let cellBackgroundView = UIView()
        cellBackgroundView.backgroundColor = UIColor.clear
        cell?.selectedBackgroundView = cellBackgroundView
        
        tableView.reloadData()
        
        if indexPath.section == 0 {
            
            if indexPath.row == 0 {
                
                openIAP()
            }
            
            if indexPath.row == 1 {
                
                self.dismiss(animated: true) {
                    NotificationCenter.default.post(
                        name: NSNotification.Name.init("DrawHelpView"),
                        object: nil)
                }
            }
            
            if indexPath.row == 2 {
                
                mailToTellAFriend()
            }
            
            if indexPath.row == 3 {
                
                contactUs()
            }
            
            if indexPath.row == 4 {
                
                //share app url via airdrop
                let objectsToShare:URL = URL(string: "http://itunes.apple.com/US/app/id993420685")!
                let sharedObjects:[AnyObject] = [objectsToShare as AnyObject]
                let activityViewController = UIActivityViewController(activityItems : sharedObjects, applicationActivities: nil)
                activityViewController.popoverPresentationController?.sourceView = self.view
                activityViewController.popoverPresentationController?.sourceRect = CGRect(x: self.view.frame.midX, y: self.view.frame.midY, width: 0, height: 0)
                DispatchQueue.main.async {
                    
                    self.present(activityViewController, animated: true, completion: nil)
                }
            }
            
            if indexPath.row == 5 {
                
                goToAppStoreForReview()
            }
            
            if indexPath.row == 6 {
                
                DispatchQueue.main.async {
                    
                    let vc = MoreAppsViewController()
                    vc.modalPresentationStyle = .fullScreen
                    self.present(vc, animated: true, completion: nil)
                }
            }
        }
         /*
        else if indexPath.section == 1 {
            
            if indexPath.row == 0 {
                
                if #available(iOS 10.0, *) {
                    
                    UIApplication.shared.open(URL(string : "http://www.facebook.com/Odyssey-Apps-Ltd-1430982826963290/")!, options: convertToUIApplicationOpenExternalURLOptionsKeyDictionary([:]), completionHandler: nil)
                }
                    
                else {
                    
                    UIApplication.shared.openURL(URL(string : "http://www.facebook.com/Odyssey-Apps-Ltd-1430982826963290/")!)
                }
            }
            
            if indexPath.row == 1 {
                
                if #available(iOS 10.0, *) {
                    
                    UIApplication.shared.open(URL(string : "http://twitter.com/odysseyappsltd")!, options: convertToUIApplicationOpenExternalURLOptionsKeyDictionary([:]), completionHandler: nil)
                }
                    
                else {
                    
                    UIApplication.shared.openURL(URL(string : "http://twitter.com/odysseyappsltd")!)
                }
            }
            
            if indexPath.row == 2 {
                
                if #available(iOS 10.0, *) {
                    
                    UIApplication.shared.open(URL(string : "http://www.instagram.com/odysseyapps/?hl=en")!, options: convertToUIApplicationOpenExternalURLOptionsKeyDictionary([:]), completionHandler: nil)
                }
                    
                else {
                    
                    UIApplication.shared.openURL(URL(string : "http://www.instagram.com/odysseyapps/?hl=en")!)
                }
            }
            
            if indexPath.row == 3 {
                
                if #available(iOS 10.0, *) {
                    
                    UIApplication.shared.open(URL(string : "http://www.linkedin.com/company/13280895/")!, options: convertToUIApplicationOpenExternalURLOptionsKeyDictionary([:]), completionHandler: nil)
                }
                    
                else {
                    
                    UIApplication.shared.openURL(URL(string : "http://www.linkedin.com/company/13280895/")!)
                }
            }
        }
          */
            
        else if indexPath.section == 1 {
            
            if indexPath.row == 0 {
                
                //privacy policy
                if #available(iOS 10.0, *) {
                    UIApplication.shared.open(URL(string : "http://www.odysseyapps.com/privacy-policy/")!, options: convertToUIApplicationOpenExternalURLOptionsKeyDictionary([:]), completionHandler: nil)
                } else {
                    UIApplication.shared.openURL(URL(string : "http://www.odysseyapps.com/privacy-policy/")!)
                }
            }
            
            if indexPath.row == 1 {
                
                //terms of use
                if #available(iOS 10.0, *) {
                    UIApplication.shared.open(URL(string : "http://www.odysseyapps.com/terms-of-use/")!, options: convertToUIApplicationOpenExternalURLOptionsKeyDictionary([:]), completionHandler: nil)
                } else {
                    UIApplication.shared.openURL(URL(string : "http://www.odysseyapps.com/terms-of-use/")!)
                }
            }
        }
    }
    
    func mailToTellAFriend() {
        
        if( MFMailComposeViewController.canSendMail() ) {
            
            let mailComposer = MFMailComposeViewController()
            let sub = "Doodle Art".localize()
            let appLink = "App Link".localize()
            let message = "I find this app very helpful. I think you may like it too! Check it out:".localize()
            mailComposer.mailComposeDelegate = self
            
            mailComposer.setSubject("\(sub)")
            
            mailComposer.setMessageBody( "<p>\(message)</p><a href='http://itunes.apple.com/US/app/id993420685'>\(appLink)</a>", isHTML: true)
            
            mailComposer.addAttachmentData(UIImage(named: "AppIcon")!.jpegData(compressionQuality: CGFloat(1.0))!, mimeType: "image/jpeg", fileName:  "test.jpeg")
            
            present(mailComposer, animated: true, completion: nil)
        }
            
        else {
            
            let alert = UIAlertController(title: "No Mail Account".localize(),
                                          message: "Please check your mail account settings and try again.".localize(),
                                          preferredStyle: .alert )
            
            let alertAction = UIAlertAction(title: "OK".localize(),
                                            style: .default,
                                            handler: nil
            )
            alert.addAction(alertAction)
            
            self.present(alert, animated: true, completion: nil)
        }
    }
    
    func contactUs() {
        
        if( MFMailComposeViewController.canSendMail() ) {
            
            let mailComposer = MFMailComposeViewController()
            let modelName = UIDevice.current.modelName
            let systemVersion = UIDevice.current.systemVersion
            let appName = "Doodle Art".localize()
            let message = "Compose your message here.".localize()
            let av = "App Version:"
            let dm = "Device Model:"
            let sv = "System Version:"
            let version = Bundle.main.infoDictionary?["CFBundleShortVersionString"]
            mailComposer.mailComposeDelegate = self
            mailComposer.setSubject(appName)
            mailComposer.setToRecipients(["support@odysseyapps.com"])
            
            mailComposer.setMessageBody( "<p><br>\(message)<br><br><br><br><br><br><br><br><br>\(av)\(version!)<br>\(dm)\(modelName)<br>\(sv)\(systemVersion)</p>", isHTML: true)
            
            present(mailComposer, animated: true, completion: nil)
        }
            
        else {
            
            let alert = UIAlertController(title: "No Mail Account".localize(),
                                          message: "Please check your mail account settings and try again.".localize(),
                                          preferredStyle: .alert )
            
            let alertAction = UIAlertAction(title: "OK".localize(),
                                            style: .default,
                                            handler: nil
            )
            alert.addAction(alertAction)
            
            self.present(alert, animated: true, completion: nil)
        }
    }
    
    func mailComposeController(_ controller:MFMailComposeViewController, didFinishWith result:MFMailComposeResult, error:Error?) {
        
        switch result.rawValue {
        case MFMailComposeResult.cancelled.rawValue:
            print("Mail cancelled")
            self.dismiss(animated: true, completion: nil)
            
        case MFMailComposeResult.saved.rawValue:
            print("Mail saved")
            self.dismiss(animated: true, completion: nil)
            
        case MFMailComposeResult.sent.rawValue:
            print("Mail sent")
            self.dismiss(animated: true, completion: nil)
            let alert = UIAlertController(title: "✅", message: "Mail has been sent.".localize(), preferredStyle: UIAlertController.Style.alert)
            alert.addAction(UIAlertAction(title: "OK".localize(), style: UIAlertAction.Style.default, handler: nil))
            self.present(alert, animated: true, completion: nil)
            
        case MFMailComposeResult.failed.rawValue:
            
            self.dismiss(animated: true, completion: nil)
            let alert = UIAlertController(title: "⚠️", message: "Sending failed.".localize(), preferredStyle: UIAlertController.Style.alert)
            alert.addAction(UIAlertAction(title: "OK".localize(), style: UIAlertAction.Style.default, handler: nil))
            self.present(alert, animated: true, completion: nil)
            print("Mail sent failure: %@", [error!.localizedDescription])
            
        default:
            break
        }
    }
    
    func goToAppStoreForReview() {
        
//        let appUrl = URL(string: "http://itunes.apple.com/US/app/id993420685")!
        
        
        if #available(iOS 13, *) {
            DispatchQueue.main.async {
                let vc = SKStoreProductViewController()
                vc.loadProduct(withParameters: [SKStoreProductParameterITunesItemIdentifier : NSNumber(value: 993420685)], completionBlock: nil)
                self.present(vc, animated: true)
            }
        } else {
            self.OpenURL(url: "http://itunes.apple.com/US/app/id993420685")
        }
        
        
        
        
    }
}



public extension UIDevice {
    var modelName: String {
        var systemInfo = utsname()
        uname(&systemInfo)
        let machineMirror = Mirror(reflecting: systemInfo.machine)
        let identifier = machineMirror.children.reduce("") { identifier, element in
            guard let value = element.value as? Int8, value != 0 else { return identifier }
            return identifier + String(UnicodeScalar(UInt8(value)))
        }
        
        switch identifier {
        case "iPod5,1":                                 return "iPod Touch 5"
        case "iPod7,1":                                 return "iPod Touch 6"
        case "iPhone3,1", "iPhone3,2", "iPhone3,3":     return "iPhone 4"
        case "iPhone4,1":                               return "iPhone 4s"
        case "iPhone5,1", "iPhone5,2":                  return "iPhone 5"
        case "iPhone5,3", "iPhone5,4":                  return "iPhone 5c"
        case "iPhone6,1", "iPhone6,2":                  return "iPhone 5s"
        case "iPhone7,2":                               return "iPhone 6"
        case "iPhone7,1":                               return "iPhone 6 Plus"
        case "iPhone8,1":                               return "iPhone 6s"
        case "iPhone8,2":                               return "iPhone 6s Plus"
        case "iPhone9,1", "iPhone9,3":                  return "iPhone 7"
        case "iPhone9,2", "iPhone9,4":                  return "iPhone 7 Plus"
        case "iPhone8,4":                               return "iPhone SE"
        case "iPhone10,1", "iPhone10,4":                return "iPhone 8"
        case "iPhone10,2", "iPhone10,5":                return "iPhone 8 Plus"
        case "iPhone10,3", "iPhone10,6":                return "iPhone X"
        case "iPad2,1", "iPad2,2", "iPad2,3", "iPad2,4":return "iPad 2"
        case "iPad3,1", "iPad3,2", "iPad3,3":           return "iPad 3"
        case "iPad3,4", "iPad3,5", "iPad3,6":           return "iPad 4"
        case "iPad4,1", "iPad4,2", "iPad4,3":           return "iPad Air"
        case "iPad5,3", "iPad5,4":                      return "iPad Air 2"
        case "iPad6,11", "iPad6,12":                    return "iPad 5"
        case "iPad2,5", "iPad2,6", "iPad2,7":           return "iPad Mini"
        case "iPad4,4", "iPad4,5", "iPad4,6":           return "iPad Mini 2"
        case "iPad4,7", "iPad4,8", "iPad4,9":           return "iPad Mini 3"
        case "iPad5,1", "iPad5,2":                      return "iPad Mini 4"
        case "iPad6,3", "iPad6,4":                      return "iPad Pro 9.7 Inch"
        case "iPad6,7", "iPad6,8":                      return "iPad Pro 12.9 Inch"
        case "iPad7,1", "iPad7,2":                      return "iPad Pro 12.9 Inch 2. Generation"
        case "iPad7,3", "iPad7,4":                      return "iPad Pro 10.5 Inch"
        case "AppleTV5,3":                              return "Apple TV"
        case "AppleTV6,2":                              return "Apple TV 4K"
        case "AudioAccessory1,1":                       return "HomePod"
        case "i386", "x86_64":                          return "Simulator"
        default:                                        return identifier
        }
    }
    
}

// Helper function inserted by Swift 4.2 migrator.
fileprivate func convertToUIApplicationOpenExternalURLOptionsKeyDictionary(_ input: [String: Any]) -> [UIApplication.OpenExternalURLOptionsKey: Any] {
    return Dictionary(uniqueKeysWithValues: input.map { key, value in (UIApplication.OpenExternalURLOptionsKey(rawValue: key), value)})
}

