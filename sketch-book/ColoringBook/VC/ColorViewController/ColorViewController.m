//
//  ColorViewController.m
//  ColoringBook
//
//  Created by MacBook Pro on 1/2/17.
//  Copyright © 2017 Odyssey. All rights reserved.
//

#import "ColorViewController.h"
#import "FloodFill.h"
#import <CoreGraphics/CoreGraphics.h>
#import "UIImage+FloodFill.h"
#import "doodleart-Swift.h"
//#import "AppDelegate.h"




@import CoreData ;
@interface ColorViewController () < UIScrollViewDelegate,LPMInterstitialAdDelegate >
{
    
    SharingViewController *sharingView;
    WhellController *wheelController;
    UIColor *currentColor;
    BOOL firstTimeUndo ;
    
    BOOL  showHelp;
    
    
    
    
    __weak IBOutlet UIButton *restartButton;
    
    __weak IBOutlet UIButton *back;
    __weak IBOutlet UIButton *save;
    
    __weak IBOutlet UIButton *undoBtn;
    __weak IBOutlet UIButton *redoBtn;
    
    __weak IBOutlet NSLayoutConstraint *constraintOfToolbar;
    
}
//native advanced


@end



@implementation ColorViewController

@synthesize editImageView;
@synthesize scrollView;
//@synthesize nativeExpressAdView;
@synthesize toolBar;
@synthesize interstitialAd;
@synthesize vc;
@synthesize undoButton;
@synthesize redoButton;
@synthesize tuColorPre ;
@synthesize tuColor ;
@synthesize tuTouchLocation ;
@synthesize trColorPre ;
@synthesize trColor ;
@synthesize trTouchLocation ;
@synthesize tImage ;
@synthesize tDate ;
@synthesize t ;




- (nullable UIView *)viewForZoomingInScrollView:(UIScrollView *)scrollView
{
    
    return editImageView;
}








- (void)createAndLoadInterstitial {
  
    
    // MARK: TEST ID
    
    //  Before going to save and share view controller
    NSString *saveAndShareAdID = Unity.ColoringDone;
    
    
    
    //===========================================================================================
    // MARK: ORIGINAL ID
    
    
    
    
    
//    [GADInterstitialAd loadWithAdUnitID:saveAndShareAdID
//                                request:request
//                      completionHandler:^(GADInterstitialAd *ad, NSError *error) {
//        if (error) {
//            NSLog(@"Failed to load interstitial ad with error: %@", [error localizedDescription]);
//            return;
//        }
//        self.interstitial = ad;
//        self.interstitial.fullScreenContentDelegate = self;
//    }];
    
    
   // MAInterstitialAd *interstitialAd = [[MAInterstitialAd alloc] initWithAdUnitIdentifier:saveAndShareAdID];
   // interstitialAd.delegate = self;
  //  [self.interstitialAd loadAd];
    
    self.interstitialAd = [[LPMInterstitialAd alloc] initWithAdUnitId:saveAndShareAdID];
    self.interstitialAd.delegate = self;
    
    
   
    
    NSLog(@"------ interstitialAd load 1");
    
    
}



#pragma mark - LPMInterstitialAdDelegate Methods
- (void)didLoadAdWithAdInfo:(LPMAdInfo *)adInfo {}
- (void)didFailToLoadAdWithAdUnitId:(NSString *)adUnitId error:(NSError *)error {
    [self.interstitialAd loadAd];
}
- (void)didChangeAdInfo:(LPMAdInfo *)adInfo {}
- (void)didDisplayAdWithAdInfo:(LPMAdInfo *)adInfo {}
- (void)didFailToDisplayAdWithAdInfo:(LPMAdInfo *)adInfo error:(NSError *)error {}
- (void)didClickAdWithAdInfo:(LPMAdInfo *)adInfo {}
- (void)didCloseAdWithAdInfo:(LPMAdInfo *)adInfo {
    [self.interstitialAd loadAd];
    [self saveImageAction];
    [self createAndLoadInterstitial];
    NSLog(@"------ interstitialAd load 2");
}








