//
//  SketchBookAlertVC.swift
//  sketch-book
//
//  Created by Udoy Odyssey on 1/29/24.
//

import UIKit
import StoreKit

class SketchBookAlertVC: UIViewController {
    
    
    @IBOutlet weak var mainView: UIView!
    
    @IBOutlet weak var cancelLabel: UILabel!
    @IBOutlet weak var reviewButton: UIButton!
    
    
    @IBOutlet weak var bottomConstrain: NSLayoutConstraint!
    @IBOutlet weak var topConstrain: NSLayoutConstraint!
    
    override func viewDidLoad() {
        super.viewDidLoad()

//        
//        titleLabel.text = "THANK YOU FOR USING \nSKETCHBOOK!"
        cancelLabel.isUserInteractionEnabled = true
        cancelLabel.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(cancel)))
        cancelLabel.text = ""
        reviewButton.setTitle("", for: .normal)
        cancelLabel.backgroundColor = .clear
        reviewButton.setTitleColor(.clear, for: .normal)
        reviewButton.tintColor = .clear
//
//        
//        
//        let attributedString = NSMutableAttributedString()
//        let a1 = "The support from all your ⭐️s helps to"
//        let a2 = "keep our small team motivated"
//        let a3 = "to make SketchBook even better! Please take a moment to support us with"
//        let a4 = "an awesome review!"
//        
//        let boldFont = [NSAttributedString.Key.font: UIFont.boldSystemFont(ofSize: 12)]
//        
//        attributedString.append(NSMutableAttributedString(string: a1))
//        attributedString.append(NSMutableAttributedString(string: " "))
//        attributedString.append(NSMutableAttributedString(string:  a2, attributes: boldFont))
//        attributedString.append(NSMutableAttributedString(string: " "))
//        attributedString.append(NSMutableAttributedString(string: a3))
//        attributedString.append(NSMutableAttributedString(string: " "))
//        attributedString.append(NSMutableAttributedString(string:  a4, attributes: boldFont))
//        descriptionLabel.attributedText = attributedString
       
        if Devices.isPad{
            let space =   (self.view.frame.height - 400)/2
            bottomConstrain.constant = space
            topConstrain.constant = space
        }
        
       
       
    }
    
    @objc func cancel(){
        dismiss(animated: true)
    }
    

   
    @IBAction func reviewAction(_ sender: UIButton) {
        UserDefaults.standard.set(true, forKey: "SketchBookAlertVC")
        dismiss(animated: true) {
            SKStoreReviewController.requestReview()
        }
        
    }
    
}



extension UIViewController{
   @objc func showSketchBookAlert(){
        DispatchQueue.main.async {
//            let storyBoard = UIStoryboard(name: "Main", bundle: nil)
//            let alert = storyBoard.instantiateViewController(withIdentifier: "SketchBookAlertVC")
//            self.present(alert, animated: true)
            SKStoreReviewController.requestReview()
        }
    }
    
    func setSketchBookAlert(){
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(showSketchBookAlert),
            name: Notification.Name("SketchBookAlert"),
            object: nil)
    }
}
