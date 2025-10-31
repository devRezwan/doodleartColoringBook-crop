
import UIKit

//  private var totalDuration:Double = 60*60*24 // s*m*h
   var maxTimeInSecand:Double =  60*60*24 // s*m*h

class ProAlertViewController: UIViewController {
    
    var proActionCall:(()->(Void))?
    var unlockActionCall:(()->(Void))?
    var lodeImage:(()->(Void))?
    
  

    override func viewDidLoad() {
        super.viewDidLoad()
        self.view.backgroundColor = .clear
        let dismissView = UIView(frame: self.view.bounds)
        dismissView.backgroundColor = UIColor.black.withAlphaComponent(0.1)
        
//        dismissView.isUserInteractionEnabled = true
//        dismissView.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(dismissAction)))
//        view.addSubview(dismissView)
        
        setAlertView()
        
        DispatchQueue.main.asyncAfter(deadline: .now()+1) {
            self.lodeImage!()
        }
        
    }
    
    
    func setAlertView(){
        var alertWidth = self.view.frame.width - 20
        
        if isPad(){
            alertWidth =  373
        }
        
        let alertView = UIView(frame: CGRect(origin: .zero, size: CGSize(width: alertWidth, height: alertWidth)))
        
        
        
        
        alertView.backgroundColor = .black
        alertView.clipsToBounds = true
        alertView.layer.cornerRadius = 5
        alertView.center = self.view.center
        self.view.addSubview(alertView)
        
        
        let backImage =  UIButton(frame: CGRect(origin: CGPoint(x: 10, y: 10), size: CGSize(width: 20, height: 20)))
        backImage.setImage(UIImage(named: "lock-pop-up-cross"), for: .normal)
        alertView.addSubview(backImage)
        backImage.addTarget(self, action: #selector(dismissAction), for: .touchUpInside)
        
       
        let titleY:CGFloat = alertWidth/5.85
        let titleH:CGFloat = alertWidth/11
        
       let title =  UILabel(frame: CGRect(x: 0, y: titleY, width: alertWidth, height: titleH))
        title.text = "Unlock this Image".localize()
        title.textColor = .white
        title.textAlignment = .center
        title.minimumScaleFactor = 0.5
        title.font = .systemFont(ofSize: 23, weight: .medium)
        alertView.addSubview(title)
        
        
        let w:CGFloat = alertWidth / 1.67
        let h:CGFloat = alertWidth / 6.33
        let x:CGFloat = (alertWidth-w)/2
        let y:CGFloat = alertWidth/2.6
        
        
        let buttonSize = CGSize(width: w, height: h)
        
        let proImageSize:CGFloat = 30
        let proImagew = x+w - (proImageSize/2)
        let proImageY:CGFloat = y - (proImageSize/2)
        let proImageView =  UIImageView(frame: CGRect(origin: CGPoint(x: proImagew, y: proImageY), size:CGSize(width: proImageSize, height: proImageSize)))
        proImageView.image = UIImage(named: "lock-crown-pro")
        proImageView.transform = CGAffineTransform(rotationAngle: CGFloat(Double.pi/4))
      
        
        
        let proButton = UIButton(frame: CGRect(origin: CGPoint(x: x, y: y), size:buttonSize))
        proButton.setTitleColor(.white, for: .normal)
        proButton.setTitle("Coloring Book Pro".localize(), for: .normal)
        proButton.titleLabel?.font = .systemFont(ofSize: 17, weight: .medium)
        proButton.layer.cornerRadius = 10
        alertView.addSubview(proButton)
        proButton.addTarget(self, action: #selector(proAction), for: .touchUpInside)
        proButton.setBackgroundImage(UIImage(named: "pro-background"), for: .normal)
        alertView.addSubview(proImageView)
        
        
        
        let unLockY:CGFloat = alertWidth/1.54
        let unLockButton = UIButton(frame: CGRect(origin: CGPoint(x: x, y: unLockY), size:buttonSize))
        unLockButton.setTitleColor(.black, for: .normal)
        unLockButton.setTitle("Watch a Video".localize(), for: .normal)
        unLockButton.titleLabel?.font = .systemFont(ofSize: 17, weight: .medium)
        unLockButton.backgroundColor = .white
        unLockButton.layer.cornerRadius = 10
        alertView.addSubview(unLockButton)
        unLockButton.addTarget(self, action: #selector(unlockAction), for: .touchUpInside)
        unLockButton.isUserInteractionEnabled = true
        
        let orLabelY:CGFloat = y + h + ((unLockY - (y + h))/2) - titleH/4
        
        let orLabel =  UILabel(frame: CGRect(x: 0, y: orLabelY, width: alertWidth, height: titleH/2))
        orLabel.text = "Or".localize()
        orLabel.textColor = .white
        orLabel.textAlignment = .center
        orLabel.minimumScaleFactor = 0.5
        orLabel.font = .systemFont(ofSize: 15, weight: .regular)
        alertView.addSubview(orLabel)
       
        
    }
    
    
    @objc func proAction(){
        proActionCall!()
       
        
    }
    @objc func unlockAction(){
        unlockActionCall!()
       
    }
    
    
    
    @objc func dismissAction(){
        dismiss(animated: false)
    }
    

   

}

extension ProAlertViewController{
    
    
   
    func startTimmer(totalCount:(Int)->()){
        let DATE_KEY = "PROKEY"
        let ProCount = "PROKEYCount"
        
       let count =  UserDefaults.standard.integer(forKey: ProCount)
        
        if UserDefaults.standard.date(forKey: DATE_KEY) == nil{
            UserDefaults.standard.set(date: Date(), forKey: DATE_KEY)
        }
        
        let fromDate = UserDefaults.standard.date(forKey: DATE_KEY) ?? Date()
        let timeInte:Double =  Date().timeIntervalSince(fromDate)
        if  timeInte > maxTimeInSecand{
            UserDefaults.standard.set(date: Date(), forKey: DATE_KEY)
            UserDefaults.standard.set(1, forKey: ProCount)
            totalCount(1)
            UserDefaults.standard.set("", forKey: "Reward1")
            UserDefaults.standard.set("", forKey: "Reward2")
            UserDefaults.standard.set("", forKey: "Reward3")
            print("-----1")
        }else{
            print("-----2")
            let i = count + 1
            UserDefaults.standard.set(i, forKey: ProCount)
           totalCount(i)
        }
        
        
    }
    
    
    
    
    
}



extension UserDefaults {
    func set(date: Date?, forKey key: String){
        self.set(date, forKey: key)
    }
    
    func date(forKey key: String) -> Date? {
        return self.value(forKey: key) as? Date
    }
}


extension UIViewController{
    func removeAllRewardImage(){
        let DATE_KEY = "PROKEY"
        let fromDate = UserDefaults.standard.date(forKey: DATE_KEY) ?? Date()
        let timeInte:Double =  Date().timeIntervalSince(fromDate)
        if  timeInte > maxTimeInSecand{
            DispatchQueue.main.async {
                UserDefaults.standard.set(date: Date(), forKey: DATE_KEY)
                print("------KKKKKKKKKKKKK \(timeInte)")
                UserDefaults.standard.set("", forKey: "Reward1")
                UserDefaults.standard.set("", forKey: "Reward2")
                UserDefaults.standard.set("", forKey: "Reward3")
            }
           

           
           
           
        }
         
    }
    
    func saveRewardImage(name:String, index:Int){
        
        print("--------👎")
        DispatchQueue.main.async {
            if index == 1{
                UserDefaults.standard.set(name, forKey: "Reward1")
            }
            
            if index == 2{
                UserDefaults.standard.set(name, forKey: "Reward2")
            }
            
            if index == 3{
                UserDefaults.standard.set(name, forKey: "Reward3")
            }
        }
        
     
    }
    
    
    func isOpenRewardImage(name:String)->Bool{
        var cash = [String]()
        
        let r1 = UserDefaults.standard.string(forKey: "Reward1") ?? ""
        let r2 = UserDefaults.standard.string(forKey: "Reward2") ?? ""
        let r3 = UserDefaults.standard.string(forKey: "Reward3") ?? ""
        
        cash.append(r1)
        cash.append(r2)
        cash.append(r3)
       // print("-------> name \(name)")
//        print("-------:: \(r1)")
//        print("-------:: \(r2)")
//        print("-------:: \(r3)")
        
        let c = cash.contains(name)
        

        
        return c
    }
    
    
}