- (void)prepareForSegue:(UIStoryboardSegue *)segue sender:(id)sender
{
    if ([[segue identifier] isEqualToString:@"toIAP"]) {
        
       // InAppPurchaseController *iapVC = [segue destinationViewController];
        
    }}


// MARK: - View Controllers






-(void) setHelp
{
    showHelp = NO;
    UIImage *btnImage = [UIImage imageNamed:@"restart"];
    [restartButton setImage:btnImage forState:UIControlStateNormal];
}




- (void)viewDidLoad {
    [super viewDidLoad];
    
    
    
    showHelp = YES;
    
    [NSTimer scheduledTimerWithTimeInterval:0.0
                                     target:self
                                   selector:@selector(setHelp)
                                   userInfo:nil
                                    repeats:NO];
    
    
    
    [back setTitle: NSLocalizedString(@"Back", @"title") forState: UIControlStateNormal];
    [save setTitle: NSLocalizedString(@"Next", @"title") forState: UIControlStateNormal];
    
    firstTimeUndo = TRUE ;
    t = 1 ;
    tuColor = [[NSMutableArray alloc]init];
    tuColorPre = [[NSMutableArray alloc]init];
    tuTouchLocation = [[NSMutableArray alloc]init];
    trColor = [[NSMutableArray alloc]init];
    trColorPre = [[NSMutableArray alloc]init];
    trTouchLocation = [[NSMutableArray alloc]init];
    
    UIImage *img = _dataImage ;
    //UIImage *imgNew = _dataImage ;
    
    
    CGRectMake( 0.0f, 0.0f, [[UIScreen mainScreen]bounds].size.height, (([UIScreen mainScreen].bounds.size.width )));
    
    UIImageView *overlay = [[UIImageView alloc] initWithFrame: CGRectMake(0, 0, [UIScreen mainScreen].bounds.size.width, [UIScreen mainScreen].bounds.size.width)];
    
    
    
    overlay.image = _transparentImage;
    [editImageView addSubview:overlay];
    
    
    
    editImageView.tolorance = 0 ;
    
    editImageView.stackColorUR = [[NSMutableArray alloc]init];
    editImageView.stackColorURPre = [[NSMutableArray alloc]init];
    editImageView.stackTouchLocationUR = [[NSMutableArray alloc]init];
    editImageView.redoColorStack = [[NSMutableArray alloc]init];
    editImageView.redoColorStackPre = [[NSMutableArray alloc]init];
    editImageView.redoTouchLocation = [[NSMutableArray alloc]init];
    editImageView.times = [[NSMutableArray alloc]init];
    
    [editImageView.stackColorUR addObjectsFromArray:_colors];
    [editImageView.stackColorURPre addObjectsFromArray:_colorsPre];
    [editImageView.stackTouchLocationUR addObjectsFromArray:_locations] ;
    
    editImageView.vc = [[NSObject alloc] init] ;
    editImageView.vc = self ;
    
    [editImageView setImage:img];
    //[editImageView setImage:[editImageView.image biFillFromPoint:CGPointMake(0, 0) withColor:[UIColor blueColor] andTolerance:0 useAntiAlias:FALSE]];
    
    editImageView.scrollView = scrollView ;
    scrollView.minimumZoomScale = 1.0 ;
    scrollView.maximumZoomScale = 40.0 ;
    /*scrollView.frame = CGRectMake(0, 0, self.view.frame.size.width - 20, self.view.frame.size.width - 20);
     editImageView.frame = scrollView.frame;
     scrollView.center = self.view.center ;*/
    
    wheelController = ((WhellController *) [self.storyboard instantiateViewControllerWithIdentifier: @"whellVC"]);
    wheelController.imageView = editImageView ;
    wheelController.newVC = (NewViewController*) vc;
    if([UIDevice currentDevice].userInterfaceIdiom == UIUserInterfaceIdiomPad){
        wheelController.view.frame = CGRectMake(self.view.center.x-150, self.view.frame.size.height - 230, 300, self.view.frame.size.height);//self.view.frame;
        
    }
    else{
        wheelController.view.frame = CGRectMake(self.view.center.x-112.5, self.view.frame.size.height - 170, 225, self.view.frame.size.height);//self.view.frame;
        
        
    }
    
    
    [self.view addSubview:wheelController.view];
    
    [[UIApplication sharedApplication].keyWindow bringSubviewToFront:wheelController.view];
    
    if( ![ReceiptManager isSubscribed]  )
    {
        
        if([AppTracking isCalled])
        {
            [self createAndLoadInterstitial];
           
        }
        
        
        
    }
    else
    {
        
        self->constraintOfToolbar.constant = 0 ;
        
        
    }
    
    
    //
    if (editImageView.stackColorUR.count < 1 )
    {
        
        [undoButton setEnabled:FALSE];
        [redoButton setEnabled:FALSE];
        
    }
    else
    {
        [undoButton setEnabled:TRUE];
        [redoButton setEnabled:FALSE];
    }
    
    
    
    
    
    [[NSNotificationCenter defaultCenter] addObserver:self
                                             selector:@selector(changeColorSet:)
                                                 name:@"changeColorSet"
                                               object:nil];
    
    [[NSNotificationCenter defaultCenter] addObserver:self
                                             selector:@selector(reloadFSPagerView:)
                                                 name:@"reloadFSPagerView"
                                               object:nil];
    
  
    
    
    
    
}

