//
//  ZoomView.swift
//  sketch-book
//
//  Created by Odyssey Apps on 11/8/22.
//

import Foundation
import UIKit
import AVKit

class ZoomView: UIScrollView, UIScrollViewDelegate {
    
    var mainView: SketchView!
    
     convenience init(frame: CGRect, view: SketchView) {
        self.init(frame: frame)
        
        
        mainView = view
        contentSize = frame.size
        // bounces = false
        minimumZoomScale = 1
        maximumZoomScale = 5
        addSubview(mainView)
        setupScrollView()
       
        

        
    }
    
    func updateFrame(frame: CGRect){
        contentSize = frame.size
       
    }
    
    
    
    func updateZoomScale(){
        self.setZoomScale(1.0, animated: false)
    }
    
   
    
    func setupScrollView() {
        delegate = self
    }
    
    
    
    
    func viewForZooming(in scrollView: UIScrollView) -> UIView? {
        return mainView
    }
    
    
    
    func scrollViewWillBeginZooming(_ scrollView: UIScrollView, with view: UIView?) {
        //When zoom with pinch gesture started
        
        print("--> BeginZooming")
        mainView.scrollViewWillBeginZooming()
        DispatchQueue.main.asyncAfter(deadline: .now()+0.01) {
            self.mainView.refress()
           
        }
    }

        func scrollViewDidZoom(_ scrollView: UIScrollView) {
                //When zoom with pinch gesture ended
            // print("--> DidZoom")
           
        }
    
    func scrollViewDidEndZooming(_ scrollView: UIScrollView, with view: UIView?, atScale scale: CGFloat) {
      //  mainView.refress()
       // print("--> End")
    }
    
    
    
}
