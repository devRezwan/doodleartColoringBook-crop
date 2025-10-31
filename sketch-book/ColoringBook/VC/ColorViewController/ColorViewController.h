//
//  ColorViewController.h
//  ColoringBook
//
//  Created by MacBook Pro on 1/2/17.
//  Copyright © 2017 Odyssey. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "FloodFillImageView.h"
@import IronSource;
@import CoreData;

@interface ColorViewController : UIViewController
-(UIColor *) getCurrentWheelColor ;
-(void) showBannerAdOn;
-(void) vDidApp ;

@property(nonatomic, strong) LPMInterstitialAd *interstitialAd;
//@property(nonatomic, strong) GADAdLoader *adLoader;
//@property(nonatomic, strong)GADNativeAdView *banner;

@property (strong, nonatomic) IBOutlet UIView *toolBar;
@property (nonatomic, retain) UIImage *dataImage;
@property (nonatomic, retain) UIImage *transparentImage;
@property (nonatomic, retain) NSString *indicator;
@property (nonatomic, retain) NSString *imageName;
@property (nonatomic, retain) NSManagedObject *database ;
@property (nonatomic, retain) NSMutableArray *colors;
@property (nonatomic, retain) NSMutableArray *locations;
@property (nonatomic, retain) NSMutableArray *colorsPre;
@property (strong, nonatomic) IBOutlet FloodFillImageView *editImageView;
@property (strong, nonatomic) IBOutlet UIScrollView *scrollView;
@property NSObject * vc ;
@property (weak, nonatomic) IBOutlet UIButton *undoButton;
@property (weak, nonatomic) IBOutlet UIButton *redoButton;

@property NSMutableArray* tuColor ;
@property NSMutableArray* tuColorPre ;
@property NSMutableArray* tuTouchLocation ;
@property NSMutableArray* trColorPre ;
@property NSMutableArray* trColor ;
@property NSMutableArray* trTouchLocation ;
@property UIImage*        tImage ;
@property NSMutableArray* tDate ;
@property int t ;



 //= [[NewViewController alloc]] init ;
@end