- (void) reloadFSPagerView:(NSNotification *) notification{
    for (UIView *view in [self.view subviews])
    {
        if (view.tag == 111){
            [view removeFromSuperview];
        }
    }
}

- (void) changeColorSet:(NSNotification *) notification{
    
    
    ColorListViewController *vc = ((ColorListViewController *) [self.storyboard instantiateViewControllerWithIdentifier: @"ColorListViewController"]);
    vc.modalPresentationStyle = UIModalPresentationFullScreen;
    
    [self presentViewController:vc animated:YES completion:nil];
    
}



- (void)viewWillAppear:(BOOL)animated
{
    [super viewWillAppear:animated];
    [wheelController removeFromParentViewController];
    [wheelController.view removeFromSuperview];
    
    wheelController = ((WhellController *) [self.storyboard instantiateViewControllerWithIdentifier: @"whellVC"]);
    
    wheelController.imageView = editImageView ;
    wheelController.newVC = (NewViewController*) vc;
    if([UIDevice currentDevice].userInterfaceIdiom == UIUserInterfaceIdiomPad){
        wheelController.view.frame = CGRectMake(self.view.center.x-150, self.view.frame.size.height - 230, 300, self.view.frame.size.height);//self.view.frame;
        //wheelController.view.center = CGPointMake(self.view.center.x, wheelController.view.frame.size.height+250);//2 * self.view.center.y + wheelController.view.frame.size.height/2 - 175);//200
    }
    else{
        if (@available(iOS 11.0, *)) {
            //nativeAdPlaceholder = [[UIView alloc]initWithFrame:CGRectMake(0,UIApplication.sharedApplication.keyWindow.safeAreaInsets.top, self.view.frame.size.width, 80)];
            wheelController.view.frame = CGRectMake(self.view.center.x-112.5, self.view.frame.size.height - 200- UIApplication.sharedApplication.keyWindow.safeAreaInsets.bottom, 225, self.view.frame.size.height);//self.view.frame;
        } else {
            wheelController.view.frame = CGRectMake(self.view.center.x-112.5, self.view.frame.size.height - 180 , 225, self.view.frame.size.height);//self.view.frame;
        }
        
        
        
        //wheelController.view.center = CGPointMake(self.view.center.x, wheelController.view.frame.size.height+112.5);//200
    }
    
    
    
    [self.view addSubview:wheelController.view];
    
    [[UIApplication sharedApplication].keyWindow bringSubviewToFront:wheelController.view];
    
    
    
    if( ![ReceiptManager isSubscribed]  )
    {
        //        [self.nativeExpressAdView setHidden:NO];
        
        
        self->constraintOfToolbar.constant = 0 ;
    }
    else
    {
        //self.toolBar.frame = CGRectMake(0, self.nativeExpressAdView.frame.origin.y, self.view.frame.size.width , 44);
        self->constraintOfToolbar.constant = 0 ;
        //        [self.nativeExpressAdView setHidden:YES];
    }
    
    
    
    
    
    
}



