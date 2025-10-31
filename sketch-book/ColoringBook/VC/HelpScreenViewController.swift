//
//  HelpScreenViewController.swift
//  doodleart
//
//  Created by Rezwan on 10/6/25.
//



import UIKit

@objcMembers
class HelpScreenViewController: UIViewController {
    
    @IBOutlet weak var helpImg: UIImageView!
    
    
    var  i:Int = 1
    override func viewDidLoad() {
        super.viewDidLoad()
        self.view.backgroundColor = UIColor (red: 173.0/255.0, green: 173.0/255.0, blue: 173.0/255.0, alpha: 1.0)
        
        // Help Img
        
        let tap = UITapGestureRecognizer(target: self, action: #selector(helpImgClick))
        helpImg.addGestureRecognizer(tap)
        helpImg.isUserInteractionEnabled = true
        helpImg.image = UIImage(named: getHelpImgList()[0])
        
        
    }
    
    
    
    @IBAction func dismissButton(_ sender: Any) {
        self.dismiss(animated: true, completion: nil)
    }
    
    
    func helpImgClick() {
        print("index Position :  \(i)")
        
        if i == getHelpImgList().count{
            self.dismiss(animated: true, completion: nil)
        }
        else{
            helpImg.image = UIImage(named: getHelpImgList()[i])
            
        }
        
        i += 1
        
    }
    
    func getHelpImgList() -> [String] {
        
        if UIDevice.current.userInterfaceIdiom == .pad{
            // Pad
            return  ["helpiPad1", "helpiPad2", "helpiPad3", "helpiPad4","helpiPad5","helpiPad6", "helpiPad7"];
            
        }else{
            if (UIScreen.main.bounds.height >= 812.0){
                // Iphone x
                return  ["helpiPhoneX1", "helpiPhoneX2", "helpiPhoneX3", "helpiPhoneX4", "helpiPhoneX5","helpiPhoneX6", "helpiPhoneX7"];
            }else{
                // Other device
                return  ["helpiPhone1", "helpiPhone2", "helpiPhone3", "helpiPhone4","helpiPhone5","helpiPhone6", "helpiPhone7"];
            }
            
        }
        
        
    }
    
    
    
    
    
}

