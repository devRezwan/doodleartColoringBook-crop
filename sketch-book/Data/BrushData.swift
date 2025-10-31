//
//  BrushData.swift
//  sketch-book
//
//  Created by Rezwan on 3/25/24.
//

import UIKit

let compositingFilterStrings = [
    "normalBlendMode",
    "darkenBlendMode",
    "multiplyBlendMode",
    "colorBurnBlendMode",
    "lightenBlendMode",
    "screenBlendMode",
    "colorDodgeBlendMode",
    "overlayBlendMode",
    "softLightBlendMode",
    "hardLightBlendMode",
    "differenceBlendMode",
    "exclusionBlendMode",
]



// 50% = ((maxSize - 5)/2) + 5

let HBTexture =  Texture(image: "new9", name: "HB", size: 15, maxSize: 20, minSize: 5, opacity: 0.20, maxOpacity: 0.20, minOpacity: 0.10)

var brushList = [
    BrushShape(
        icon:UIImage(named: "brush-icon-0"),
        image: UIImage(named: "brush-shape-1"), setting:
            BrushSetting(size:5,
                         maxSize: 80,
                         minSize:1,
                         opacity:1.0,
                         texture:Texture(image: "brush-texture-1", name: ""),
                         defaultBrush: true)),
    
    
    
    BrushShape(
        icon:UIImage(named: "brush-icon-1"),
        image: UIImage(named: "brush-shape-1"), setting:
            BrushSetting(size:8,
                         maxSize: 100,
                         minSize:5,
                         distance:1,
                         opacity:0.4,
                         texture: HBTexture,
                         angle:true,
                         angles:[0,30,60,90,120,150,180,210,240,270,300],
                         degree:0)),
    
 
    
    
    /*
    BrushShape(
        icon:UIImage(named: "brush-icon-3"),
        image: UIImage(named: "brush-shape-3"), setting:
            BrushSetting(size:37.5,
                         maxSize: 70,
                         minSize:5,
                         distance:2,
                         opacity:0.03,
                         texture:"brush-texture-1",
                         angle:true,
                         angles:[0,30,60,90,120,150,180,210,240,270,300],
                         degree:0)),
    BrushShape(
        icon:UIImage(named: "brush-icon-6"),
        image: UIImage(named: "brush-shape-6"), setting:
            BrushSetting(size:42.5,
                         maxSize: 80,
                         minSize:5,
                         distance:2,
                         opacity:0.15,
                         texture:"brush-texture-6",
                         angle:true,
                         angles:[0,30,60,90,120,150,180,210,240,270,300],
                         degree:0)),
    BrushShape(
        icon:UIImage(named: "brush-icon-7"),
        image: UIImage(named: "brush-shape-7"), setting:
            BrushSetting(size:42.5,
                         maxSize: 80,
                         minSize:5,
                         distance:2,
                         opacity:0.5,
                         texture:"brush-texture-19",
                         angle:false,
                         angles:[10,90,130,30,60,180],
                         degree:0)),
    BrushShape(
        icon:UIImage(named: "brush-icon-8"),
        image: UIImage(named: "brush-shape-8"), setting:
            BrushSetting(size:34.5,
                         maxSize: 60,
                         minSize:9,
                         distance:5,
                         opacity:0.4,
                         texture:"brush-texture-1",
                         angle:true,
                         angles:[0,30,60,90,120,150,180,210,240,270,300],
                         degree:0)),
    BrushShape(
        icon:UIImage(named: "brush-icon-9"),
        image: UIImage(named: "brush-shape-9"), setting:
            BrushSetting(size:27.5,
                         maxSize: 50,
                         minSize:5,
                         distance:1,
                         opacity:1.0,
                         texture:"brush-texture-1",
                         angle:false,
                         angles:[10,90,130,30,60,180],
                         degree:0)),
    BrushShape(
        icon:UIImage(named: "brush-icon-10"),
        image: UIImage(named: "brush-shape-10"), setting:
            BrushSetting( size:30,
                          maxSize: 60,
                          minSize:10,
                          distance:3,
                          opacity:1.0,
                          texture:"brush-texture-20",
                          angle:false,
                          angles:[10,90,130,30,60,180],
                          degree:0)),
    BrushShape(
        icon:UIImage(named: "brush-icon-11"),
        image: UIImage(named: "brush-shape-11"), setting:
            BrushSetting(size:32.5,
                         maxSize: 60,
                         minSize:5,
                         distance:2,
                         opacity:0.6,
                         texture:"brush-texture-13",
                         angle:false,
                         angles:[10,90,130,30,60,180],
                         degree:0)),
    BrushShape(
        icon:UIImage(named: "brush-icon-12"),
        image: UIImage(named: "brush-shape-12"),  setting:
            BrushSetting( size:27.5,
                          maxSize: 50,
                          minSize:5,
                          distance:2,
                          opacity:1.0,
                          texture:"brush-texture-1",
                          angle:true,
                          angles:[0,30,60,90,120,150,180,210,240,270,300],
                          degree:0)),
    BrushShape(
        icon:UIImage(named: "brush-icon-13"),
        image: UIImage(named: "brush-shape-13"), setting:
            BrushSetting(size:25,
                         maxSize: 40,
                         minSize:10,
                         distance:4,
                         opacity:1.0,
                         texture:"brush-texture-1",
                         angle:true,
                         angles:[0,30,60,90,120,150,180,210,240,270,300],
                         degree:0)),
    BrushShape(
        icon:UIImage(named: "brush-icon-2"),
        image: UIImage(named: "brush-shape-2"),  setting:
            BrushSetting(size:32.5,
                         maxSize: 60,
                         minSize:5,
                         distance:1,
                         opacity:0.5,
                         texture:"brush-texture-1",
                         angle:false,
                         angles:[10,20,30,40,50],
                         degree:0)),
    BrushShape(
        icon:UIImage(named: "brush-icon-4"),
        image: UIImage(named: "brush-shape-4"), setting:
            BrushSetting( size:8,
                          maxSize: 15,
                          minSize:1,
                          distance:1,
                          opacity:1.0,
                          texture:"brush-texture-1",
                          angle:false,
                          angles:[10,20,30,40,50],
                          degree:0,
                          defaultBrush: true)),
    BrushShape(
        icon:UIImage(named: "brush-icon-5"),
        image: UIImage(named: "brush-shape-5"),  setting:
            BrushSetting(size:17.5,
                         maxSize: 30,
                         minSize:5,
                         distance:1,
                         opacity:1.0,
                         texture:"brush-texture-1",
                         angle:false,
                         angles:[10,20,30,40,50],
                         degree:0,
                         defaultBrush: true)),
    */
    
]