-(void) vDidApp {
    
    
    dispatch_async(dispatch_get_main_queue(),^ {
        [self->editImageView.indicator stopAnimating];
        self->editImageView.isActive = false ;
        
    });
    
    
    
    
    
    
}

-(void) showHelpViewController
{
    HelpScreenViewController  *helpVc = ((HelpScreenViewController *)[self.storyboard  instantiateViewControllerWithIdentifier:@"HelpScreenViewController"]);
    helpVc.modalPresentationStyle = UIModalPresentationFullScreen;
    [self presentViewController:helpVc animated:YES completion:nil];
}



-(void) viewDidAppear:(BOOL)animated
{
    
    if (![[NSUserDefaults standardUserDefaults] boolForKey:@"helpScreenShow"]) {
        [self showHelpViewController];
        
    }
    [[NSUserDefaults standardUserDefaults] setBool:YES forKey:@"helpScreenShow"];
    
    
    
    
}

- (IBAction)cancelButton:(UIButton *)sender
{
    [[NSNotificationCenter defaultCenter] postNotificationName:@"colorSetNumber" object:self];
    [self dismissViewControllerAnimated:true completion:^{
        if (![[NSUserDefaults standardUserDefaults] boolForKey:@"SHOWUPDATE"]) {
            
            [[NSNotificationCenter defaultCenter]
             postNotificationName:@"isupdateBackground"
             object:self];
        }
    }];
    
}


- (IBAction)restartButton:(UIButton *)sender
{
    
    if(showHelp){
        [self showHelpViewController];
        
    }else{
        
        
        if( (t % 2) != 0 )
        {
            //printf("Up\n");
            tuColor = [[NSMutableArray alloc]init];
            tuColorPre = [[NSMutableArray alloc]init];
            tuTouchLocation = [[NSMutableArray alloc]init];
            trColor = [[NSMutableArray alloc]init];
            trColorPre = [[NSMutableArray alloc]init];
            trTouchLocation = [[NSMutableArray alloc]init];
            tDate = [[NSMutableArray alloc]init];
            
            tuColor = editImageView.stackColorUR ;
            tuColorPre = editImageView.stackColorURPre ;
            tuTouchLocation = editImageView.stackTouchLocationUR ;
            trColor = editImageView.redoColorStack ;
            trColorPre = editImageView.redoColorStackPre ;
            trTouchLocation = editImageView.redoTouchLocation ;
            tDate = editImageView.times ;
            tImage = editImageView.image ;
            
            editImageView.stackColorUR = [[NSMutableArray alloc]init];
            editImageView.stackColorURPre = [[NSMutableArray alloc]init];
            editImageView.stackTouchLocationUR = [[NSMutableArray alloc]init];
            editImageView.redoColorStack = [[NSMutableArray alloc]init];
            editImageView.redoColorStackPre = [[NSMutableArray alloc]init];
            editImageView.redoTouchLocation = [[NSMutableArray alloc]init];
            editImageView.times = [[NSMutableArray alloc]init];
            
            
            [editImageView.stackColorUR addObjectsFromArray:_colors];
            [editImageView.stackColorURPre addObjectsFromArray:_colorsPre];
            [editImageView.stackTouchLocationUR addObjectsFromArray:_locations] ;
            [editImageView setImage:_dataImage];
            
            if (editImageView.stackColorUR.count < 1 )
            {
                [undoButton setEnabled:FALSE];
                
            }
            else
            {
                [undoButton setEnabled:TRUE];
            }
            
            if (editImageView.redoColorStack.count < 1 )
            {
                [redoButton setEnabled:FALSE];
            }
            else
            {
                [redoButton setEnabled:TRUE];
            }
            
        }
        else
        {
            //printf("Down\n");
            
            editImageView.stackColorUR = [[NSMutableArray alloc]init];
            editImageView.stackColorURPre = [[NSMutableArray alloc]init];
            editImageView.stackTouchLocationUR = [[NSMutableArray alloc]init];
            editImageView.redoColorStack = [[NSMutableArray alloc]init];
            editImageView.redoColorStackPre = [[NSMutableArray alloc]init];
            editImageView.redoTouchLocation = [[NSMutableArray alloc]init];
            editImageView.times = [[NSMutableArray alloc]init];
            
            editImageView.stackColorUR = tuColor ;
            editImageView.stackColorURPre = tuColorPre ;
            editImageView.stackTouchLocationUR = tuTouchLocation ;
            editImageView.redoColorStack = trColor  ;
            editImageView.redoColorStackPre = trColorPre  ;
            editImageView.redoTouchLocation = trTouchLocation ;
            editImageView.image = tImage  ;
            editImageView.times = tDate ;
            
            
            
            if (editImageView.stackColorUR.count < 1 )
            {
                [undoButton setEnabled:FALSE];
                
            }
            else
            {
                [undoButton setEnabled:TRUE];
            }
            
            if (editImageView.redoColorStack.count < 1 )
            {
                [redoButton setEnabled:FALSE];
            }
            else
            {
                [redoButton setEnabled:TRUE];
            }
            
        }
        t += 1 ;
    }
}




