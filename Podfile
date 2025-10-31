# Uncomment the next line to define a global platform for your project
 platform :ios, '16.0'

target 'doodleart' do
  # Comment the next line if you don't want to use dynamic frameworks
  use_frameworks!

  # Pods for sketch-book


  
  
  pod "SwiftyStoreKit"
#  pod 'Google-Mobile-Ads-SDK'
  pod 'NVActivityIndicatorView'
  
  
  pod 'ReachabilitySwift'
  pod 'AKImageCropperView'
  pod 'FSPagerView'
  pod 'FacebookShare', :git => 'https://github.com/facebook/facebook-sdk-swift', :branch => 'master'
  pod 'SwiftyStoreKit'
  pod 'SVProgressHUD'
  pod 'lottie-ios'
  pod 'FBSDKCoreKit'
  
  
  pod 'FirebaseAnalytics'
  pod 'Firebase/Crashlytics'
  
  pod 'AppLovinSDK'

  # AdMob (Google) Adapter
#  pod 'AppLovinMediationGoogleAdapter'
  
  # Meta Audience Network
#  pod 'AppLovinMediationFacebookAdapter'

  #  Unity Ads Adapter
#  pod 'AppLovinMediationUnityAdsAdapter'
  
  # InMobi Adapter
#  pod 'AppLovinMediationInMobiAdapter'
  
  # Smaato Adapter
#  pod 'AppLovinMediationSmaatoAdapter'
  
  pod 'IronSourceSDK'
  
  
  # # Adapters
  pod 'IronSourceSmaatoAdapter'  # Smaato
  pod 'IronSourceInMobiAdapter'  # InMobi (latest ~4.3.x)
  pod 'IronSourceChartboostAdapter' # Chartboost
  #  pod 'IronSourceAppLovinAdapter' # AppLovin
  pod 'IronSourceAdMobAdapter'

end

post_install do |installer|
    installer.generated_projects.each do |project|
          project.targets.each do |target|
              target.build_configurations.each do |config|
                  config.build_settings['IPHONEOS_DEPLOYMENT_TARGET'] = '16.0'
               end
          end
   end
end
