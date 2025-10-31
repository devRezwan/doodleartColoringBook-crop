import Foundation
import UIKit
//import AppLovinSDK
import IronSource

@objc  class Settings: NSObject{
   
    
     // taping op coloring image
//     @objc static let ImageSelection = "59750b5824c08bc4"
     
     
     // before save & share
//     @objc static let ColoringDone = "f4c43fb55b1e9523"

     
     
    
}

enum AdDestination : String {
    case NewViewController_AfterSelectingArtWork
}

class InterstitialAds {
    class func getAdId(for adDestination : AdDestination) -> String{
        switch adDestination {
        case .NewViewController_AfterSelectingArtWork:

            let artworkSelectionAdID = Unity.ImageSelection

       
            return artworkSelectionAdID
        default:
            print("""
            Incorrect adDestination was found
            -->> ✕ \(adDestination)
            """)
        }
    }
    
    class func createAndLoadInterstital(viewController : UIViewController, adDestination : AdDestination) -> LPMInterstitialAd{
        
       
        var interstitialAd: LPMInterstitialAd! = nil
//        let request = GADRequest()
//        GADInterstitialAd.load(withAdUnitID:InterstitialAds.getAdId(for: adDestination),
//                                    request: request,
//                          completionHandler: { [self] ad, error in
//                            if let error = error {
//                              print("Failed to load interstitial ad with error: \(error.localizedDescription)")
//                              return
//                            }
//                            interstitial = ad
//                            interstitial?.fullScreenContentDelegate = viewController as! GADFullScreenContentDelegate
//                          })
//        return interstitial!
        
        
//        interstitialAd = MAInterstitialAd(adUnitIdentifier: InterstitialAds.getAdId(for: adDestination))
//        // interstitialAd?.delegate = self
//         interstitialAd?.load()
        
        interstitialAd = LPMInterstitialAd(adUnitId: InterstitialAds.getAdId(for: adDestination))
             
        
        print("-------------------lod 111")
        
        return interstitialAd!
        
    }
}

