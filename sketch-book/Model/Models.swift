//
//  Models.swift
//  sketch-book
//
//  Created by Odyssey Apps on 11/7/22.
//

import UIKit
import CoreMedia



struct ShapeCategory{
    var name:String
    var shapes:[ShapeType]
    
}

struct ShapeType{
    var image:String
    var type:SketchToolType
    
}

struct StickerCategory{
    var name:String
    var stickers:[String]
    var isPurchase:Bool = false
}

struct StampCategory{
    var name:String
    var stickers:[String]
    var colors:[UIColor]? = nil
    var isPurchase:Bool = false
}



struct BackgroundCategory{
    var name:String
    var stickers:[String]
}

// Bottom color menu
struct ColorItem{
    var type:ColorType
    var color:UIColor = .clear
    var select:Bool = false
    
}



// left and Right menu
struct Menu{
    var name:String
    var image:String
    var type:MenuType
    var select:Bool = false
    var active:Bool = true
    
}

struct DefaultColorSet{
    var title:String
    var colors:[String]
    
}
struct SlideShow{
    var title:String = ""
    var message:String = ""
    var images : [UIImage]
    var duration:Double
}





struct ColorSet {
  
     var title = ""
     var dafault = true
     var pin = false
     var colors: [String]
     var currenttime = Date()
     var updatetime = Date()
     var recent = false
    
//    convenience init(title: String, colors: List<String>) {
//        self.init()
//        self.title = title
//        self.colors = colors
//    }
    
    
    
}