var textureList = [
//Texture(image: "brush-texture-1", name: ""),
    Texture(image: "new9", name: "9B", size: 15, maxSize: 20, minSize: 5, opacity: 0.35, maxOpacity: 0.35, minOpacity: 0.25),
    Texture(image: "new9", name: "8B", size: 15, maxSize: 20, minSize: 5, opacity: 0.33, maxOpacity: 0.33, minOpacity: 0.23),
    Texture(image: "new9", name: "7B", size: 15, maxSize: 20, minSize: 5, opacity: 0.31, maxOpacity: 0.31, minOpacity: 0.22),
    Texture(image: "new9", name: "6B", size: 15, maxSize: 20, minSize: 5, opacity: 0.29, maxOpacity: 0.29, minOpacity: 0.21),
    Texture(image: "new9", name: "5B", size: 15, maxSize: 20, minSize: 5, opacity: 0.27, maxOpacity: 0.27, minOpacity: 0.20),
    Texture(image: "new9", name: "3B", size: 15, maxSize: 20, minSize: 5, opacity: 0.25, maxOpacity: 0.25, minOpacity: 0.19),
    Texture(image: "new9", name: "2B", size: 15, maxSize: 20, minSize: 5, opacity: 0.23, maxOpacity: 0.23, minOpacity: 0.18),
    Texture(image: "new9", name: "B",  size: 15, maxSize: 20, minSize: 5, opacity: 0.22, maxOpacity: 0.22, minOpacity: 0.17),

    HBTexture,

    Texture(image: "new9", name: "F",  size: 15, maxSize: 20, minSize: 5, opacity: 0.18, maxOpacity: 0.18, minOpacity: 0.09),
    Texture(image: "new9", name: "H",  size: 15, maxSize: 20, minSize: 5, opacity: 0.16, maxOpacity: 0.16, minOpacity: 0.08),
    Texture(image: "new9", name: "2H", size: 15, maxSize: 20, minSize: 5, opacity: 0.14, maxOpacity: 0.14, minOpacity: 0.07),
    Texture(image: "new9", name: "3H", size: 15, maxSize: 20, minSize: 5, opacity: 0.12, maxOpacity: 0.12, minOpacity: 0.06),
    Texture(image: "new9", name: "4H", size: 15, maxSize: 20, minSize: 5, opacity: 0.11, maxOpacity: 0.11, minOpacity: 0.06),
    Texture(image: "new9", name: "5H", size: 15, maxSize: 20, minSize: 5, opacity: 0.10, maxOpacity: 0.10, minOpacity: 0.05),
    Texture(image: "new9", name: "6H", size: 15, maxSize: 20, minSize: 5, opacity: 0.09, maxOpacity: 0.09, minOpacity: 0.05),
    Texture(image: "new9", name: "7H", size: 15, maxSize: 20, minSize: 5, opacity: 0.08, maxOpacity: 0.08, minOpacity: 0.04),
    Texture(image: "new9", name: "8H", size: 15, maxSize: 20, minSize: 5, opacity: 0.07, maxOpacity: 0.07, minOpacity: 0.04),
    Texture(image: "new9", name: "9H", size: 15, maxSize: 20, minSize: 5, opacity: 0.06, maxOpacity: 0.06, minOpacity: 0.03),

    
    
    


]

//var textureList = [
//    "brush-texture-1",
//    "brush-texture-2",
//    "brush-texture-4",
//    "brush-texture-5",
//    "brush-texture-6",
//    "brush-texture-7",
//    "brush-texture-8",
//    "brush-texture-9",
//    "brush-texture-10",
//    "brush-texture-11",
//    "brush-texture-12",
//    "brush-texture-13",
//    "brush-texture-14",
//    "brush-texture-15",
//    "brush-texture-16",
//    "brush-texture-17",
//    "brush-texture-18",
//    "brush-texture-19",
//    "brush-texture-20",
//    "brush-texture-21",
    
//]