// MARK: - Undo Redo Buttons

- (IBAction)undoButton:(UIButton *)sender
{
    //sender.isEnabled = false
    //printf("Undo\n");
    
    editImageView.isActive = true ;
    
    double delayInSeconds = 0.5;
    dispatch_time_t popTime = dispatch_time(DISPATCH_TIME_NOW, (int64_t)(delayInSeconds * NSEC_PER_SEC));
    dispatch_after(popTime, dispatch_get_main_queue(), ^(void){
        if (self->editImageView.isActive) {
            [self->editImageView.indicator startAnimating];
            NSLog(@"undoButton------> Start");
        }
        
    });
    
    
    int stackSize = (int) editImageView.stackColorUR.count ;
    //printf("Stack Size %d\n",stackSize);
    //printf("Pre Stack Size %d\n",(int) editImageView.stackColorURPre.count);
    
    if ( stackSize > 0 )
    {
        
        if (stackSize == 1)
        {
            [undoButton setEnabled:FALSE];
        }
        
        
        [redoButton setEnabled:TRUE];
        dispatch_async(dispatch_get_global_queue(DISPATCH_QUEUE_PRIORITY_DEFAULT,0), ^(void) {
            
            
            UIColor *tempColorPre = self->editImageView.stackColorURPre.lastObject;
            [self->editImageView.stackColorURPre removeLastObject];
            UIColor *tempColor = self->editImageView.stackColorUR.lastObject;
            [self->editImageView.stackColorUR removeLastObject];
            CGPoint  tempPoint = [self->editImageView.stackTouchLocationUR.lastObject CGPointValue];
            [self->editImageView.stackTouchLocationUR removeLastObject];
            //[editImageView.times removeLastObject];
            
            
            dispatch_async(dispatch_get_main_queue(),^ {
                
                NSMutableArray *receive = [[NSMutableArray alloc]init];
                receive =[self.editImageView.image floodFillFromPoint:tempPoint withColor  :tempColorPre andTolerance:0  useAntiAlias:FALSE ];
                __block UIImage *image1 = receive.lastObject;
                
                [self->editImageView setImage:image1];
                [self->editImageView.redoColorStackPre addObject:tempColor];
                [self->editImageView.redoColorStack addObject:tempColorPre];
                [self->editImageView.redoTouchLocation addObject:[NSValue valueWithCGPoint:tempPoint]];
                NSLog(@"undoButton------> Stop");
                [self->editImageView.indicator stopAnimating];
                self->editImageView.isActive = false ;
                
            } );
            
        });
        
        
        
    }
    else
    {
        [undoButton setEnabled:FALSE];
    }
    
    
    
    
    
    
    
    
    
}
- (IBAction)redoButton:(UIButton *)sender
{
    
    
    editImageView.isActive = true ;
    
    double delayInSeconds = 0.5;
    dispatch_time_t popTime = dispatch_time(DISPATCH_TIME_NOW, (int64_t)(delayInSeconds * NSEC_PER_SEC));
    dispatch_after(popTime, dispatch_get_main_queue(), ^(void){
        if (self->editImageView.isActive) {
            [self->editImageView.indicator startAnimating];
            NSLog(@"redoButton------> Start");
        }
        
    });
    
    
    //printf("Redo\n");
    int stackSize = (int) editImageView.redoColorStack.count ;
    if ( stackSize > 0 )
    {
        if (stackSize == 1)
        {
            [redoButton setEnabled:FALSE];
        }
        [undoButton setEnabled:TRUE];
        
        
        
        dispatch_async(dispatch_get_global_queue(DISPATCH_QUEUE_PRIORITY_DEFAULT,0), ^(void) {
            
            UIColor *tempColor = editImageView.redoColorStack.lastObject;
            [editImageView.redoColorStack removeLastObject];
            UIColor *tempColorPre = editImageView.redoColorStackPre.lastObject;
            [editImageView.redoColorStackPre removeLastObject];
            CGPoint  tempPoint = [editImageView.redoTouchLocation.lastObject CGPointValue];
            [editImageView.redoTouchLocation removeLastObject];
            //[editImageView.times removeLastObject];
            
            NSMutableArray *receive = [[NSMutableArray alloc]init];
            receive =[self.editImageView.image floodFillFromPoint:tempPoint withColor  :tempColorPre andTolerance:0  useAntiAlias:FALSE ];
            __block UIImage *image1 = receive.lastObject;
            
            dispatch_async(dispatch_get_main_queue(),^ {
                [editImageView setImage:image1];
                [editImageView.stackColorURPre addObject:tempColor];
                [editImageView.stackColorUR addObject:tempColorPre];
                [editImageView.stackTouchLocationUR addObject:[NSValue valueWithCGPoint:tempPoint]];
                [editImageView.indicator stopAnimating];
                NSLog(@"redoButton------> Stop");
                editImageView.isActive = false ;
                
                
            } );
            
        });
        
        
        
    }
    else
    {
        [redoButton setEnabled:FALSE];
    }
    
    
    
    
}



