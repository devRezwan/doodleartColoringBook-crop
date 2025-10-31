//
//  BrushModel.swift
//  sketch-book
//
//  Created by Rezwan on 3/25/24.
//

import UIKit



struct BrushSetting{
    var size:Float = 10
    var maxSize:Float = 10
    var minSize:Float = 5
    var distance_:Float = 1
    var distance:Float = 1
    var opacity:Float = 1
    var maxOpacity:Float = 1
    var minOpacity:Float = 0
    var blendMode: CGBlendMode = .normal
    var filter = "normalBlendMode"
    var texture:Texture = Texture()
    var angle:Bool = true
    var angles:[CGFloat] = [10,20,30,40,50]
    var isAnimation:Bool = false
    var dynamicOpacity:Float = 0
    var dynamicScale:Float = 0
    var degree:Float = 0
    var defaultBrush:Bool = false
    var dynamicDistanceActive:Bool = false
}

struct Texture : Equatable{
    var image :String = ""
    var name :String = ""
    
    var size:Float = 5
    var maxSize:Float = 80
    var minSize:Float = 1
    
    var opacity:Float = 1
    var maxOpacity:Float = 1
    var minOpacity:Float = 0
}



struct BrushShape{
    var icon:UIImage!
    var image:UIImage!
    var setting:BrushSetting
}
