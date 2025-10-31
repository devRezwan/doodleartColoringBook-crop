//
//  FloodFillImageView.m
//  ImageFloodFilleDemo
//
//  Created by chintan on 11/07/13.
//  Copyright (c) 2013 ZWT. All rights reserved.
//
//
#import "FloodFillImageView.h"
#import "ColorViewController.h"
#import "doodleart-Swift.h"
#import "NSObject+InternetX.h"


@implementation FloodFillImageView

@synthesize tolorance,newcolor,scrollView,stackColorUR,stackColorURPre,stackTouchLocationUR,redoColorStack,redoColorStackPre,redoTouchLocation,times,vc;


- (void) touchesBegan:(NSSet *)touches withEvent:(UIEvent *)event
{
    
    _isActive = true ;
   
    double delayInSeconds = 0.5;
    dispatch_time_t popTime = dispatch_time(DISPATCH_TIME_NOW, (int64_t)(delayInSeconds * NSEC_PER_SEC));
    dispatch_after(popTime, dispatch_get_main_queue(), ^(void){
        if (_isActive) {
            [_indicator startAnimating];
             NSLog(@"executionTime------> Start");
        }
      
    });
    
    
    

    
    
    NSDate *methodStart = [NSDate date];
    InternetX *reach = [InternetX reachabilityForInternetConnection];
    
    //Get touch Point
    //NSLog(@"I am here ");
    CGPoint tpoint = [[[event allTouches] anyObject] locationInView:self];
    CGFloat factor = (self.image.size.height / self.frame.size.height) * scrollView.zoomScale ;
    tpoint.x = roundf( tpoint.x * factor ) ;
    tpoint.y = roundf( tpoint.y * factor ) ;
    
   
    
    
    UIImage *image = self.image;
    
    dispatch_async(dispatch_get_global_queue(DISPATCH_QUEUE_PRIORITY_DEFAULT,0), ^(void) {
        
        
        NSMutableArray *receive = [[NSMutableArray alloc]init];
        receive =[image floodFillFromPoint:tpoint withColor  :newcolor andTolerance:tolorance  useAntiAlias:FALSE ];
       
        __block UIImage *image1 = receive.lastObject;
        __block UIColor *preColor = receive.firstObject ;
        
        dispatch_async(dispatch_get_main_queue(),^ {
            
            self.image = image1 ;
         
            
            [stackColorUR addObject:newcolor];
            [stackColorURPre addObject:preColor];
            [stackTouchLocationUR addObject:[NSValue valueWithCGPoint:tpoint]];
            [times addObject:[NSDate date]];
            [redoColorStack removeAllObjects];
            [redoColorStackPre removeAllObjects];
            [redoTouchLocation removeAllObjects];
            
            
            
            ColorViewController *colorVC = (ColorViewController *) self.vc ;
//            [colorVC.undoButton setEnabled: TRUE];
//            [colorVC.redoButton setEnabled: FALSE];
            
            colorVC.tuColor = stackColorUR;
            colorVC.tuColorPre = stackColorURPre;
            colorVC.tuTouchLocation = stackTouchLocationUR ;
            colorVC.trColor = redoColorStack ;
            colorVC.trColorPre = redoColorStackPre ;
            colorVC.trTouchLocation = redoTouchLocation ;
            colorVC.tImage = self.image ;
            colorVC.tDate  = times;
            colorVC.t = 1 ;
            [_indicator stopAnimating];
            _isActive = false;
           
        } );
        
    });
    
    
    NSDate *methodFinish = [NSDate date];
    NSTimeInterval executionTime = [methodFinish timeIntervalSinceDate:methodStart];
    NSLog(@"executionTime------> = %f", executionTime);
    
     //[_indicator stopAnimating];
    
}
@end