- (IBAction)saveImage:(UIButton *)sender
{
    
    
    if( ![ReceiptManager isSubscribed]  ){
        NSLog(@"---------- iap");
        if ( [self.interstitialAd isAdReady] )
        {
            NSLog(@"---------- isrady");
            [self.interstitialAd showAdWithViewController:self placementName:NULL];
            NSLog(@"---------- faild");
            [self saveImageAction];
        }
        
        
    }else{
        [self saveImageAction];
    }
    
}



- (void)saveImageAction{
    
    UIImage * img =[editImageView makeSnapshot2WithMax:[UIImage imageNamed:_imageName].size.width];
    
    
    printf("save Button====>");
    sharingView = ((SharingViewController *) [self.storyboard instantiateViewControllerWithIdentifier: @"SharingViewController"]);
    //
    //
    //    UIGraphicsBeginImageContextWithOptions(editImageView.bounds.size, editImageView.opaque, 0.0);
    //    [editImageView.layer renderInContext:UIGraphicsGetCurrentContext()];
    //
    //    UIImage * img = UIGraphicsGetImageFromCurrentImageContext();
    //
    //    UIGraphicsEndImageContext();
    //
    
    
    NSLog(@"✯s2 = width = %f, height = %f", img.size.width, img.size.height);
    sharingView.coloredImage = img ;
    sharingView.coloredImageNew = img; //[img zeroFillFromPoint];
    sharingView.coloredImage = img; //[img clearFillFromPoint];
    sharingView.modalPresentationStyle = UIModalPresentationFullScreen;
    
    
    [NewViewController helloNewVC : editImageView.image];
    
    
    if(_dataImage == editImageView.image )
    {
        sharingView.willShowAlert = FALSE ;
    }
    else
    {
        
        
        // Save Data To Core Data
        
        NSManagedObjectContext *context = ((AppDelegate*)[[UIApplication sharedApplication] delegate]).persistentContainer.viewContext;
        
        Artwork *artWorkObject ;
        
        if ([_indicator  isEqual: @"Draft"]){
            context = _database.managedObjectContext ;
            artWorkObject =   [context objectWithID:_database.objectID];
        }else{
            artWorkObject = [NSEntityDescription insertNewObjectForEntityForName:@"Artwork" inManagedObjectContext:context];
            artWorkObject.name = _imageName;
            
        }
        
        
        
        
        
        
        artWorkObject.image = UIImagePNGRepresentation(editImageView.image);
        NSMutableArray *points = [[NSMutableArray alloc] init];
        
        for (int i = 0 ; i < editImageView.stackColorUR.count ; i++){
            
            
            UIColor *color = editImageView.stackColorUR[i];
            UIColor *colorPre = editImageView.stackColorURPre[i];
            
            const CGFloat* components = CGColorGetComponents(color.CGColor);
            const CGFloat* componentsPre = CGColorGetComponents(colorPre.CGColor);
            
            History *history =  [NSEntityDescription insertNewObjectForEntityForName:@"History" inManagedObjectContext:context];
            
            history.undoA = CGColorGetAlpha(color.CGColor);
            history.undoR = components[0];
            history.undoG = components[1];
            history.undoB = components[2];
            
            history.redoA = CGColorGetAlpha(colorPre.CGColor);
            history.redoR = componentsPre[0];
            history.redoG = componentsPre[1];
            history.redoB = componentsPre[2];
            
            history.undoX = [editImageView.stackTouchLocationUR[i] CGPointValue].x;
            history.undoY = [editImageView.stackTouchLocationUR[i] CGPointValue].y;
            history.time =  [NSDate date];
            
            [points addObject:history];
            
        }
        
        [artWorkObject addHasHistory:[NSSet setWithArray:points]];
        
        
        NSError *error = nil;
        if ([context save:&error] == NO) {
            NSAssert(NO, @"Error saving context: %@\n%@", [error localizedDescription], [error userInfo]);
        }
        
    }
    
    
    
    [self presentViewController:sharingView animated:false completion:nil];
    
    
}


- (IBAction)shareImage:(UIBarButtonItem *)sender
{
    
    
    NSArray *objectsToShare = @[[editImageView.image clearFillFromPoint]];
    UIActivityViewController *activityVC = [[UIActivityViewController alloc] initWithActivityItems:objectsToShare applicationActivities:nil];
    
    NSArray *excludeActivities = @[UIActivityTypeAirDrop,
                                   UIActivityTypePrint,
                                   UIActivityTypeAssignToContact,
                                   UIActivityTypeSaveToCameraRoll,
                                   UIActivityTypeAddToReadingList,
                                   UIActivityTypePostToFlickr,
                                   UIActivityTypePostToVimeo];
    
    activityVC.excludedActivityTypes = excludeActivities;
    
    [self presentViewController:activityVC animated:YES completion:nil];
    
}



- (UIColor*)getRandomColor
{
    
    
    currentColor = wheelController.selectedColor;
    
    CGFloat hue, saturation, brightness, alpha;
    
    [currentColor getHue:&hue saturation:&saturation brightness:&brightness alpha:&alpha];
    
    return [UIColor colorWithHue:hue saturation:saturation brightness:brightness alpha:1];
}











@end
