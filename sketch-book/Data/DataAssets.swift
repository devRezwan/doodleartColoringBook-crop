//
//  DataAssets.swift
//  sketch-book
//
//  Created by Odyssey Apps on 11/8/22.
//

import UIKit


class DataAssets{
    
    
    static let colorPickerHelp = [
        SlideShow(
            title:"title 1",
            message: "message 1",
            images: [
                UIImage(named: "picker-1-1")!,
                UIImage(named: "picker-1-2")!,
                UIImage(named: "picker-1-3")!,
                UIImage(named: "picker-1-4")!,
                UIImage(named: "picker-1-5")!,
                
               
            ], duration: 3),
        
        
        SlideShow(
            title:"title 2",
            message: "message 2",
            images: [
                UIImage(named: "picker-2-1")!,
                UIImage(named: "picker-2-2")!,
                UIImage(named: "picker-2-3")!,
                UIImage(named: "picker-2-4")!,
                UIImage(named: "picker-2-5")!,
               
            ], duration: 3),
        
        SlideShow(
            title:"title 3",
            message: "message 3",
            images: [
                UIImage(named: "picker-3-1")!,
                UIImage(named: "picker-3-2")!,
                UIImage(named: "picker-3-3")!,
                UIImage(named: "picker-3-4")!,
                UIImage(named: "picker-3-5")!,
                UIImage(named: "picker-3-6")!,
                UIImage(named: "picker-3-6")!,
                UIImage(named: "picker-3-6")!,
               
            ], duration: 6),
        
        SlideShow(
            title:"title 4",
            message: "message 4",
            images: [
                UIImage(named: "picker-4-1")!,
                UIImage(named: "picker-4-2")!,
                UIImage(named: "picker-4-3")!,
                UIImage(named: "picker-4-4")!,
                UIImage(named: "picker-4-5")!,
                UIImage(named: "picker-4-6")!,
                UIImage(named: "picker-4-7")!,
                UIImage(named: "picker-4-8")!,
               
            ], duration: 16),
        
    ]
    
    
    static let drawViewHelp = [
        
        SlideShow(images: [
            UIImage(named: "help-brush-1")!,
            UIImage(named: "help-brush-2")!,
            UIImage(named: "help-brush-3")!,
            UIImage(named: "help-brush-4")!
        ], duration: 3),
        
        SlideShow(images: [
            UIImage(named: "help-stamp-1")!,
            UIImage(named: "help-stamp-2")!,
            UIImage(named: "help-stamp-3")!,
            UIImage(named: "help-stamp-4")!,
            UIImage(named: "help-stamp-5")!,
            UIImage(named: "help-stamp-6")!
            
        ], duration: 4),
        SlideShow(images: [
            UIImage(named: "help-edit-1")!,
            UIImage(named: "help-edit-2")!,
            UIImage(named: "help-edit-3")!,
            UIImage(named: "help-edit-4")!
        ],  duration: 3),
        SlideShow(images: [
            UIImage(named: "help-canvas-1")!,
            UIImage(named: "help-canvas-2")!,
            UIImage(named: "help-canvas-3")!
        ], duration: 2),
        SlideShow(images: [
            UIImage(named: "help-shape-1")!
        ], duration: 0.5),
        SlideShow(images: [
            UIImage(named: "help-curve-1")!
        ], duration: 0.5)
    ]
    
    
    static let bgEditHelp = [
        
        SlideShow(images: [
            UIImage(named: "sketchbook-help-1.jpg")!,
            UIImage(named: "sketchbook-help-2.jpg")!
        ], duration: 2),
        
        SlideShow(images: [
            UIImage(named: "sketchbook-help-3.jpg")!,
            UIImage(named: "sketchbook-help-4.jpg")!
        ], duration: 2),
        
        SlideShow(images: [
            UIImage(named: "sketchbook-help-5.jpg")!,
            UIImage(named: "sketchbook-help-6.jpg")!
        ], duration: 2),
        
        SlideShow(images: [
            UIImage(named: "sketchbook-help-7.jpg")!,
            UIImage(named: "sketchbook-help-8.jpg")!
        ], duration: 2),
        
       
    ]
    
    
    static let getLeftmenu = [
        Menu(name: "Brush", image: "brush", type: .Brush),
        Menu(name: "Eraser", image: "eraser", type: .Eraser),
        Menu(name: "text", image: "text", type: .text),
        Menu(name: "Quote", image: "quote", type: .Quote),
        Menu(name: "Sticker", image: "sticker", type: .Sticker),
        Menu(name: "Edit", image: "remove-sticker", type: .Edit),
        Menu(name: "Stamp", image: "stamp", type: .Stamp),
        Menu(name: "Clear", image: "clear", type: .Clear),
        Menu(name: "", image: "left-move", type: .left)
    ]
    
    
    static let getRighttmenu = [
        Menu(name: "Canvas", image: "canvas-color", type: .Canvas),
        Menu(name: "Photo", image: "import", type: .Import),
        Menu(name: "Shape", image: "shape", type: .Shape),
        Menu(name: "Curve", image: "curve", type: .Curve),
        Menu(name: "Undo", image: "undo", type: .Undo),
        Menu(name: "Redo", image: "redo", type: .Redo),
        Menu(name: "Save", image: "save", type: .Save),
        Menu(name: "Setting", image: "settings", type: .Setting),
        Menu(name: "", image: "right-move", type: .Right)
    ]
    
    
    static let allSticker = [
        StickerCategory(name: "basic", stickers: (1...20).map { "\($0)"},isPurchase: true),
        StickerCategory(name: "emo", stickers: (21...130).map { "\($0)"},isPurchase: isPurchase()),
        StickerCategory(name: "love", stickers: (131...166).map { "\($0)"},isPurchase: isPurchase()),
        StickerCategory(name: "wearing", stickers: (171...210).map { "\($0)"},isPurchase: isPurchase()),
        StickerCategory(name: "weather", stickers: (211...252).map { "\($0)"},isPurchase: isPurchase()),
        StickerCategory(name: "animal", stickers: (511...562).map { "\($0)"},isPurchase: isPurchase()),
        StickerCategory(name: "dolls 2", stickers: (571...610).map { "\($0)"},isPurchase: isPurchase()),
        StickerCategory(name: "hat", stickers: (611...648).map { "\($0)"},isPurchase: isPurchase()),
        StickerCategory(name: "sport", stickers: (651...700).map { "\($0)"},isPurchase: isPurchase()),
        StickerCategory(name: "vehicle", stickers: (701...740).map { "\($0)"},isPurchase: isPurchase())
    ]
    
    static let allStamp = [
        StampCategory(name: "Basic", stickers: (1...46).map { "basic\($0)"},isPurchase: true),
        StampCategory(name: "Animal", stickers: (1...42).map { "animal\($0)"},isPurchase: isPurchase()),
        StampCategory(name: "Bird", stickers: (1...42).map { "bird\($0)"},isPurchase: isPurchase()),
        StampCategory(name: "Birthday", stickers: (1...42).map { "birthday\($0)"},isPurchase: isPurchase()),
        StampCategory(name: "Cloud", stickers: (1...42).map { "cloud\($0)"},isPurchase: isPurchase()),
        StampCategory(name: "Flower", stickers: (1...42).map { "flower\($0)"},isPurchase: isPurchase()),
        
    ]
    
    static let allBackground = [
        StampCategory(name: "Color", stickers: [], colors: (0..<canvasColorList.count).map {canvasColorList[$0]}),
        StampCategory(name: "Gradient", stickers: (1...100).map { "gradient\($0)"}),
        StampCategory(name: "Pattern", stickers: (1...100).map { "pattern\($0)"}),
        StampCategory(name: "Photo", stickers: []),
        
        
    ]
    static let allShape = [
        ShapeCategory(name: "Line", shapes: allShapeLine),
        ShapeCategory(name: "Fill", shapes: allShapeFill),
        ShapeCategory(name: "Edit", shapes: []),
    ]
    
    static let allShapeLine = [
        ShapeType(image: "shape-line-1", type: .line), // Straight Line
        ShapeType(image: "shape-line-2", type: .arrow), // Straight arrow
        ShapeType(image: "shape-line-3", type: .rectangleStroke), // Rectangle (Stroke)
        ShapeType(image: "shape-line-4", type: .squareStroke),
        ShapeType(image: "shape-line-5", type: .ellipseStroke), // Square (Stroke)
        ShapeType(image: "shape-line-6", type: .cercle), // Circle (Stroke)
        
        ShapeType(image: "shape-line-7", type: .svg7),
        ShapeType(image: "shape-line-8", type: .svg8),
        ShapeType(image: "shape-line-9", type: .svg9),
        ShapeType(image: "shape-line-10", type: .svg10),
        ShapeType(image: "shape-line-11", type: .svg11),
        ShapeType(image: "shape-line-12", type: .svg12),
        ShapeType(image: "shape-line-13", type: .svg13),
        ShapeType(image: "shape-line-14", type: .svg14),
        ShapeType(image: "shape-line-15", type: .svg15),
        ShapeType(image: "shape-line-16", type: .svg16),
        ShapeType(image: "shape-line-17", type: .svg17),
        ShapeType(image: "shape-line-18", type: .svg18),
        ShapeType(image: "shape-line-19", type: .svg19),
        ShapeType(image: "shape-line-20", type: .svg20),
        ShapeType(image: "shape-line-21", type: .svg21),
        ShapeType(image: "shape-line-22", type: .svg22),
        ShapeType(image: "shape-line-23", type: .svg23),
        ShapeType(image: "shape-line-24", type: .svg24),
        ShapeType(image: "shape-line-25", type: .svg25),
        ShapeType(image: "shape-line-26", type: .svg26),
        ShapeType(image: "shape-line-27", type: .svg27),
        ShapeType(image: "shape-line-28", type: .svg28),
        ShapeType(image: "shape-line-29", type: .svg29),
        ShapeType(image: "shape-line-30", type: .svg30),
        ShapeType(image: "shape-line-31", type: .svg31),
        ShapeType(image: "shape-line-32", type: .svg32),
        ShapeType(image: "shape-line-33", type: .svg33),
        ShapeType(image: "shape-line-34", type: .svg34),
        ShapeType(image: "shape-line-35", type: .svg35),
        ShapeType(image: "shape-line-36", type: .svg36),
        ShapeType(image: "shape-line-37", type: .svg37),
        ShapeType(image: "shape-line-38", type: .svg38),
        ShapeType(image: "shape-line-39", type: .svg39),
        ShapeType(image: "shape-line-40", type: .svg40),
        ShapeType(image: "shape-line-41", type: .svg41),
        ShapeType(image: "shape-line-42", type: .svg42),
        ShapeType(image: "shape-line-43", type: .svg43),
        ShapeType(image: "shape-line-44", type: .svg44),
        ShapeType(image: "shape-line-45", type: .svg45),
        ShapeType(image: "shape-line-46", type: .svg46),
        ShapeType(image: "shape-line-47", type: .svg47),
        ShapeType(image: "shape-line-48", type: .svg48),
        ShapeType(image: "shape-line-49", type: .svg49),
        ShapeType(image: "shape-line-50", type: .svg50),
        ShapeType(image: "shape-line-51", type: .svg51),
        ShapeType(image: "shape-line-52", type: .svg52),
        ShapeType(image: "shape-line-53", type: .svg53),
        ShapeType(image: "shape-line-54", type: .svg54),
        ShapeType(image: "shape-line-55", type: .svg55),
        
        
      
    ]
    
    //  ShapeType(name: "Star", image: "shape-star-line", type: .star) // 13
    static let allShapeFill = [
        ShapeType(image: "shape-fill-3", type: .rectangleFill), //Rectangle (Fill)
        ShapeType(image: "shape-fill-4", type: .squareleFill), //Square (Fill)
        ShapeType(image: "shape-fill-5", type: .ellipseFill), // Parabola (Fill)
        ShapeType(image: "shape-fill-6", type: .cercleFill), // Circle (Fill)
        
        ShapeType(image: "shape-fill-7", type: .svg7Fill),
        ShapeType(image: "shape-fill-8", type: .svg8Fill),
        ShapeType(image: "shape-fill-9", type: .svg9Fill),
        ShapeType(image: "shape-fill-10", type: .svg10Fill),
        ShapeType(image: "shape-fill-11", type: .svg11Fill),
        ShapeType(image: "shape-fill-12", type: .svg12Fill),
        ShapeType(image: "shape-fill-13", type: .svg13Fill),
        ShapeType(image: "shape-fill-14", type: .svg14Fill),
        ShapeType(image: "shape-fill-15", type: .svg15Fill),
        ShapeType(image: "shape-fill-16", type: .svg16Fill),
        ShapeType(image: "shape-fill-17", type: .svg17Fill),
        ShapeType(image: "shape-fill-18", type: .svg18Fill),
        ShapeType(image: "shape-fill-19", type: .svg19Fill),
        
        ShapeType(image: "shape-fill-20", type: .svg20Fill),
        ShapeType(image: "shape-fill-21", type: .svg21Fill),
        ShapeType(image: "shape-fill-22", type: .svg22Fill),
        ShapeType(image: "shape-fill-23", type: .svg23Fill),
        ShapeType(image: "shape-fill-24", type: .svg24Fill),
        ShapeType(image: "shape-fill-25", type: .svg25Fill),
        ShapeType(image: "shape-fill-26", type: .svg26Fill),
        ShapeType(image: "shape-fill-27", type: .svg27Fill),
        ShapeType(image: "shape-fill-28", type: .svg28Fill),
        ShapeType(image: "shape-fill-29", type: .svg29Fill),
        
        ShapeType(image: "shape-fill-30", type: .svg30Fill),
        ShapeType(image: "shape-fill-31", type: .svg31Fill),
        ShapeType(image: "shape-fill-32", type: .svg32Fill),
        ShapeType(image: "shape-fill-33", type: .svg33Fill),
        ShapeType(image: "shape-fill-34", type: .svg34Fill),
        ShapeType(image: "shape-fill-35", type: .svg35Fill),
        ShapeType(image: "shape-fill-36", type: .svg36Fill),
        ShapeType(image: "shape-fill-37", type: .svg37Fill),
        ShapeType(image: "shape-fill-38", type: .svg38Fill),
        ShapeType(image: "shape-fill-39", type: .svg39Fill),
        
        ShapeType(image: "shape-fill-40", type: .svg40Fill),
        ShapeType(image: "shape-fill-41", type: .svg41Fill),
        ShapeType(image: "shape-fill-42", type: .svg42Fill),
        ShapeType(image: "shape-fill-43", type: .svg43Fill),
        ShapeType(image: "shape-fill-44", type: .svg44Fill),
        ShapeType(image: "shape-fill-45", type: .svg45Fill),
        ShapeType(image: "shape-fill-46", type: .svg46Fill),
        ShapeType(image: "shape-fill-47", type: .svg47Fill),
        ShapeType(image: "shape-fill-48", type: .svg48Fill),
        ShapeType(image: "shape-fill-49", type: .svg49Fill),
        
        ShapeType(image: "shape-fill-50", type: .svg50Fill),
        ShapeType(image: "shape-fill-51", type: .svg51Fill),
        ShapeType(image: "shape-fill-52", type: .svg52Fill),
        ShapeType(image: "shape-fill-53", type: .svg53Fill),
        ShapeType(image: "shape-fill-54", type: .svg54Fill),
        ShapeType(image: "shape-fill-55", type: .svg55Fill)
    ]
    
    
    
    
    
    static let colorItemColorList = [
        ColorItem(type: .left),
        ColorItem(type: .color,color:  #colorLiteral(red: 0.1270867586, green: 0.2524362206, blue: 0.605101347, alpha: 1)),
        ColorItem(type: .color,color:  #colorLiteral(red: 0.3091998696, green: 0.7498794198, blue: 0.9083178639, alpha: 1)),
        ColorItem(type: .color,color:  #colorLiteral(red: 0.4985442758, green: 0.05965200812, blue: 0.4923565984, alpha: 1)),
        ColorItem(type: .color,color:  #colorLiteral(red: 0, green: 0, blue: 0, alpha: 1)),
        ColorItem(type: .color,color:  #colorLiteral(red: 0.1518312395, green: 0.6418545246, blue: 0.6286304593, alpha: 1)),
        ColorItem(type: .color,color:  #colorLiteral(red: 0.4269735217, green: 0.7834881544, blue: 0.7265750766, alpha: 1)),
        ColorItem(type: .color,color:  #colorLiteral(red: 0.1621012986, green: 0.6320525408, blue: 0.2953876257, alpha: 1)),
        ColorItem(type: .color,color:  #colorLiteral(red: 0.4113628864, green: 0.7425739169, blue: 0.2697256505, alpha: 1)),
        ColorItem(type: .color,color:  #colorLiteral(red: 0.7529411912, green: 0.7529411912, blue: 0.7529411912, alpha: 1)),
        ColorItem(type: .color,color:  #colorLiteral(red: 0.5025960207, green: 0.5136683583, blue: 0.5138302445, alpha: 1)),
        ColorItem(type: .color,color:  #colorLiteral(red: 0.1407541633, green: 0.6819259524, blue: 0.937908709, alpha: 1)),
        ColorItem(type: .color,color:  #colorLiteral(red: 0.9659208655, green: 0.5855028033, blue: 0.1206094697, alpha: 1)),
        ColorItem(type: .color,color:  #colorLiteral(red: 0.9973531365, green: 0.8708074093, blue: 0.06241824478, alpha: 1)),
        ColorItem(type: .color,color:  #colorLiteral(red: 0.936191082, green: 0.4138073921, blue: 0.6549091339, alpha: 1)),
        ColorItem(type: .color,color:  #colorLiteral(red: 0.93028301, green: 0.1044862345, blue: 0.1368179321, alpha: 1)),
        ColorItem(type: .color,color:  #colorLiteral(red: 0.3986207843, green: 0.2645402253, blue: 0.1240393594, alpha: 1)),
        ColorItem(type: .custom),
        ColorItem(type: .right),
    ]
    
    
    static let canvasColorList = [
    UIColor.init(red: 255.0/255 ,green: 255.0/255 ,blue: 255.0/255 ,alpha: 1),
    UIColor.init(red: 243.0/255 ,green: 243.0/255 ,blue: 243.0/255 ,alpha: 1),
    UIColor.init(red: 218.0/255 ,green: 218.0/255 ,blue: 218.0/255 ,alpha: 1),
    UIColor.init(red: 201.0/255 ,green: 201.0/255 ,blue: 201.0/255 ,alpha: 1),
    UIColor.init(red: 176.0/255 ,green: 176.0/255 ,blue: 176.0/255 ,alpha: 1),
    UIColor.init(red: 135.0/255 ,green: 135.0/255 ,blue: 135.0/255 ,alpha: 1),
    UIColor.init(red: 90.0/255 ,green: 90.0/255 ,blue: 90.0/255 ,alpha: 1),
    UIColor.init(red: 0.0/255 ,green: 0.0/255 ,blue: 0.0/255 ,alpha: 1),
    UIColor.init(red: 101.0/255 ,green: 95.0/255 ,blue: 71.0/255 ,alpha: 1),
    UIColor.init(red: 215.0/255 ,green: 73.0/255 ,blue: 88.0/255 ,alpha: 1),
    UIColor.init(red: 181.0/255 ,green: 220.0/255 ,blue: 185.0/255 ,alpha: 1),
    UIColor.init(red: 107.0/255 ,green: 189.0/255 ,blue: 153.0/255 ,alpha: 1),
    UIColor.init(red: 123.0/255 ,green: 137.0/255 ,blue: 119.0/255 ,alpha: 1),
    UIColor.init(red: 249.0/255 ,green: 227.0/255 ,blue: 147.0/255 ,alpha: 1),
    UIColor.init(red: 195.0/255 ,green: 170.0/255 ,blue: 91.0/255 ,alpha: 1),
    UIColor.init(red: 184.0/255 ,green: 154.0/255 ,blue: 45.0/255 ,alpha: 1),
    UIColor.init(red: 131.0/255 ,green: 221.0/255 ,blue: 255.0/255 ,alpha: 1),
    UIColor.init(red: 58.0/255 ,green: 169.0/255 ,blue: 82.0/255 ,alpha: 1),
    UIColor.init(red: 70.0/255 ,green: 210.0/255 ,blue: 85.0/255 ,alpha: 1),
    UIColor.init(red: 98.0/255 ,green: 244.0/255 ,blue: 113.0/255 ,alpha: 1),
    UIColor.init(red: 186.0/255 ,green: 255.0/255 ,blue: 193.0/255 ,alpha: 1),
    UIColor.init(red: 65.0/255 ,green: 70.0/255 ,blue: 67.0/255 ,alpha: 1),
    UIColor.init(red: 8.0/255 ,green: 101.0/255 ,blue: 139.0/255 ,alpha: 1),
    UIColor.init(red: 100.0/255 ,green: 192.0/255 ,blue: 230.0/255 ,alpha: 1),
    UIColor.init(red: 180.0/255 ,green: 66.0/255 ,blue: 33.0/255 ,alpha: 1),
    UIColor.init(red: 243.0/255 ,green: 103.0/255 ,blue: 62.0/255 ,alpha: 1),
    UIColor.init(red: 255.0/255 ,green: 199.0/255 ,blue: 82.0/255 ,alpha: 1),
    UIColor.init(red: 204.0/255 ,green: 199.0/255 ,blue: 94.0/255 ,alpha: 1),
    UIColor.init(red: 120.0/255 ,green: 201.0/255 ,blue: 163.0/255 ,alpha: 1),
    UIColor.init(red: 67.0/255 ,green: 183.0/255 ,blue: 219.0/255 ,alpha: 1),
    UIColor.init(red: 64.0/255 ,green: 139.0/255 ,blue: 205.0/255 ,alpha: 1),
    UIColor.init(red: 148.0/255 ,green: 99.0/255 ,blue: 142.0/255 ,alpha: 1),
    
    UIColor.init(red: 246.0/255 ,green: 231.0/255 ,blue: 132.0/255 ,alpha: 1),
    UIColor.init(red: 240.0/255 ,green: 41.0/255 ,blue: 112.0/255 ,alpha: 1),
    UIColor.init(red: 189.0/255 ,green: 37.0/255 ,blue: 142.0/255 ,alpha: 1),
    UIColor.init(red: 255.0/255 ,green: 220.0/255 ,blue: 0.0/255 ,alpha: 1),
    UIColor.init(red: 239.0/255 ,green: 139.0/255 ,blue: 73.0/255 ,alpha: 1),
    UIColor.init(red: 226.0/255 ,green: 231.0/255 ,blue: 232.0/255 ,alpha: 1),
    UIColor.init(red: 162.0/255 ,green: 29.0/255 ,blue: 109.0/255 ,alpha: 1),
    UIColor.init(red: 47.0/255 ,green: 15.0/255 ,blue: 75.0/255 ,alpha: 1),
    
    UIColor.init(red: 142.0/255 ,green: 189.0/255 ,blue: 182.0/255 ,alpha: 1),
    UIColor.init(red: 255.0/255 ,green: 231.0/255 ,blue: 228.0/255 ,alpha: 1),
    UIColor.init(red: 248.0/255 ,green: 168.0/255 ,blue: 184.0/255 ,alpha: 1),
    UIColor.init(red: 46.0/255 ,green: 68.0/255 ,blue: 115.0/255 ,alpha: 1),
    UIColor.init(red: 173.0/255 ,green: 232.0/255 ,blue: 227.0/255 ,alpha: 1),
    UIColor.init(red: 252.0/255 ,green: 112.0/255 ,blue: 140.0/255 ,alpha: 1),
    UIColor.init(red: 39.0/255 ,green: 167.0/255 ,blue: 214.0/255 ,alpha: 1),
    UIColor.init(red: 230.0/255 ,green: 219.0/255 ,blue: 225.0/255 ,alpha: 1),
    
    UIColor.init(red: 189.0/255 ,green: 246.0/255 ,blue: 255.0/255 ,alpha: 1),
    UIColor.init(red: 118.0/255 ,green: 242.0/255 ,blue: 255.0/255 ,alpha: 1),
    UIColor.init(red: 84.0/255 ,green: 188.0/255 ,blue: 255.0/255 ,alpha: 1),
    UIColor.init(red: 58.0/255 ,green: 145.0/255 ,blue: 255.0/255 ,alpha: 1),
    UIColor.init(red: 74.0/255 ,green: 144.0/255 ,blue: 226.0/255 ,alpha: 1),
    UIColor.init(red: 17.0/255 ,green: 169.0/255 ,blue: 189.0/255 ,alpha: 1),
    UIColor.init(red: 0.0/255 ,green: 88.0/255 ,blue: 190.0/255 ,alpha: 1),
    UIColor.init(red: 14.0/255 ,green: 41.0/255 ,blue: 139.0/255 ,alpha: 1),
    
    UIColor.init(red: 236.0/255 ,green: 233.0/255 ,blue: 226.0/255 ,alpha: 1),
    UIColor.init(red: 119.0/255 ,green: 8.0/255 ,blue: 16.0/255 ,alpha: 1),
    UIColor.init(red: 188.0/255 ,green: 175.0/255 ,blue: 158.0/255 ,alpha: 1),
    UIColor.init(red: 230.0/255 ,green: 114.0/255 ,blue: 56.0/255 ,alpha: 1),
    UIColor.init(red: 127.0/255 ,green: 70.0/255 ,blue: 50.0/255 ,alpha: 1),
    UIColor.init(red: 64.0/255 ,green: 59.0/255 ,blue: 53.0/255 ,alpha: 1),
    UIColor.init(red: 195.0/255 ,green: 52.0/255 ,blue: 62.0/255 ,alpha: 1),
    UIColor.init(red: 163.0/255 ,green: 32.0/255 ,blue: 41.0/255 ,alpha: 1),
    UIColor.init(red: 252.0/255 ,green: 232.0/255 ,blue: 197.0/255 ,alpha: 1),
    UIColor.init(red: 255.0/255 ,green: 254.0/255 ,blue: 221.0/255 ,alpha: 1),
    UIColor.init(red: 252.0/255 ,green: 153.0/255 ,blue: 152.0/255 ,alpha: 1),
    UIColor.init(red: 255.0/255 ,green: 218.0/255 ,blue: 189.0/255 ,alpha: 1),
    UIColor.init(red: 255.0/255 ,green: 169.0/255 ,blue: 0.0/255 ,alpha: 1),
    UIColor.init(red: 159.0/255 ,green: 214.0/255 ,blue: 204.0/255 ,alpha: 1),
    UIColor.init(red: 77.0/255 ,green: 79.0/255 ,blue: 78.0/255 ,alpha: 1),
    UIColor.init(red: 163.0/255 ,green: 153.0/255 ,blue: 127.0/255 ,alpha: 1),
    
    UIColor.init(red: 147.0/255 ,green: 8.0/255 ,blue: 98.0/255 ,alpha: 1),
    UIColor.init(red: 34.0/255 ,green: 139.0/255 ,blue: 255.0/255 ,alpha: 1),
    UIColor.init(red: 165.0/255 ,green: 226.0/255 ,blue: 47.0/255 ,alpha: 1),
    UIColor.init(red: 214.0/255 ,green: 67.0/255 ,blue: 249.0/255 ,alpha: 1),
    UIColor.init(red: 255.0/255 ,green: 205.0/255 ,blue: 24.0/255 ,alpha: 1),
    UIColor.init(red: 4.0/255 ,green: 127.0/255 ,blue: 145.0/255 ,alpha: 1),
    UIColor.init(red: 40.0/255 ,green: 227.0/255 ,blue: 255.0/255 ,alpha: 1),
    UIColor.init(red: 255.0/255 ,green: 110.0/255 ,blue: 204.0/255 ,alpha: 1),
    
    UIColor.init(red: 215.0/255 ,green: 219.0/255 ,blue: 222.0/255 ,alpha: 1),
    UIColor.init(red: 219.0/255 ,green: 185.0/255 ,blue: 157.0/255 ,alpha: 1),
    UIColor.init(red: 168.0/255 ,green: 163.0/255 ,blue: 170.0/255 ,alpha: 1),
    UIColor.init(red: 113.0/255 ,green: 102.0/255 ,blue: 108.0/255 ,alpha: 1),
    UIColor.init(red: 164.0/255 ,green: 139.0/255 ,blue: 132.0/255 ,alpha: 1),
    UIColor.init(red: 199.0/255 ,green: 192.0/255 ,blue: 186.0/255 ,alpha: 1),
    UIColor.init(red: 178.0/255 ,green: 169.0/255 ,blue: 160.0/255 ,alpha: 1),
    UIColor.init(red: 217.0/255 ,green: 201.0/255 ,blue: 186.0/255 ,alpha: 1),
    
    UIColor.init(red: 65.0/255 ,green: 125.0/255 ,blue: 105.0/255 ,alpha: 1),
    UIColor.init(red: 113.0/255 ,green: 197.0/255 ,blue: 146.0/255 ,alpha: 1),
    UIColor.init(red: 234.0/255 ,green: 216.0/255 ,blue: 137.0/255 ,alpha: 1),
    UIColor.init(red: 83.0/255 ,green: 151.0/255 ,blue: 198.0/255 ,alpha: 1),
    UIColor.init(red: 243.0/255 ,green: 150.0/255 ,blue: 108.0/255 ,alpha: 1),
    UIColor.init(red: 192.0/255 ,green: 80.0/255 ,blue: 103.0/255 ,alpha: 1),
    UIColor.init(red: 146.0/255 ,green: 96.0/255 ,blue: 184.0/255 ,alpha: 1),
    UIColor.init(red: 228.0/255 ,green: 119.0/255 ,blue: 163.0/255 ,alpha: 1),
    
    UIColor.init(red: 162.0/255 ,green: 174.0/255 ,blue: 24.0/255 ,alpha: 1),
    UIColor.init(red: 85.0/255 ,green: 98.0/255 ,blue: 112.0/255 ,alpha: 1),
    UIColor.init(red: 78.0/255 ,green: 205.0/255 ,blue: 196.0/255 ,alpha: 1),
    UIColor.init(red: 199.0/255 ,green: 244.0/255 ,blue: 100.0/255 ,alpha: 1),
    UIColor.init(red: 255.0/255 ,green: 107.0/255 ,blue: 107.0/255 ,alpha: 1),
    UIColor.init(red: 196.0/255 ,green: 77.0/255 ,blue: 88.0/255 ,alpha: 1),
    UIColor.init(red: 161.0/255 ,green: 33.0/255 ,blue: 42.0/255 ,alpha: 1),
    UIColor.init(red: 223.0/255 ,green: 255.0/255 ,blue: 153.0/255 ,alpha: 1),
    
    UIColor.init(red: 208.0/255 ,green: 168.0/255 ,blue: 106.0/255 ,alpha: 1),
    UIColor.init(red: 177.0/255 ,green: 140.0/255 ,blue: 117.0/255 ,alpha: 1),
    UIColor.init(red: 152.0/255 ,green: 114.0/255 ,blue: 82.0/255 ,alpha: 1),
    UIColor.init(red: 134.0/255 ,green: 84.0/255 ,blue: 54.0/255 ,alpha: 1),
    UIColor.init(red: 145.0/255 ,green: 117.0/255 ,blue: 52.0/255 ,alpha: 1),
    UIColor.init(red: 133.0/255 ,green: 66.0/255 ,blue: 0.0/255 ,alpha: 1),
    UIColor.init(red: 93.0/255 ,green: 25.0/255 ,blue: 19.0/255 ,alpha: 1),
    UIColor.init(red: 64.0/255 ,green: 29.0/255 ,blue: 9.0/255 ,alpha: 1),
    
    UIColor.init(red: 234.0/255 ,green: 132.0/255 ,blue: 139.0/255 ,alpha: 1),
    UIColor.init(red: 119.0/255 ,green: 79.0/255 ,blue: 56.0/255 ,alpha: 1),
    UIColor.init(red: 224.0/255 ,green: 142.0/255 ,blue: 121.0/255 ,alpha: 1),
    UIColor.init(red: 241.0/255 ,green: 212.0/255 ,blue: 175.0/255 ,alpha: 1),
    UIColor.init(red: 236.0/255 ,green: 229.0/255 ,blue: 206.0/255 ,alpha: 1),
    UIColor.init(red: 197.0/255 ,green: 224.0/255 ,blue: 220.0/255 ,alpha: 1),
    UIColor.init(red: 156.0/255 ,green: 214.0/255 ,blue: 206.0/255 ,alpha: 1),
    UIColor.init(red: 255.0/255 ,green: 168.0/255 ,blue: 174.0/255 ,alpha: 1),
    
    UIColor.init(red: 34.0/255 ,green: 37.0/255 ,blue: 72.0/255 ,alpha: 1),
    UIColor.init(red: 191.0/255 ,green: 172.0/255 ,blue: 157.0/255 ,alpha: 1),
    UIColor.init(red: 199.0/255 ,green: 217.0/255 ,blue: 105.0/255 ,alpha: 1),
    UIColor.init(red: 221.0/255 ,green: 238.0/255 ,blue: 134.0/255 ,alpha: 1),
    UIColor.init(red: 84.0/255 ,green: 135.0/255 ,blue: 152.0/255 ,alpha: 1),
    UIColor.init(red: 109.0/255 ,green: 185.0/255 ,blue: 209.0/255 ,alpha: 1),
    UIColor.init(red: 74.0/255 ,green: 76.0/255 ,blue: 97.0/255 ,alpha: 1),
    UIColor.init(red: 56.0/255 ,green: 58.0/255 ,blue: 81.0/255 ,alpha: 1),
    
    UIColor.init(red: 250.0/255 ,green: 200.0/255 ,blue: 191.0/255 ,alpha: 1),
    UIColor.init(red: 144.0/255 ,green: 197.0/255 ,blue: 169.0/255 ,alpha: 1),
    UIColor.init(red: 248.0/255 ,green: 225.0/255 ,blue: 181.0/255 ,alpha: 1),
    UIColor.init(red: 249.0/255 ,green: 138.0/255 ,blue: 95.0/255 ,alpha: 1),
    UIColor.init(red: 204.0/255 ,green: 204.0/255 ,blue: 204.0/255 ,alpha: 1),
    UIColor.init(red: 105.0/255 ,green: 141.0/255 ,blue: 157.0/255 ,alpha: 1),
    UIColor.init(red: 70.0/255 ,green: 102.0/255 ,blue: 117.0/255 ,alpha: 1),
    UIColor.init(red: 119.0/255 ,green: 92.0/255 ,blue: 163.0/255 ,alpha: 1),
    
    UIColor.init(red: 221.0/255 ,green: 222.0/255 ,blue: 217.0/255 ,alpha: 1),
    UIColor.init(red: 75.0/255 ,green: 140.0/255 ,blue: 136.0/255 ,alpha: 1),
    UIColor.init(red: 172.0/255 ,green: 169.0/255 ,blue: 162.0/255 ,alpha: 1),
    UIColor.init(red: 134.0/255 ,green: 165.0/255 ,blue: 153.0/255 ,alpha: 1),
    UIColor.init(red: 103.0/255 ,green: 124.0/255 ,blue: 113.0/255 ,alpha: 1),
    UIColor.init(red: 176.0/255 ,green: 207.0/255 ,blue: 205.0/255 ,alpha: 1),
    UIColor.init(red: 107.0/255 ,green: 138.0/255 ,blue: 136.0/255 ,alpha: 1),
    UIColor.init(red: 78.0/255 ,green: 106.0/255 ,blue: 104.0/255 ,alpha: 1),
    
    UIColor.init(red: 224.0/255 ,green: 90.0/255 ,blue: 71.0/255 ,alpha: 1),
    UIColor.init(red: 249.0/255 ,green: 190.0/255 ,blue: 68.0/255 ,alpha: 1),
    UIColor.init(red: 228.0/255 ,green: 120.0/255 ,blue: 164.0/255 ,alpha: 1),
    UIColor.init(red: 213.0/255 ,green: 48.0/255 ,blue: 73.0/255 ,alpha: 1),
    UIColor.init(red: 29.0/255 ,green: 170.0/255 ,blue: 223.0/255 ,alpha: 1),
    UIColor.init(red: 114.0/255 ,green: 80.0/255 ,blue: 62.0/255 ,alpha: 1),
    UIColor.init(red: 22.0/255 ,green: 88.0/255 ,blue: 48.0/255 ,alpha: 1),
    UIColor.init(red: 193.0/255 ,green: 217.0/255 ,blue: 121.0/255 ,alpha: 1),
    
    UIColor.init(red: 255.0/255 ,green: 225.0/255 ,blue: 181.0/255 ,alpha: 1),
    UIColor.init(red: 255.0/255 ,green: 152.0/255 ,blue: 0.0/255 ,alpha: 1),
    UIColor.init(red: 255.0/255 ,green: 119.0/255 ,blue: 0.0/255 ,alpha: 1),
    UIColor.init(red: 206.0/255 ,green: 33.0/255 ,blue: 83.0/255 ,alpha: 1),
    UIColor.init(red: 170.0/255 ,green: 168.0/255 ,blue: 255.0/255 ,alpha: 1),
    UIColor.init(red: 248.0/255 ,green: 190.0/255 ,blue: 232.0/255 ,alpha: 1),
    UIColor.init(red: 206.0/255 ,green: 100.0/255 ,blue: 153.0/255 ,alpha: 1),
    UIColor.init(red: 155.0/255 ,green: 49.0/255 ,blue: 102.0/255 ,alpha: 1),
    
    UIColor.init(red: 141.0/255 ,green: 201.0/255 ,blue: 229.0/255,alpha: 1),
    UIColor.init(red: 206.0/255 ,green: 239.0/255 ,blue: 255.0/255,alpha: 1),
    UIColor.init(red: 101.0/255 ,green: 136.0/255 ,blue: 121.0/255,alpha: 1),
    UIColor.init(red: 151.0/255 ,green: 168.0/255 ,blue: 143.0/255,alpha: 1),
    UIColor.init(red: 123.0/255 ,green: 163.0/255 ,blue: 149.0/255,alpha: 1),
    UIColor.init(red: 107.0/255 ,green: 150.0/255 ,blue: 157.0/255,alpha: 1),
    UIColor.init(red: 202.0/255 ,green: 218.0/255 ,blue: 221.0/255,alpha: 1),
    UIColor.init(red: 167.0/255 ,green: 192.0/255 ,blue: 200.0/255,alpha: 1),
    
    UIColor.init(red: 106.0/255 ,green: 12.0/255 ,blue: 51.0/255,alpha: 1),
    UIColor.init(red: 255.0/255 ,green: 90.0/255 ,blue: 57.0/255,alpha: 1),
    UIColor.init(red: 243.0/255 ,green: 65.0/255 ,blue: 47.0/255,alpha: 1),
    UIColor.init(red: 213.0/255 ,green: 56.0/255 ,blue: 37.0/255,alpha: 1),
    UIColor.init(red: 104.0/255 ,green: 36.0/255 ,blue: 33.0/255,alpha: 1),
    UIColor.init(red: 251.0/255 ,green: 43.0/255 ,blue: 117.0/255,alpha: 1),
    UIColor.init(red: 185.0/255 ,green: 29.0/255 ,blue: 85.0/255,alpha: 1),
    UIColor.init(red: 160.0/255 ,green: 16.0/255 ,blue: 68.0/255,alpha: 1),
    
    UIColor.init(red: 217.0/255 ,green: 217.0/255 ,blue: 217.0/255,alpha: 1),
    UIColor.init(red: 255.0/255 ,green: 100.0/255 ,blue: 47.0/255,alpha: 1),
    UIColor.init(red: 255.0/255 ,green: 225.0/255 ,blue: 0.0/255,alpha: 1),
    UIColor.init(red: 56.0/255 ,green: 197.0/255 ,blue: 234.0/255,alpha: 1),
    UIColor.init(red: 47.0/255 ,green: 129.0/255 ,blue: 222.0/255,alpha: 1),
    UIColor.init(red: 195.0/255 ,green: 42.0/255 ,blue: 0.0/255,alpha: 1),
    
    UIColor.init(red: 83.0/255 ,green: 83.0/255 ,blue: 83.0/255,alpha: 1),
    
    UIColor.init(red: 233.0/255 ,green: 76.0/255 ,blue: 111.0/255,alpha: 1),
    UIColor.init(red: 170.0/255 ,green: 33.0/255 ,blue: 89.0/255,alpha: 1),
    UIColor.init(red: 86.0/255 ,green: 16.0/255 ,blue: 44.0/255,alpha: 1),
    UIColor.init(red: 90.0/255 ,green: 105.0/255 ,blue: 98.0/255,alpha: 1),
    UIColor.init(red: 0.0/255 ,green: 156.0/255 ,blue: 152.0/255,alpha: 1),
    UIColor.init(red: 126.0/255 ,green: 194.0/255 ,blue: 171.0/255,alpha: 1),
    UIColor.init(red: 198.0/255 ,green: 214.0/255 ,blue: 204.0/255,alpha: 1),
    UIColor.init(red: 253.0/255 ,green: 243.0/255 ,blue: 0.0/255,alpha: 1),
    
    UIColor.init(red: 249.0/255 ,green: 251.0/255 ,blue: 186.0/255,alpha: 1),
    UIColor.init(red: 204.0/255 ,green: 197.0/255 ,blue: 27.0/255,alpha: 1),
    UIColor.init(red: 254.0/255 ,green: 230.0/255 ,blue: 0.0/255,alpha: 1),
    UIColor.init(red: 255.0/255 ,green: 172.0/255 ,blue: 0.0/255,alpha: 1),
    UIColor.init(red: 239.0/255 ,green: 90.0/255 ,blue: 40.0/255,alpha: 1),
    UIColor.init(red: 255.0/255 ,green: 67.0/255 ,blue: 46.0/255,alpha: 1),
    UIColor.init(red: 185.0/255 ,green: 32.0/255 ,blue: 111.0/255,alpha: 1),
    UIColor.init(red: 58.0/255 ,green: 12.0/255 ,blue: 85.0/255,alpha: 1),
    
    UIColor.init(red: 38.0/255 ,green: 93.0/255 ,blue: 29.0/255,alpha: 1),
    UIColor.init(red: 105.0/255 ,green: 210.0/255 ,blue: 231.0/255,alpha: 1),
    UIColor.init(red: 167.0/255 ,green: 219.0/255 ,blue: 216.0/255,alpha: 1),
    UIColor.init(red: 224.0/255 ,green: 228.0/255 ,blue: 204.0/255,alpha: 1),
    UIColor.init(red: 243.0/255 ,green: 134.0/255 ,blue: 48.0/255,alpha: 1),
    UIColor.init(red: 250.0/255 ,green: 105.0/255 ,blue: 0.0/255,alpha: 1),
    UIColor.init(red: 126.0/255 ,green: 201.0/255 ,blue: 65.0/255,alpha: 1),
    UIColor.init(red: 174.0/255 ,green: 224.0/255 ,blue: 133.0/255,alpha: 1),
    
    UIColor.init(red: 128.0/255 ,green: 17.0/255 ,blue: 68.0/255,alpha: 1),
    UIColor.init(red: 255.0/255 ,green: 34.0/255 ,blue: 136.0/255,alpha: 1),
    UIColor.init(red: 141.0/255 ,green: 85.0/255 ,blue: 173.0/255,alpha: 1),
    UIColor.init(red: 89.0/255 ,green: 55.0/255 ,blue: 109.0/255,alpha: 1),
    UIColor.init(red: 207.0/255 ,green: 123.0/255 ,blue: 255.0/255,alpha: 1),
    UIColor.init(red: 24.0/255 ,green: 140.0/255 ,blue: 159.0/255,alpha: 1),
    UIColor.init(red: 18.0/255 ,green: 97.0/255 ,blue: 108.0/255,alpha: 1),
    UIColor.init(red: 34.0/255 ,green: 225.0/255 ,blue: 255.0/255,alpha: 1),
    
    UIColor.init(red: 209.0/255 ,green: 236.0/255 ,blue: 178.0/255,alpha: 1),
    UIColor.init(red: 180.0/255 ,green: 237.0/255 ,blue: 118.0/255,alpha: 1),
    UIColor.init(red: 165.0/255 ,green: 202.0/255 ,blue: 127.0/255,alpha: 1),
    UIColor.init(red: 128.0/255 ,green: 245.0/255 ,blue: 0.0/255,alpha: 1),
    UIColor.init(red: 99.0/255 ,green: 197.0/255 ,blue: 0.0/255,alpha: 1),
    UIColor.init(red: 85.0/255 ,green: 159.0/255 ,blue: 0.0/255,alpha: 1),
    UIColor.init(red: 69.0/255 ,green: 117.0/255 ,blue: 21.0/255,alpha: 1),
    UIColor.init(red: 42.0/255 ,green: 68.0/255 ,blue: 12.0/255,alpha: 1),
    
    UIColor.init(red: 152.0/255 ,green: 124.0/255 ,blue: 126.0/255,alpha: 1),
    UIColor.init(red: 141.0/255 ,green: 140.0/255 ,blue: 141.0/255,alpha: 1),
    UIColor.init(red: 84.0/255 ,green: 76.0/255 ,blue: 79.0/255,alpha: 1),
    UIColor.init(red: 188.0/255 ,green: 193.0/255 ,blue: 205.0/255,alpha: 1),
    UIColor.init(red: 0.0/255 ,green: 5.0/255 ,blue: 5.0/255,alpha: 1),
    UIColor.init(red: 248.0/255 ,green: 248.0/255 ,blue: 248.0/255,alpha: 1),
    UIColor.init(red: 213.0/255 ,green: 200.0/255 ,blue: 201.0/255,alpha: 1),
    UIColor.init(red: 182.0/255 ,green: 163.0/255 ,blue: 166.0/255,alpha: 1),
    
    UIColor.init(red: 255.0/255 ,green: 238.0/255 ,blue: 74.0/255,alpha: 1),
    UIColor.init(red: 255.0/255 ,green: 197.0/255 ,blue: 1.0/255,alpha: 1),
    UIColor.init(red: 254.0/255 ,green: 150.0/255 ,blue: 0.0/255,alpha: 1),
    UIColor.init(red: 255.0/255 ,green: 70.0/255 ,blue: 5.0/255,alpha: 1),
    UIColor.init(red: 201.0/255 ,green: 20.0/255 ,blue: 20.0/255,alpha: 1),
    UIColor.init(red: 174.0/255 ,green: 231.0/255 ,blue: 44.0/255,alpha: 1),
    UIColor.init(red: 119.0/255 ,green: 71.0/255 ,blue: 126.0/255,alpha: 1),
    UIColor.init(red: 3.0/255 ,green: 0.0/255 ,blue: 28.0/255,alpha: 1),
    
    UIColor.init(red: 252.0/255 ,green: 235.0/255 ,blue: 183.0/255,alpha: 1),
    UIColor.init(red: 240.0/255 ,green: 168.0/255 ,blue: 48.0/255,alpha: 1),
    UIColor.init(red: 240.0/255 ,green: 120.0/255 ,blue: 24.0/255,alpha: 1),
    UIColor.init(red: 214.0/255 ,green: 92.0/255 ,blue: 55.0/255,alpha: 1),
    UIColor.init(red: 94.0/255 ,green: 65.0/255 ,blue: 47.0/255,alpha: 1),
    UIColor.init(red: 104.0/255 ,green: 114.0/255 ,blue: 123.0/255,alpha: 1),
    UIColor.init(red: 105.0/255 ,green: 145.0/255 ,blue: 171.0/255,alpha: 1),
    UIColor.init(red: 120.0/255 ,green: 192.0/255 ,blue: 168.0/255,alpha: 1),
    
    UIColor.init(red: 176.0/255 ,green: 76.0/255 ,blue: 188.0/255,alpha: 1),
    UIColor.init(red: 140.0/255 ,green: 134.0/255 ,blue: 122.0/255,alpha: 1),
    UIColor.init(red: 171.0/255 ,green: 159.0/255 ,blue: 119.0/255,alpha: 1),
    UIColor.init(red: 139.0/255 ,green: 98.0/255 ,blue: 138.0/255,alpha: 1),
    UIColor.init(red: 168.0/255 ,green: 121.0/255 ,blue: 175.0/255,alpha: 1),
    UIColor.init(red: 180.0/255 ,green: 163.0/255 ,blue: 207.0/255,alpha: 1),
    UIColor.init(red: 104.0/255 ,green: 34.0/255 ,blue: 209.0/255,alpha: 1),
    UIColor.init(red: 65.0/255 ,green: 1.0/255 ,blue: 161.0/255,alpha: 1),
    
    UIColor.init(red: 255.0/255 ,green: 236.0/255 ,blue: 167.0/255,alpha: 1),
    UIColor.init(red: 203.0/255 ,green: 150.0/255 ,blue: 79.0/255,alpha: 1),
    UIColor.init(red: 218.0/255 ,green: 99.0/255 ,blue: 57.0/255,alpha: 1),
    UIColor.init(red: 126.0/255 ,green: 48.0/255 ,blue: 30.0/255,alpha: 1),
    UIColor.init(red: 90.0/255 ,green: 35.0/255 ,blue: 56.0/255,alpha: 1),
    UIColor.init(red: 146.0/255 ,green: 135.0/255 ,blue: 68.0/255,alpha: 1),
    UIColor.init(red: 242.0/255 ,green: 153.0/255 ,blue: 51.0/255,alpha: 1),
    UIColor.init(red: 167.0/255 ,green: 120.0/255 ,blue: 114.0/255,alpha: 1),
    
    UIColor.init(red: 255.0/255 ,green: 217.0/255 ,blue: 243.0/255,alpha: 1),
    UIColor.init(red: 50.0/255 ,green: 46.0/255 ,blue: 125.0/255,alpha: 1),
    UIColor.init(red: 210.0/255 ,green: 170.0/255 ,blue: 197.0/255,alpha: 1),
    UIColor.init(red: 217.0/255 ,green: 210.0/255 ,blue: 225.0/255,alpha: 1),
    UIColor.init(red: 122.0/255 ,green: 100.0/255 ,blue: 126.0/255,alpha: 1),
    UIColor.init(red: 158.0/255 ,green: 122.0/255 ,blue: 231.0/255,alpha: 1),
    UIColor.init(red: 122.0/255 ,green: 101.0/255 ,blue: 216.0/255,alpha: 1),
    UIColor.init(red: 84.0/255 ,green: 80.0/255 ,blue: 152.0/255,alpha: 1),
    
    UIColor.init(red: 255.0/255 ,green: 254.0/255 ,blue: 228.0/255,alpha: 1),
    UIColor.init(red: 247.0/255 ,green: 253.0/255 ,blue: 182.0/255,alpha: 1),
    UIColor.init(red: 217.0/255 ,green: 241.0/255 ,blue: 159.0/255,alpha: 1),
    UIColor.init(red: 172.0/255 ,green: 222.0/255 ,blue: 138.0/255,alpha: 1),
    UIColor.init(red: 117.0/255 ,green: 199.0/255 ,blue: 118.0/255,alpha: 1),
    UIColor.init(red: 61.0/255 ,green: 172.0/255 ,blue: 90.0/255,alpha: 1),
    UIColor.init(red: 28.0/255 ,green: 133.0/255 ,blue: 64.0/255,alpha: 1),
    UIColor.init(red: 0.0/255 ,green: 70.0/255 ,blue: 40.0/255,alpha: 1),
    
    
    UIColor.init(red: 153.0/255 ,green: 210.0/255 ,blue: 0.0/255 ,alpha: 1),
    UIColor.init(red: 0.0/255 ,green: 192.0/255 ,blue: 255.0/255 ,alpha: 1),
    UIColor.init(red: 128.0/255 ,green: 224.0/255 ,blue: 255.0/255 ,alpha: 1),
    UIColor.init(red: 128.0/255 ,green: 158.0/255 ,blue: 255.0/255 ,alpha: 1),
    UIColor.init(red: 40.0/255 ,green: 91.0/255 ,blue: 255.0/255 ,alpha: 1),
    UIColor.init(red: 255.0/255 ,green: 159.0/255 ,blue: 245.0/255 ,alpha: 1),
    UIColor.init(red: 255.0/255 ,green: 20.0/255 ,blue: 161.0/255 ,alpha: 1),
    UIColor.init(red: 173.0/255 ,green: 255.0/255 ,blue: 129.0/255 ,alpha: 1),
    
    UIColor.init(red: 249.0/255 ,green: 242.0/255 ,blue: 222.0/255 ,alpha: 1),
    UIColor.init(red: 79.0/255 ,green: 65.0/255 ,blue: 50.0/255 ,alpha: 1),
    UIColor.init(red: 233.0/255 ,green: 101.0/255 ,blue: 116.0/255 ,alpha: 1),
    UIColor.init(red: 214.0/255 ,green: 72.0/255 ,blue: 52.0/255 ,alpha: 1),
    UIColor.init(red: 164.0/255 ,green: 63.0/255 ,blue: 61.0/255 ,alpha: 1),
    UIColor.init(red: 130.0/255 ,green: 100.0/255 ,blue: 71.0/255 ,alpha: 1),
    UIColor.init(red: 166.0/255 ,green: 148.0/255 ,blue: 129.0/255 ,alpha: 1),
    UIColor.init(red: 117.0/255 ,green: 102.0/255 ,blue: 85.0/255 ,alpha: 1),
    
    UIColor.init(red: 143.0/255 ,green: 146.0/255 ,blue: 131.0/255 ,alpha: 1),
    UIColor.init(red: 234.0/255 ,green: 216.0/255 ,blue: 137.0/255 ,alpha: 1),
    UIColor.init(red: 243.0/255 ,green: 150.0/255 ,blue: 108.0/255 ,alpha: 1),
    UIColor.init(red: 227.0/255 ,green: 100.0/255 ,blue: 78.0/255 ,alpha: 1),
    UIColor.init(red: 154.0/255 ,green: 192.0/255 ,blue: 134.0/255 ,alpha: 1),
    UIColor.init(red: 123.0/255 ,green: 159.0/255 ,blue: 177.0/255 ,alpha: 1),
    UIColor.init(red: 83.0/255 ,green: 151.0/255 ,blue: 198.0/255 ,alpha: 1),
    UIColor.init(red: 65.0/255 ,green: 125.0/255 ,blue: 105.0/255 ,alpha: 1),
    
    UIColor.init(red: 200.0/255 ,green: 93.0/255 ,blue: 236.0/255 ,alpha: 1),
    UIColor.init(red: 209.0/255 ,green: 242.0/255 ,blue: 165.0/255 ,alpha: 1),
    UIColor.init(red: 239.0/255 ,green: 250.0/255 ,blue: 180.0/255 ,alpha: 1),
    UIColor.init(red: 255.0/255 ,green: 196.0/255 ,blue: 140.0/255 ,alpha: 1),
    UIColor.init(red: 255.0/255 ,green: 159.0/255 ,blue: 128.0/255 ,alpha: 1),
    UIColor.init(red: 245.0/255 ,green: 105.0/255 ,blue: 145.0/255 ,alpha: 1),
    UIColor.init(red: 222.0/255 ,green: 71.0/255 ,blue: 112.0/255 ,alpha: 1),
    UIColor.init(red: 233.0/255 ,green: 168.0/255 ,blue: 255.0/255 ,alpha: 1),
    
    UIColor.init(red: 224.0/255 ,green: 197.0/255 ,blue: 114.0/255 ,alpha: 1),
    UIColor.init(red: 189.0/255 ,green: 165.0/255 ,blue: 59.0/255 ,alpha: 1),
    UIColor.init(red: 176.0/255 ,green: 133.0/255 ,blue: 109.0/255 ,alpha: 1),
    UIColor.init(red: 173.0/255 ,green: 101.0/255 ,blue: 49.0/255 ,alpha: 1),
    UIColor.init(red: 157.0/255 ,green: 157.0/255 ,blue: 147.0/255 ,alpha: 1),
    UIColor.init(red: 135.0/255 ,green: 143.0/255 ,blue: 157.0/255 ,alpha: 1),
    UIColor.init(red: 108.0/255 ,green: 103.0/255 ,blue: 71.0/255 ,alpha: 1),
    UIColor.init(red: 52.0/255 ,green: 47.0/255 ,blue: 43.0/255 ,alpha: 1),
    
    UIColor.init(red: 253.0/255 ,green: 244.0/255 ,blue: 209.0/255 ,alpha: 1),
    UIColor.init(red: 255.0/255 ,green: 1.0/255 ,blue: 52.0/255 ,alpha: 1),
    UIColor.init(red: 255.0/255 ,green: 103.0/255 ,blue: 1.0/255 ,alpha: 1),
    UIColor.init(red: 255.0/255 ,green: 128.0/255 ,blue: 0.0/255 ,alpha: 1),
    UIColor.init(red: 255.0/255 ,green: 166.0/255 ,blue: 1.0/255 ,alpha: 1),
    UIColor.init(red: 251.0/255 ,green: 206.0/255 ,blue: 17.0/255 ,alpha: 1),
    UIColor.init(red: 255.0/255 ,green: 230.0/255 ,blue: 1.0/255 ,alpha: 1),
    UIColor.init(red: 252.0/255 ,green: 230.0/255 ,blue: 145.0/255 ,alpha: 1),
    
    UIColor.init(red: 242.0/255 ,green: 253.0/255 ,blue: 217.0/255 ,alpha: 1),
    UIColor.init(red: 207.0/255 ,green: 234.0/255 ,blue: 191.0/255 ,alpha: 1),
    UIColor.init(red: 247.0/255 ,green: 231.0/255 ,blue: 210.0/255 ,alpha: 1),
    UIColor.init(red: 248.0/255 ,green: 186.0/255 ,blue: 180.0/255 ,alpha: 1),
    UIColor.init(red: 170.0/255 ,green: 209.0/255 ,blue: 152.0/255 ,alpha: 1),
    UIColor.init(red: 0.0/255 ,green: 85.0/255 ,blue: 87.0/255 ,alpha: 1),
    UIColor.init(red: 0.0/255 ,green: 78.0/255 ,blue: 127.0/255 ,alpha: 1),
    UIColor.init(red: 0.0/255 ,green: 77.0/255 ,blue: 154.0/255 ,alpha: 1),
    
    UIColor.init(red: 0.0/255 ,green: 196.0/255 ,blue: 233.0/255 ,alpha: 1),
    UIColor.init(red: 94.0/255 ,green: 255.0/255 ,blue: 99.0/255 ,alpha: 1),
    UIColor.init(red: 0.0/255 ,green: 221.0/255 ,blue: 0.0/255 ,alpha: 1),
    UIColor.init(red: 255.0/255 ,green: 234.0/255 ,blue: 0.0/255 ,alpha: 1),
    UIColor.init(red: 255.0/255 ,green: 155.0/255 ,blue: 20.0/255 ,alpha: 1),
    UIColor.init(red: 255.0/255 ,green: 80.0/255 ,blue: 88.0/255 ,alpha: 1),
    UIColor.init(red: 255.0/255 ,green: 0.0/255 ,blue: 170.0/255 ,alpha: 1),
    UIColor.init(red: 155.0/255 ,green: 3.0/255 ,blue: 252.0/255 ,alpha: 1),
    
    UIColor.init(red: 247.0/255 ,green: 252.0/255 ,blue: 239.0/255 ,alpha: 1),
    UIColor.init(red: 203.0/255 ,green: 236.0/255 ,blue: 196.0/255 ,alpha: 1),
    UIColor.init(red: 166.0/255 ,green: 222.0/255 ,blue: 180.0/255 ,alpha: 1),
    UIColor.init(red: 120.0/255 ,green: 204.0/255 ,blue: 196.0/255 ,alpha: 1),
    UIColor.init(red: 72.0/255 ,green: 179.0/255 ,blue: 213.0/255 ,alpha: 1),
    UIColor.init(red: 35.0/255 ,green: 139.0/255 ,blue: 192.0/255 ,alpha: 1),
    UIColor.init(red: 0.0/255 ,green: 102.0/255 ,blue: 174.0/255 ,alpha: 1),
    UIColor.init(red: 2.0/255 ,green: 62.0/255 ,blue: 131.0/255 ,alpha: 1),
    
    UIColor.init(red: 247.0/255 ,green: 210.0/255 ,blue: 134.0/255 ,alpha: 1),
    UIColor.init(red: 249.0/255 ,green: 157.0/255 ,blue: 55.0/255 ,alpha: 1),
    UIColor.init(red: 246.0/255 ,green: 123.0/255 ,blue: 41.0/255 ,alpha: 1),
    UIColor.init(red: 252.0/255 ,green: 199.0/255 ,blue: 75.0/255 ,alpha: 1),
    UIColor.init(red: 239.0/255 ,green: 156.0/255 ,blue: 45.0/255 ,alpha: 1),
    UIColor.init(red: 235.0/255 ,green: 122.0/255 ,blue: 53.0/255 ,alpha: 1),
    UIColor.init(red: 242.0/255 ,green: 82.0/255 ,blue: 24.0/255 ,alpha: 1),
    UIColor.init(red: 203.0/255 ,green: 86.0/255 ,blue: 31.0/255 ,alpha: 1),
    
    UIColor.init(red: 126.0/255 ,green: 31.0/255 ,blue: 91.0/255 ,alpha: 1),
    UIColor.init(red: 42.0/255 ,green: 12.0/255 ,blue: 68.0/255 ,alpha: 1),
    UIColor.init(red: 99.0/255 ,green: 54.0/255 ,blue: 105.0/255 ,alpha: 1),
    UIColor.init(red: 246.0/255 ,green: 213.0/255 ,blue: 138.0/255 ,alpha: 1),
    UIColor.init(red: 250.0/255 ,green: 230.0/255 ,blue: 189.0/255 ,alpha: 1),
    UIColor.init(red: 232.0/255 ,green: 141.0/255 ,blue: 133.0/255 ,alpha: 1),
    UIColor.init(red: 220.0/255 ,green: 67.0/255 ,blue: 125.0/255 ,alpha: 1),
    UIColor.init(red: 160.0/255 ,green: 78.0/255 ,blue: 107.0/255 ,alpha: 1),
    
    UIColor.init(red: 48.0/255 ,green: 117.0/255 ,blue: 255.0/255 ,alpha: 1),
    UIColor.init(red: 199.0/255 ,green: 218.0/255 ,blue: 255.0/255 ,alpha: 1),
    UIColor.init(red: 150.0/255 ,green: 185.0/255 ,blue: 255.0/255 ,alpha: 1),
    UIColor.init(red: 247.0/255 ,green: 203.0/255 ,blue: 201.0/255 ,alpha: 1),
    UIColor.init(red: 255.0/255 ,green: 173.0/255 ,blue: 210.0/255 ,alpha: 1),
    UIColor.init(red: 178.0/255 ,green: 134.0/255 ,blue: 154.0/255 ,alpha: 1),
    UIColor.init(red: 84.0/255 ,green: 44.0/255 ,blue: 60.0/255 ,alpha: 1),
    UIColor.init(red: 53.0/255 ,green: 17.0/255 ,blue: 31.0/255 ,alpha: 1),
    
    UIColor.init(red: 157.0/255 ,green: 222.0/255 ,blue: 212.0/255 ,alpha: 1),
    UIColor.init(red: 255.0/255 ,green: 169.0/255 ,blue: 121.0/255 ,alpha: 1),
    UIColor.init(red: 244.0/255 ,green: 143.0/255 ,blue: 161.0/255 ,alpha: 1),
    UIColor.init(red: 215.0/255 ,green: 146.0/255 ,blue: 225.0/255 ,alpha: 1),
    UIColor.init(red: 244.0/255 ,green: 85.0/255 ,blue: 118.0/255 ,alpha: 1),
    UIColor.init(red: 255.0/255 ,green: 205.0/255 ,blue: 108.0/255 ,alpha: 1),
    UIColor.init(red: 255.0/255 ,green: 227.0/255 ,blue: 132.0/255 ,alpha: 1),
    UIColor.init(red: 139.0/255 ,green: 149.0/255 ,blue: 203.0/255 ,alpha: 1),
    
    UIColor.init(red: 179.0/255 ,green: 18.0/255 ,blue: 39.0/255 ,alpha: 1),
    UIColor.init(red: 1.0/255 ,green: 74.0/255 ,blue: 137.0/255 ,alpha: 1),
    UIColor.init(red: 245.0/255 ,green: 243.0/255 ,blue: 238.0/255 ,alpha: 1),
    UIColor.init(red: 35.0/255 ,green: 114.0/255 ,blue: 232.0/255 ,alpha: 1),
    UIColor.init(red: 254.0/255 ,green: 87.0/255 ,blue: 61.0/255 ,alpha: 1),
    UIColor.init(red: 135.0/255 ,green: 141.0/255 ,blue: 163.0/255 ,alpha: 1),
    UIColor.init(red: 184.0/255 ,green: 198.0/255 ,blue: 221.0/255 ,alpha: 1),
    UIColor.init(red: 221.0/255 ,green: 218.0/255 ,blue: 221.0/255 ,alpha: 1),
    
    UIColor.init(red: 246.0/255 ,green: 133.0/255 ,blue: 129.0/255 ,alpha: 1),
    UIColor.init(red: 125.0/255 ,green: 255.0/255 ,blue: 192.0/255 ,alpha: 1),
    UIColor.init(red: 12.0/255 ,green: 150.0/255 ,blue: 116.0/255 ,alpha: 1),
    UIColor.init(red: 209.0/255 ,green: 27.0/255 ,blue: 95.0/255 ,alpha: 1),
    UIColor.init(red: 252.0/255 ,green: 173.0/255 ,blue: 50.0/255 ,alpha: 1),
    UIColor.init(red: 255.0/255 ,green: 255.0/255 ,blue: 160.0/255 ,alpha: 1),
    UIColor.init(red: 255.0/255 ,green: 222.0/255 ,blue: 150.0/255 ,alpha: 1),
    UIColor.init(red: 255.0/255 ,green: 185.0/255 ,blue: 150.0/255 ,alpha: 1),
    
    UIColor.init(red: 212.0/255 ,green: 212.0/255 ,blue: 212.0/255 ,alpha: 1),
    UIColor.init(red: 104.0/255 ,green: 219.0/255 ,blue: 220.0/255 ,alpha: 1),
    UIColor.init(red: 84.0/255 ,green: 158.0/255 ,blue: 215.0/255 ,alpha: 1),
    UIColor.init(red: 209.0/255 ,green: 178.0/255 ,blue: 224.0/255 ,alpha: 1),
    UIColor.init(red: 252.0/255 ,green: 185.0/255 ,blue: 197.0/255 ,alpha: 1),
    UIColor.init(red: 173.0/255 ,green: 196.0/255 ,blue: 170.0/255 ,alpha: 1),
    UIColor.init(red: 231.0/255 ,green: 250.0/255 ,blue: 165.0/255 ,alpha: 1),
    UIColor.init(red: 195.0/255 ,green: 214.0/255 ,blue: 128.0/255 ,alpha: 1),
    
    UIColor.init(red: 4.0/255 ,green: 128.0/255 ,blue: 255.0/255 ,alpha: 1),
    UIColor.init(red: 0.0/255 ,green: 252.0/255 ,blue: 236.0/255 ,alpha: 1),
    UIColor.init(red: 16.0/255 ,green: 169.0/255 ,blue: 169.0/255 ,alpha: 1),
    UIColor.init(red: 1.0/255 ,green: 83.0/255 ,blue: 91.0/255 ,alpha: 1),
    UIColor.init(red: 255.0/255 ,green: 194.0/255 ,blue: 78.0/255 ,alpha: 1),
    UIColor.init(red: 239.0/255 ,green: 65.0/255 ,blue: 2.0/255 ,alpha: 1),
    UIColor.init(red: 0.0/255 ,green: 66.0/255 ,blue: 189.0/255 ,alpha: 1),
    UIColor.init(red: 2.0/255 ,green: 43.0/255 ,blue: 144.0/255 ,alpha: 1),
    
    UIColor.init(red: 255.0/255 ,green: 247.0/255 ,blue: 243.0/255 ,alpha: 1),
    UIColor.init(red: 254.0/255 ,green: 224.0/255 ,blue: 221.0/255 ,alpha: 1),
    UIColor.init(red: 253.0/255 ,green: 197.0/255 ,blue: 191.0/255 ,alpha: 1),
    UIColor.init(red: 252.0/255 ,green: 158.0/255 ,blue: 181.0/255 ,alpha: 1),
    UIColor.init(red: 249.0/255 ,green: 101.0/255 ,blue: 161.0/255 ,alpha: 1),
    UIColor.init(red: 223.0/255 ,green: 45.0/255 ,blue: 152.0/255 ,alpha: 1),
    UIColor.init(red: 176.0/255 ,green: 33.0/255 ,blue: 127.0/255 ,alpha: 1),
    UIColor.init(red: 123.0/255 ,green: 25.0/255 ,blue: 120.0/255 ,alpha: 1),
    
    UIColor.init(red: 36.0/255 ,green: 174.0/255 ,blue: 104.0/255 ,alpha: 1),
    UIColor.init(red: 236.0/255 ,green: 208.0/255 ,blue: 120.0/255 ,alpha: 1),
    UIColor.init(red: 217.0/255 ,green: 91.0/255 ,blue: 67.0/255 ,alpha: 1),
    UIColor.init(red: 192.0/255 ,green: 41.0/255 ,blue: 66.0/255 ,alpha: 1),
    UIColor.init(red: 84.0/255 ,green: 36.0/255 ,blue: 55.0/255 ,alpha: 1),
    UIColor.init(red: 83.0/255 ,green: 119.0/255 ,blue: 122.0/255 ,alpha: 1),
    UIColor.init(red: 12.0/255 ,green: 91.0/255 ,blue: 99.0/255 ,alpha: 1),
    UIColor.init(red: 41.0/255 ,green: 181.0/255 ,blue: 195.0/255 ,alpha: 1),
    
    UIColor.init(red: 217.0/255 ,green: 223.0/255 ,blue: 233.0/255 ,alpha: 1),
    UIColor.init(red: 80.0/255 ,green: 51.0/255 ,blue: 115.0/255 ,alpha: 1),
    UIColor.init(red: 249.0/255 ,green: 217.0/255 ,blue: 70.0/255 ,alpha: 1),
    UIColor.init(red: 252.0/255 ,green: 159.0/255 ,blue: 14.0/255 ,alpha: 1),
    UIColor.init(red: 112.0/255 ,green: 133.0/255 ,blue: 198.0/255 ,alpha: 1),
    UIColor.init(red: 102.0/255 ,green: 117.0/255 ,blue: 180.0/255 ,alpha: 1),
    UIColor.init(red: 96.0/255 ,green: 79.0/255 ,blue: 225.0/255 ,alpha: 1),
    UIColor.init(red: 120.0/255 ,green: 60.0/255 ,blue: 192.0/255 ,alpha: 1),
    
    UIColor.init(red: 254.0/255 ,green: 176.0/255 ,blue: 255.0/255 ,alpha: 1),
    UIColor.init(red: 205.0/255 ,green: 138.0/255 ,blue: 227.0/255 ,alpha: 1),
    UIColor.init(red: 183.0/255 ,green: 37.0/255 ,blue: 255.0/255 ,alpha: 1),
    UIColor.init(red: 107.0/255 ,green: 1.0/255 ,blue: 201.0/255 ,alpha: 1),
    UIColor.init(red: 248.0/255 ,green: 115.0/255 ,blue: 238.0/255 ,alpha: 1),
    UIColor.init(red: 228.0/255 ,green: 96.0/255 ,blue: 152.0/255 ,alpha: 1),
    UIColor.init(red: 168.0/255 ,green: 10.0/255 ,blue: 191.0/255 ,alpha: 1),
    UIColor.init(red: 157.0/255 ,green: 16.0/255 ,blue: 114.0/255 ,alpha: 1),
    
    UIColor.init(red: 189.0/255 ,green: 16.0/255 ,blue: 224.0/255 ,alpha: 1),
    UIColor.init(red: 74.0/255 ,green: 144.0/255 ,blue: 226.0/255 ,alpha: 1),
    UIColor.init(red: 80.0/255 ,green: 227.0/255 ,blue: 194.0/255 ,alpha: 1),
    UIColor.init(red: 184.0/255 ,green: 233.0/255 ,blue: 134.0/255 ,alpha: 1),
    UIColor.init(red: 97.0/255 ,green: 248.0/255 ,blue: 72.0/255 ,alpha: 1),
    UIColor.init(red: 255.0/255 ,green: 242.0/255 ,blue: 0.0/255 ,alpha: 1),
    UIColor.init(red: 255.0/255 ,green: 169.0/255 ,blue: 0.0/255 ,alpha: 1),
    UIColor.init(red: 255.0/255 ,green: 112.0/255 ,blue: 0.0/255 ,alpha: 1),
    
    UIColor.init(red: 247.0/255 ,green: 104.0/255 ,blue: 52.0/255 ,alpha: 1),
    UIColor.init(red: 240.0/255 ,green: 94.0/255 ,blue: 87.0/255 ,alpha: 1),
    UIColor.init(red: 72.0/255 ,green: 54.0/255 ,blue: 32.0/255 ,alpha: 1),
    UIColor.init(red: 54.0/255 ,green: 54.0/255 ,blue: 54.0/255 ,alpha: 1),
    UIColor.init(red: 131.0/255 ,green: 104.0/255 ,blue: 59.0/255 ,alpha: 1),
    UIColor.init(red: 166.0/255 ,green: 143.0/255 ,blue: 89.0/255 ,alpha: 1),
    UIColor.init(red: 132.0/255 ,green: 191.0/255 ,blue: 23.0/255 ,alpha: 1),
    UIColor.init(red: 184.0/255 ,green: 190.0/255 ,blue: 28.0/255 ,alpha: 1),
    
    UIColor.init(red: 133.0/255 ,green: 127.0/255 ,blue: 129.0/255 ,alpha: 1),
    UIColor.init(red: 144.0/255 ,green: 186.0/255 ,blue: 109.0/255 ,alpha: 1),
    UIColor.init(red: 112.0/255 ,green: 168.0/255 ,blue: 255.0/255 ,alpha: 1),
    UIColor.init(red: 140.0/255 ,green: 88.0/255 ,blue: 173.0/255 ,alpha: 1),
    UIColor.init(red: 253.0/255 ,green: 206.0/255 ,blue: 65.0/255 ,alpha: 1),
    UIColor.init(red: 254.0/255 ,green: 148.0/255 ,blue: 88.0/255 ,alpha: 1),
    UIColor.init(red: 235.0/255 ,green: 96.0/255 ,blue: 80.0/255 ,alpha: 1),
    UIColor.init(red: 242.0/255 ,green: 152.0/255 ,blue: 187.0/255 ,alpha: 1),
    UIColor.init(red: 243.0/255 ,green: 227.0/255 ,blue: 233.0/255 ,alpha: 1),
    UIColor.init(red: 233.0/255 ,green: 39.0/255 ,blue: 52.0/255 ,alpha: 1),
    UIColor.init(red: 243.0/255 ,green: 163.0/255 ,blue: 179.0/255 ,alpha: 1),
    UIColor.init(red: 228.0/255 ,green: 57.0/255 ,blue: 74.0/255 ,alpha: 1),
    UIColor.init(red: 255.0/255 ,green: 111.0/255 ,blue: 140.0/255 ,alpha: 1),
    UIColor.init(red: 230.0/255 ,green: 86.0/255 ,blue: 98.0/255 ,alpha: 1),
    UIColor.init(red: 178.0/255 ,green: 132.0/255 ,blue: 80.0/255 ,alpha: 1),
    UIColor.init(red: 214.0/255 ,green: 172.0/255 ,blue: 125.0/255 ,alpha: 1),
    
    UIColor.init(red: 255.0/255 ,green: 173.0/255 ,blue: 173.0/255 ,alpha: 1),
    UIColor.init(red: 255.0/255 ,green: 99.0/255 ,blue: 153.0/255 ,alpha: 1),
    UIColor.init(red: 226.0/255 ,green: 97.0/255 ,blue: 97.0/255 ,alpha: 1),
    UIColor.init(red: 224.0/255 ,green: 30.0/255 ,blue: 89.0/255 ,alpha: 1),
    UIColor.init(red: 248.0/255 ,green: 28.0/255 ,blue: 81.0/255 ,alpha: 1),
    UIColor.init(red: 255.0/255 ,green: 0.0/255 ,blue: 0.0/255 ,alpha: 1),
    UIColor.init(red: 220.0/255 ,green: 0.0/255 ,blue: 63.0/255 ,alpha: 1),
    UIColor.init(red: 189.0/255 ,green: 45.0/255 ,blue: 45.0/255 ,alpha: 1),
    
    UIColor.init(red: 38.0/255 ,green: 40.0/255 ,blue: 75.0/255 ,alpha: 1),
    UIColor.init(red: 0.0/255 ,green: 84.0/255 ,blue: 91.0/255 ,alpha: 1),
    UIColor.init(red: 0.0/255 ,green: 196.0/255 ,blue: 129.0/255 ,alpha: 1),
    UIColor.init(red: 169.0/255 ,green: 219.0/255 ,blue: 90.0/255 ,alpha: 1),
    UIColor.init(red: 252.0/255 ,green: 192.0/255 ,blue: 53.0/255 ,alpha: 1),
    UIColor.init(red: 241.0/255 ,green: 106.0/255 ,blue: 37.0/255 ,alpha: 1),
    UIColor.init(red: 240.0/255 ,green: 37.0/255 ,blue: 64.0/255 ,alpha: 1),
    UIColor.init(red: 163.0/255 ,green: 39.0/255 ,blue: 95.0/255 ,alpha: 1),
    
    UIColor.init(red: 224.0/255 ,green: 255.0/255 ,blue: 179.0/255 ,alpha: 1),
    UIColor.init(red: 0.0/255 ,green: 191.0/255 ,blue: 191.0/255 ,alpha: 1),
    UIColor.init(red: 49.0/255 ,green: 121.0/255 ,blue: 125.0/255 ,alpha: 1),
    UIColor.init(red: 42.0/255 ,green: 47.0/255 ,blue: 54.0/255 ,alpha: 1),
    UIColor.init(red: 252.0/255 ,green: 189.0/255 ,blue: 124.0/255 ,alpha: 1),
    UIColor.init(red: 240.0/255 ,green: 153.0/255 ,blue: 101.0/255 ,alpha: 1),
    UIColor.init(red: 74.0/255 ,green: 186.0/255 ,blue: 138.0/255 ,alpha: 1),
    UIColor.init(red: 66.0/255 ,green: 14.0/255 ,blue: 59.0/255 ,alpha: 1),
    
    UIColor.init(red: 113.0/255 ,green: 80.0/255 ,blue: 49.0/255 ,alpha: 1),
    UIColor.init(red: 254.0/255 ,green: 235.0/255 ,blue: 221.0/255 ,alpha: 1),
    UIColor.init(red: 248.0/255 ,green: 215.0/255 ,blue: 196.0/255 ,alpha: 1),
    UIColor.init(red: 245.0/255 ,green: 199.0/255 ,blue: 165.0/255 ,alpha: 1),
    UIColor.init(red: 234.0/255 ,green: 177.0/255 ,blue: 134.0/255 ,alpha: 1),
    UIColor.init(red: 224.0/255 ,green: 172.0/255 ,blue: 125.0/255 ,alpha: 1),
    UIColor.init(red: 203.0/255 ,green: 140.0/255 ,blue: 86.0/255 ,alpha: 1),
    UIColor.init(red: 132.0/255 ,green: 84.0/255 ,blue: 55.0/255 ,alpha: 1),
    
    UIColor.init(red: 117.0/255 ,green: 149.0/255 ,blue: 191.0/255 ,alpha: 1),
    UIColor.init(red: 156.0/255 ,green: 188.0/255 ,blue: 217.0/255 ,alpha: 1),
    UIColor.init(red: 210.0/255 ,green: 169.0/255 ,blue: 125.0/255 ,alpha: 1),
    UIColor.init(red: 255.0/255 ,green: 170.0/255 ,blue: 92.0/255 ,alpha: 1),
    UIColor.init(red: 218.0/255 ,green: 114.0/255 ,blue: 126.0/255 ,alpha: 1),
    UIColor.init(red: 172.0/255 ,green: 108.0/255 ,blue: 130.0/255 ,alpha: 1),
    UIColor.init(red: 104.0/255 ,green: 92.0/255 ,blue: 121.0/255 ,alpha: 1),
    UIColor.init(red: 69.0/255 ,green: 92.0/255 ,blue: 123.0/255 ,alpha: 1),
    
    UIColor.init(red: 232.0/255 ,green: 184.0/255 ,blue: 26.0/255 ,alpha: 1),
    UIColor.init(red: 255.0/255 ,green: 162.0/255 ,blue: 0.0/255 ,alpha: 1),
    UIColor.init(red: 219.0/255 ,green: 52.0/255 ,blue: 64.0/255 ,alpha: 1),
    UIColor.init(red: 152.0/255 ,green: 35.0/255 ,blue: 149.0/255 ,alpha: 1),
    UIColor.init(red: 1.0/255 ,green: 135.0/255 ,blue: 203.0/255 ,alpha: 1),
    UIColor.init(red: 40.0/255 ,green: 171.0/255 ,blue: 227.0/255 ,alpha: 1),
    UIColor.init(red: 37.0/255 ,green: 168.0/255 ,blue: 172.0/255 ,alpha: 1),
    UIColor.init(red: 32.0/255 ,green: 218.0/255 ,blue: 155.0/255 ,alpha: 1),
    
    UIColor.init(red: 128.0/255 ,green: 40.0/255 ,blue: 41.0/255 ,alpha: 1),
    UIColor.init(red: 32.0/255 ,green: 177.0/255 ,blue: 255.0/255 ,alpha: 1),
    UIColor.init(red: 120.0/255 ,green: 163.0/255 ,blue: 6.0/255 ,alpha: 1),
    UIColor.init(red: 84.0/255 ,green: 111.0/255 ,blue: 9.0/255 ,alpha: 1),
    UIColor.init(red: 194.0/255 ,green: 255.0/255 ,blue: 10.0/255 ,alpha: 1),
    UIColor.init(red: 108.0/255 ,green: 85.0/255 ,blue: 29.0/255 ,alpha: 1),
    UIColor.init(red: 254.0/255 ,green: 197.0/255 ,blue: 58.0/255 ,alpha: 1),
    UIColor.init(red: 253.0/255 ,green: 159.0/255 ,blue: 9.0/255 ,alpha: 1),
    
    UIColor.init(red: 255.0/255 ,green: 64.0/255 ,blue: 132.0/255 ,alpha: 1),
    UIColor.init(red: 246.0/255 ,green: 51.0/255 ,blue: 39.0/255 ,alpha: 1),
    UIColor.init(red: 245.0/255 ,green: 157.0/255 ,blue: 33.0/255 ,alpha: 1),
    UIColor.init(red: 255.0/255 ,green: 225.0/255 ,blue: 0.0/255 ,alpha: 1),
    UIColor.init(red: 39.0/255 ,green: 179.0/255 ,blue: 32.0/255 ,alpha: 1),
    UIColor.init(red: 56.0/255 ,green: 197.0/255 ,blue: 234.0/255 ,alpha: 1),
    UIColor.init(red: 47.0/255 ,green: 129.0/255 ,blue: 222.0/255 ,alpha: 1),
    UIColor.init(red: 113.0/255 ,green: 47.0/255 ,blue: 222.0/255 ,alpha: 1),
    
    UIColor.init(red: 105.0/255 ,green: 210.0/255 ,blue: 231.0/255 ,alpha: 1),
    UIColor.init(red: 161.0/255 ,green: 215.0/255 ,blue: 217.0/255 ,alpha: 1),
    UIColor.init(red: 168.0/255 ,green: 219.0/255 ,blue: 220.0/255 ,alpha: 1),
    UIColor.init(red: 191.0/255 ,green: 225.0/255 ,blue: 191.0/255 ,alpha: 1),
    UIColor.init(red: 224.0/255 ,green: 228.0/255 ,blue: 204.0/255 ,alpha: 1),
    UIColor.init(red: 253.0/255 ,green: 208.0/255 ,blue: 89.0/255 ,alpha: 1),
    UIColor.init(red: 244.0/255 ,green: 134.0/255 ,blue: 49.0/255 ,alpha: 1),
    UIColor.init(red: 249.0/255 ,green: 105.0/255 ,blue: 0.0/255 ,alpha: 1),
    
    UIColor.init(red: 200.0/255 ,green: 225.0/255 ,blue: 141.0/255 ,alpha: 1),
    UIColor.init(red: 175.0/255 ,green: 96.0/255 ,blue: 142.0/255 ,alpha: 1),
    UIColor.init(red: 211.0/255 ,green: 132.0/255 ,blue: 175.0/255 ,alpha: 1),
    UIColor.init(red: 255.0/255 ,green: 169.0/255 ,blue: 98.0/255 ,alpha: 1),
    UIColor.init(red: 255.0/255 ,green: 222.0/255 ,blue: 120.0/255 ,alpha: 1),
    UIColor.init(red: 206.0/255 ,green: 201.0/255 ,blue: 186.0/255 ,alpha: 1),
    UIColor.init(red: 127.0/255 ,green: 127.0/255 ,blue: 127.0/255 ,alpha: 1),
    UIColor.init(red: 227.0/255 ,green: 243.0/255 ,blue: 190.0/255 ,alpha: 1),
    UIColor.init(red: 226.0/255 ,green: 216.0/255 ,blue: 147.0/255 ,alpha:1),
    UIColor.init(red: 167.0/255 ,green: 158.0/255 ,blue: 101.0/255 ,alpha:1),
    UIColor.init(red: 115.0/255 ,green: 175.0/255 ,blue: 183.0/255 ,alpha:1),
    UIColor.init(red: 96.0/255 ,green: 157.0/255 ,blue: 160.0/255 ,alpha:1),
    UIColor.init(red: 166.0/255 ,green: 133.0/255 ,blue: 114.0/255 ,alpha:1),
    UIColor.init(red: 115.0/255 ,green: 80.0/255 ,blue: 60.0/255 ,alpha:1),
    UIColor.init(red: 89.0/255 ,green: 30.0/255 ,blue: 34.0/255 ,alpha:1),
    UIColor.init(red: 44.0/255 ,green: 35.0/255 ,blue: 2.0/255 ,alpha:1),
    
    UIColor.init(red: 215.0/255 ,green: 156.0/255 ,blue: 140.0/255 ,alpha:1),
    UIColor.init(red: 239.0/255 ,green: 153.0/255 ,blue: 80.0/255 ,alpha:1),
    UIColor.init(red: 241.0/255 ,green: 125.0/255 ,blue: 128.0/255 ,alpha:1),
    UIColor.init(red: 116.0/255 ,green: 116.0/255 ,blue: 150.0/255 ,alpha:1),
    UIColor.init(red: 109.0/255 ,green: 134.0/255 ,blue: 113.0/255 ,alpha:1),
    UIColor.init(red: 105.0/255 ,green: 168.0/255 ,blue: 173.0/255 ,alpha:1),
    UIColor.init(red: 40.0/255 ,green: 189.0/255 ,blue: 155.0/255 ,alpha:1),
    UIColor.init(red: 146.0/255 ,green: 219.0/255 ,blue: 223.0/255 ,alpha:1),
    
    UIColor.init(red: 31.0/255 ,green: 49.0/255 ,blue: 46.0/255 ,alpha:1),
    UIColor.init(red: 253.0/255 ,green: 145.0/255 ,blue: 24.0/255 ,alpha:1),
    UIColor.init(red: 255.0/255 ,green: 174.0/255 ,blue: 34.0/255 ,alpha:1),
    UIColor.init(red: 255.0/255 ,green: 200.0/255 ,blue: 0.0/255 ,alpha:1),
    UIColor.init(red: 247.0/255 ,green: 232.0/255 ,blue: 142.0/255 ,alpha:1),
    UIColor.init(red: 0.0/255 ,green: 121.0/255 ,blue: 102.0/255 ,alpha:1),
    UIColor.init(red: 0.0/255 ,green: 153.0/255 ,blue: 121.0/255 ,alpha:1),
    UIColor.init(red: 58.0/255 ,green: 74.0/255 ,blue: 71.0/255 ,alpha:1),
    
    UIColor.init(red: 60.0/255 ,green: 46.0/255 ,blue: 40.0/255 ,alpha:1),
    UIColor.init(red: 120.0/255 ,green: 92.0/255 ,blue: 80.0/255 ,alpha:1),
    UIColor.init(red: 150.0/255 ,green: 114.0/255 ,blue: 100.0/255 ,alpha:1),
    UIColor.init(red: 180.0/255 ,green: 138.0/255 ,blue: 120.0/255 ,alpha:1),
    UIColor.init(red: 210.0/255 ,green: 161.0/255 ,blue: 140.0/255 ,alpha:1),
    UIColor.init(red: 240.0/255 ,green: 184.0/255 ,blue: 160.0/255 ,alpha:1),
    UIColor.init(red: 255.0/255 ,green: 206.0/255 ,blue: 180.0/255 ,alpha:1),
    UIColor.init(red: 255.0/255 ,green: 229.0/255 ,blue: 200.0/255 ,alpha:1),
    
    UIColor.init(red: 191.0/255 ,green: 240.0/255 ,blue: 115.0/255 ,alpha:1),
    UIColor.init(red: 130.0/255 ,green: 170.0/255 ,blue: 48.0/255 ,alpha:1),
    UIColor.init(red: 13.0/255 ,green: 201.0/255 ,blue: 248.0/255 ,alpha:1),
    UIColor.init(red: 77.0/255 ,green: 102.0/255 ,blue: 132.0/255 ,alpha:1),
    UIColor.init(red: 127.0/255 ,green: 127.0/255 ,blue: 127.0/255 ,alpha:1),
    UIColor.init(red: 61.0/255 ,green: 61.0/255 ,blue: 61.0/255 ,alpha:1),
    UIColor.init(red: 239.0/255 ,green: 91.0/255 ,blue: 71.0/255 ,alpha:1),
    UIColor.init(red: 231.0/255 ,green: 71.0/255 ,blue: 1.0/255 ,alpha:1),
    
    UIColor.init(red: 228.0/255 ,green: 101.0/255 ,blue: 89.0/255 ,alpha:1),
    UIColor.init(red: 210.0/255 ,green: 235.0/255 ,blue: 230.0/255 ,alpha:1),
    UIColor.init(red: 125.0/255 ,green: 196.0/255 ,blue: 196.0/255 ,alpha:1),
    UIColor.init(red: 80.0/255 ,green: 167.0/255 ,blue: 180.0/255 ,alpha:1),
    UIColor.init(red: 89.0/255 ,green: 80.0/255 ,blue: 110.0/255 ,alpha:1),
    UIColor.init(red: 198.0/255 ,green: 201.0/255 ,blue: 160.0/255 ,alpha:1),
    UIColor.init(red: 110.0/255 ,green: 92.0/255 ,blue: 80.0/255 ,alpha:1),
    UIColor.init(red: 228.0/255 ,green: 135.0/255 ,blue: 89.0/255 ,alpha:1),
    
    UIColor.init(red: 224.0/255 ,green: 195.0/255 ,blue: 120.0/255 ,alpha:1),
    UIColor.init(red: 192.0/255 ,green: 130.0/255 ,blue: 32.0/255 ,alpha:1),
    UIColor.init(red: 141.0/255 ,green: 81.0/255 ,blue: 0.0/255 ,alpha:1),
    UIColor.init(red: 85.0/255 ,green: 48.0/255 ,blue: 0.0/255 ,alpha:1),
    UIColor.init(red: 203.0/255 ,green: 234.0/255 ,blue: 198.0/255 ,alpha:1),
    UIColor.init(red: 149.0/255 ,green: 206.0/255 ,blue: 125.0/255 ,alpha:1),
    UIColor.init(red: 60.0/255 ,green: 151.0/255 ,blue: 47.0/255 ,alpha:1),
    UIColor.init(red: 0.0/255 ,green: 102.0/255 ,blue: 4.0/255 ,alpha:1),
    
    UIColor.init(red: 254.0/255 ,green: 213.0/255 ,blue: 154.0/255 ,alpha:1),
    UIColor.init(red: 255.0/255 ,green: 188.0/255 ,blue: 128.0/255 ,alpha:1),
    UIColor.init(red: 241.0/255 ,green: 100.0/255 ,blue: 65.0/255 ,alpha:1),
    UIColor.init(red: 254.0/255 ,green: 141.0/255 ,blue: 82.0/255 ,alpha:1),
    UIColor.init(red: 214.0/255 ,green: 199.0/255 ,blue: 91.0/255 ,alpha:1),
    UIColor.init(red: 157.0/255 ,green: 157.0/255 ,blue: 126.0/255 ,alpha:1),
    UIColor.init(red: 181.0/255 ,green: 0.0/255 ,blue: 0.0/255 ,alpha:1),
    UIColor.init(red: 128.0/255 ,green: 0.0/255 ,blue: 0.0/255 ,alpha:1),
    
    UIColor.init(red: 241.0/255 ,green: 241.0/255 ,blue: 241.0/255 ,alpha:1),
    UIColor.init(red: 195.0/255 ,green: 202.0/255 ,blue: 212.0/255 ,alpha:1),
    UIColor.init(red: 124.0/255 ,green: 191.0/255 ,blue: 208.0/255 ,alpha:1),
    UIColor.init(red: 15.0/255 ,green: 124.0/255 ,blue: 127.0/255 ,alpha:1),
    UIColor.init(red: 180.0/255 ,green: 137.0/255 ,blue: 84.0/255 ,alpha:1),
    UIColor.init(red: 232.0/255 ,green: 13.0/255 ,blue: 11.0/255 ,alpha:1),
    UIColor.init(red: 152.0/255 ,green: 1.0/255 ,blue: 6.0/255 ,alpha:1),
    UIColor.init(red: 81.0/255 ,green: 158.0/255 ,blue: 2.0/255 ,alpha:1),
    
    UIColor.init(red: 244.0/255 ,green: 255.0/255 ,blue: 173.0/255 ,alpha:1),
    UIColor.init(red: 248.0/255 ,green: 255.0/255 ,blue: 84.0/255 ,alpha:1),
    UIColor.init(red: 255.0/255 ,green: 192.0/255 ,blue: 0.0/255 ,alpha:1),
    UIColor.init(red: 254.0/255 ,green: 242.0/255 ,blue: 155.0/255 ,alpha:1),
    UIColor.init(red: 255.0/255 ,green: 242.0/255 ,blue: 80.0/255 ,alpha:1),
    UIColor.init(red: 248.0/255 ,green: 231.0/255 ,blue: 28.0/255 ,alpha:1),
    UIColor.init(red: 206.0/255 ,green: 218.0/255 ,blue: 71.0/255 ,alpha:1),
    UIColor.init(red: 218.0/255 ,green: 202.0/255 ,blue: 0.0/255 ,alpha:1)
    
]
    
    
    static var TEXT_COLORS : [UIColor] = [
        
        UIColor.init(red: 0.0, green: 0.0, blue: 0.0, alpha: 1),
        UIColor.init(red: 1.0, green: 1.0, blue: 1.0, alpha: 1),
        UIColor.init(red: 0.75, green: 0.75, blue: 1.0, alpha: 1),
        UIColor.init(red: 0.75, green: 0.875, blue: 1.0, alpha: 1),
        UIColor.init(red: 0.75, green: 1.0, blue: 0.875, alpha: 1),
        UIColor.init(red: 1.0, green: 0.75, blue: 0.75, alpha: 1),
        UIColor.init(red: 1.0, green: 1.0, blue: 0.25, alpha: 1),
        UIColor.init(red: 1.0, green: 0.0, blue: 0.0, alpha: 1),
        UIColor.init(red: 0.62, green: 0.62, blue: 0.62, alpha: 1),
        UIColor.init(red: 0.42, green: 0.42, blue: 0.42, alpha: 1),
        UIColor.init(red: 0.875, green: 0.875, blue: 0.875, alpha: 1),
        UIColor.init(red: 0.75, green: 0.75, blue: 0.75, alpha: 1),
        
        UIColor.init(red: 0.5, green: 0.5, blue: 0.5, alpha: 1),
        UIColor.init(red: 0.36, green: 0.36, blue: 0.36, alpha: 1),
        UIColor.init(red: 0.31, green: 0.31, blue: 0.31, alpha: 1),
        UIColor.init(red: 0.25, green: 0.25, blue: 0.25, alpha: 1),
        UIColor.init(red: 0.19, green: 0.19, blue: 0.19, alpha: 1),
        UIColor.init(red: 0.12, green: 0.12, blue: 0.12, alpha: 1),
        UIColor.init(red: 0.75, green: 1.0, blue: 1.0, alpha: 1),
        UIColor.init(red: 0.75, green: 1.0, blue: 0.75, alpha: 1),
        UIColor.init(red: 0.875, green: 1.0, blue: 0.75, alpha: 1),
        UIColor.init(red: 1.0, green: 1.0, blue: 0.75, alpha: 1),
        UIColor.init(red: 1.0, green: 0.875, blue: 0.75, alpha: 1),
        UIColor.init(red: 1.0, green: 0.75, blue: 0.875, alpha: 1),
        
        UIColor.init(red: 1.0, green: 0.75, blue: 1.0, alpha: 1),
        UIColor.init(red: 0.875, green: 0.75, blue: 1.0, alpha: 1),
        UIColor.init(red: 0.5, green: 0.5, blue: 1.0, alpha: 1),
        UIColor.init(red: 0.5, green: 0.75, blue: 1.0, alpha: 1),
        UIColor.init(red: 0.5, green: 1.0, blue: 1.0, alpha: 1),
        UIColor.init(red: 0.75, green: 1.0, blue: 0.75, alpha: 1),
        UIColor.init(red: 0.5, green: 1.0, blue: 0.5, alpha: 1),
        UIColor.init(red: 0.75, green: 1.0, blue: 0.5, alpha: 1),
        UIColor.init(red: 1.0, green: 1.0, blue: 0.5, alpha: 1),
        UIColor.init(red: 1.0, green: 0.75, blue: 0.5, alpha: 1),
        UIColor.init(red: 1.0, green: 0.5, blue: 0.5, alpha: 1),
        UIColor.init(red: 1.0, green: 0.5, blue: 0.75, alpha: 1),
        
        UIColor.init(red: 1.0, green: 0.5, blue: 1.0, alpha: 1),
        UIColor.init(red: 0.75, green: 0.5, blue: 1.0, alpha: 1),
        UIColor.init(red: 0.25, green: 0.25, blue: 1.0, alpha: 1),
        UIColor.init(red: 0.25, green: 0.625, blue: 1.0, alpha: 1),
        UIColor.init(red: 0.25, green: 1.0, blue: 1.0, alpha: 1),
        UIColor.init(red: 0.25, green: 1.0, blue: 0.625, alpha: 1),
        UIColor.init(red: 0.25, green: 1.0, blue: 0.25, alpha: 1),
        UIColor.init(red: 0.625, green: 1.0, blue: 0.25, alpha: 1),
        UIColor.init(red: 1.0, green: 0.625, blue: 0.25, alpha: 1),
        UIColor.init(red: 1.0, green: 0.25, blue: 0.25, alpha: 1),
        UIColor.init(red: 1.0, green: 0.25, blue: 0.625, alpha: 1),
        UIColor.init(red: 1.0, green: 0.25, blue: 1.0, alpha: 1),
        
        UIColor.init(red: 0.625, green: 0.25, blue: 1.0, alpha: 1),
        UIColor.init(red: 0.0, green: 0.0, blue: 1.0, alpha: 1),
        UIColor.init(red: 0.0, green: 0.5, blue: 1.0, alpha: 1),
        UIColor.init(red: 0.0, green: 1.0, blue: 1.0, alpha: 1),
        UIColor.init(red: 0.0, green: 1.0, blue: 0.5, alpha: 1),
        UIColor.init(red: 0.0, green: 1.0, blue: 0.0, alpha: 1),
        UIColor.init(red: 0.5, green: 1.0, blue: 0.0, alpha: 1),
        UIColor.init(red: 1.0, green: 1.0, blue: 0.0, alpha: 1),
        UIColor.init(red: 1.0, green: 0.5, blue: 0.0, alpha: 1),
        UIColor.init(red: 1.0, green: 0.0, blue: 0.5, alpha: 1),
        UIColor.init(red: 1.0, green: 0.0, blue: 1.0, alpha: 1),
        UIColor.init(red: 0.5, green: 0.0, blue: 1.0, alpha: 1),
        
        UIColor.init(red: 0.0, green: 0.0, blue: 0.75, alpha: 1),
        UIColor.init(red: 0.0, green: 0.375, blue: 0.75, alpha: 1),
        UIColor.init(red: 0.0, green: 0.75, blue: 0.75, alpha: 1),
        UIColor.init(red: 0.0, green: 0.75, blue: 0.375, alpha: 1),
        UIColor.init(red: 0.0, green: 0.75, blue: 0.0, alpha: 1),
        UIColor.init(red: 0.375, green: 0.75, blue: 0.0, alpha: 1),
        UIColor.init(red: 0.75, green: 0.75, blue: 0.0, alpha: 1),
        UIColor.init(red: 0.75, green: 0.375, blue: 0.0, alpha: 1),
        UIColor.init(red: 0.75, green: 0.0, blue: 0.0, alpha: 1),
        UIColor.init(red: 0.75, green: 0.0, blue: 0.375, alpha: 1),
        UIColor.init(red: 0.75, green: 0.0, blue: 0.75, alpha: 1),
        UIColor.init(red: 0.375, green: 0.0, blue: 0.75, alpha: 1),
        
        UIColor.init(red: 0.0, green: 0.0, blue: 0.5, alpha: 1),
        UIColor.init(red: 0.0, green: 0.25, blue: 0.5, alpha: 1),
        UIColor.init(red: 0.0, green: 0.5, blue: 0.5, alpha: 1),
        UIColor.init(red: 0.0, green: 0.5, blue: 0.25, alpha: 1),
        UIColor.init(red: 0.0, green: 0.5, blue: 0.0, alpha: 1),
        UIColor.init(red: 0.25, green: 0.5, blue: 0.0, alpha: 1),
        UIColor.init(red: 0.5, green: 0.5, blue: 0.0, alpha: 1),
        UIColor.init(red: 0.5, green: 0.25, blue: 0.0, alpha: 1),
        UIColor.init(red: 0.5, green: 0.0, blue: 0.0, alpha: 1),
        UIColor.init(red: 0.5, green: 0.0, blue: 0.25, alpha: 1),
        UIColor.init(red: 0.5, green: 0.0, blue: 5.0, alpha: 1),
        UIColor.init(red: 0.25, green: 0.0, blue: 5.0, alpha: 1),
        
        UIColor.init(red: 0.0, green: 0.0, blue: 0.25, alpha: 1),
        UIColor.init(red: 0.0, green: 0.125, blue: 0.25, alpha: 1),
        UIColor.init(red: 0.0, green: 0.25, blue: 0.25, alpha: 1),
        UIColor.init(red: 0.0, green: 0.25, blue: 0.125, alpha: 1),
        UIColor.init(red: 0.0, green: 0.25, blue: 0.0, alpha: 1),
        UIColor.init(red: 0.125, green: 0.25, blue: 0.0, alpha: 1),
        UIColor.init(red: 0.25, green: 0.25, blue: 0.0, alpha: 1),
        UIColor.init(red: 0.25, green: 0.125, blue: 0.0, alpha: 1),
        UIColor.init(red: 0.25, green: 0.0, blue: 0.0, alpha: 1),
        UIColor.init(red: 0.25, green: 0.0, blue: 0.125, alpha: 1),
        UIColor.init(red: 0.25, green: 0.0, blue: 0.25, alpha: 1),
        UIColor.init(red: 0.125, green: 0.0, blue: 0.25, alpha: 1),
        
        
        
    ]
    
    
    
    static var TEXT_BACKGROUND_COLORS : [UIColor] = [
        UIColor.clear,
        UIColor.init(red: 0.0, green: 0.0, blue: 0.0, alpha: 1),
        UIColor.init(red: 1.0, green: 1.0, blue: 1.0, alpha: 1),
        UIColor.init(red: 0.75, green: 0.75, blue: 1.0, alpha: 1),
        UIColor.init(red: 0.75, green: 0.875, blue: 1.0, alpha: 1),
        UIColor.init(red: 0.75, green: 1.0, blue: 0.875, alpha: 1),
        UIColor.init(red: 1.0, green: 0.75, blue: 0.75, alpha: 1),
        UIColor.init(red: 1.0, green: 1.0, blue: 0.25, alpha: 1),
        UIColor.init(red: 1.0, green: 0.0, blue: 0.0, alpha: 1),
        UIColor.init(red: 0.62, green: 0.62, blue: 0.62, alpha: 1),
        UIColor.init(red: 0.42, green: 0.42, blue: 0.42, alpha: 1),
        UIColor.init(red: 0.875, green: 0.875, blue: 0.875, alpha: 1),
        UIColor.init(red: 0.75, green: 0.75, blue: 0.75, alpha: 1),
        
        UIColor.init(red: 0.5, green: 0.5, blue: 0.5, alpha: 1),
        UIColor.init(red: 0.36, green: 0.36, blue: 0.36, alpha: 1),
        UIColor.init(red: 0.31, green: 0.31, blue: 0.31, alpha: 1),
        UIColor.init(red: 0.25, green: 0.25, blue: 0.25, alpha: 1),
        UIColor.init(red: 0.19, green: 0.19, blue: 0.19, alpha: 1),
        UIColor.init(red: 0.12, green: 0.12, blue: 0.12, alpha: 1),
        UIColor.init(red: 0.75, green: 1.0, blue: 1.0, alpha: 1),
        UIColor.init(red: 0.75, green: 1.0, blue: 0.75, alpha: 1),
        UIColor.init(red: 0.875, green: 1.0, blue: 0.75, alpha: 1),
        UIColor.init(red: 1.0, green: 1.0, blue: 0.75, alpha: 1),
        UIColor.init(red: 1.0, green: 0.875, blue: 0.75, alpha: 1),
        UIColor.init(red: 1.0, green: 0.75, blue: 0.875, alpha: 1),
        
        UIColor.init(red: 1.0, green: 0.75, blue: 1.0, alpha: 1),
        UIColor.init(red: 0.875, green: 0.75, blue: 1.0, alpha: 1),
        UIColor.init(red: 0.5, green: 0.5, blue: 1.0, alpha: 1),
        UIColor.init(red: 0.5, green: 0.75, blue: 1.0, alpha: 1),
        UIColor.init(red: 0.5, green: 1.0, blue: 1.0, alpha: 1),
        UIColor.init(red: 0.75, green: 1.0, blue: 0.75, alpha: 1),
        UIColor.init(red: 0.5, green: 1.0, blue: 0.5, alpha: 1),
        UIColor.init(red: 0.75, green: 1.0, blue: 0.5, alpha: 1),
        UIColor.init(red: 1.0, green: 1.0, blue: 0.5, alpha: 1),
        UIColor.init(red: 1.0, green: 0.75, blue: 0.5, alpha: 1),
        UIColor.init(red: 1.0, green: 0.5, blue: 0.5, alpha: 1),
        UIColor.init(red: 1.0, green: 0.5, blue: 0.75, alpha: 1),
        
        UIColor.init(red: 1.0, green: 0.5, blue: 1.0, alpha: 1),
        UIColor.init(red: 0.75, green: 0.5, blue: 1.0, alpha: 1),
        UIColor.init(red: 0.25, green: 0.25, blue: 1.0, alpha: 1),
        UIColor.init(red: 0.25, green: 0.625, blue: 1.0, alpha: 1),
        UIColor.init(red: 0.25, green: 1.0, blue: 1.0, alpha: 1),
        UIColor.init(red: 0.25, green: 1.0, blue: 0.625, alpha: 1),
        UIColor.init(red: 0.25, green: 1.0, blue: 0.25, alpha: 1),
        UIColor.init(red: 0.625, green: 1.0, blue: 0.25, alpha: 1),
        UIColor.init(red: 1.0, green: 0.625, blue: 0.25, alpha: 1),
        UIColor.init(red: 1.0, green: 0.25, blue: 0.25, alpha: 1),
        UIColor.init(red: 1.0, green: 0.25, blue: 0.625, alpha: 1),
        UIColor.init(red: 1.0, green: 0.25, blue: 1.0, alpha: 1),
        
        UIColor.init(red: 0.625, green: 0.25, blue: 1.0, alpha: 1),
        UIColor.init(red: 0.0, green: 0.0, blue: 1.0, alpha: 1),
        UIColor.init(red: 0.0, green: 0.5, blue: 1.0, alpha: 1),
        UIColor.init(red: 0.0, green: 1.0, blue: 1.0, alpha: 1),
        UIColor.init(red: 0.0, green: 1.0, blue: 0.5, alpha: 1),
        UIColor.init(red: 0.0, green: 1.0, blue: 0.0, alpha: 1),
        UIColor.init(red: 0.5, green: 1.0, blue: 0.0, alpha: 1),
        UIColor.init(red: 1.0, green: 1.0, blue: 0.0, alpha: 1),
        UIColor.init(red: 1.0, green: 0.5, blue: 0.0, alpha: 1),
        UIColor.init(red: 1.0, green: 0.0, blue: 0.5, alpha: 1),
        UIColor.init(red: 1.0, green: 0.0, blue: 1.0, alpha: 1),
        UIColor.init(red: 0.5, green: 0.0, blue: 1.0, alpha: 1),
        
        UIColor.init(red: 0.0, green: 0.0, blue: 0.75, alpha: 1),
        UIColor.init(red: 0.0, green: 0.375, blue: 0.75, alpha: 1),
        UIColor.init(red: 0.0, green: 0.75, blue: 0.75, alpha: 1),
        UIColor.init(red: 0.0, green: 0.75, blue: 0.375, alpha: 1),
        UIColor.init(red: 0.0, green: 0.75, blue: 0.0, alpha: 1),
        UIColor.init(red: 0.375, green: 0.75, blue: 0.0, alpha: 1),
        UIColor.init(red: 0.75, green: 0.75, blue: 0.0, alpha: 1),
        UIColor.init(red: 0.75, green: 0.375, blue: 0.0, alpha: 1),
        UIColor.init(red: 0.75, green: 0.0, blue: 0.0, alpha: 1),
        UIColor.init(red: 0.75, green: 0.0, blue: 0.375, alpha: 1),
        UIColor.init(red: 0.75, green: 0.0, blue: 0.75, alpha: 1),
        UIColor.init(red: 0.375, green: 0.0, blue: 0.75, alpha: 1),
        
        UIColor.init(red: 0.0, green: 0.0, blue: 0.5, alpha: 1),
        UIColor.init(red: 0.0, green: 0.25, blue: 0.5, alpha: 1),
        UIColor.init(red: 0.0, green: 0.5, blue: 0.5, alpha: 1),
        UIColor.init(red: 0.0, green: 0.5, blue: 0.25, alpha: 1),
        UIColor.init(red: 0.0, green: 0.5, blue: 0.0, alpha: 1),
        UIColor.init(red: 0.25, green: 0.5, blue: 0.0, alpha: 1),
        UIColor.init(red: 0.5, green: 0.5, blue: 0.0, alpha: 1),
        UIColor.init(red: 0.5, green: 0.25, blue: 0.0, alpha: 1),
        UIColor.init(red: 0.5, green: 0.0, blue: 0.0, alpha: 1),
        UIColor.init(red: 0.5, green: 0.0, blue: 0.25, alpha: 1),
        UIColor.init(red: 0.5, green: 0.0, blue: 5.0, alpha: 1),
        UIColor.init(red: 0.25, green: 0.0, blue: 5.0, alpha: 1),
        
        UIColor.init(red: 0.0, green: 0.0, blue: 0.25, alpha: 1),
        UIColor.init(red: 0.0, green: 0.125, blue: 0.25, alpha: 1),
        UIColor.init(red: 0.0, green: 0.25, blue: 0.25, alpha: 1),
        UIColor.init(red: 0.0, green: 0.25, blue: 0.125, alpha: 1),
        UIColor.init(red: 0.0, green: 0.25, blue: 0.0, alpha: 1),
        UIColor.init(red: 0.125, green: 0.25, blue: 0.0, alpha: 1),
        UIColor.init(red: 0.25, green: 0.25, blue: 0.0, alpha: 1),
        UIColor.init(red: 0.25, green: 0.125, blue: 0.0, alpha: 1),
        UIColor.init(red: 0.25, green: 0.0, blue: 0.0, alpha: 1),
        UIColor.init(red: 0.25, green: 0.0, blue: 0.125, alpha: 1),
        UIColor.init(red: 0.25, green: 0.0, blue: 0.25, alpha: 1),
        UIColor.init(red: 0.125, green: 0.0, blue: 0.25, alpha: 1),
        
        
        
    ]
    
    
    static func getTestColor()->[String]{
        let tmp = Array(TEXT_BACKGROUND_COLORS.shuffled().prefix(30)).map{$0.hexString()}
        var list = [String]()
        tmp.forEach { color in
            list.append(color)
        }
        
        
        return list
    }
    
   
    
    
    static func getResentColor()->[String]{
        
        var list = [String]()
        getResentColor().forEach { color in
            list.append(color.hexString())
        }
        
        
        return list
    }
    
    static func getResentColor()->[UIColor]{
        let rc = DataAssets.getColorRecent()
        if rc.count > 30{
            return Array(rc.shuffled().prefix(30))
            
        }else{
            return rc
            
        }
    }
    
    
    
}


extension DataAssets{
    static func setColorRecent(color:UIColor){
        let defaults = UserDefaults.standard
        var colorList = defaults.stringArray(forKey: "RecentCOLOR") ?? [String]()
        
        let newColor = color.hexString()
        colorList.append(newColor)
        defaults.set(colorList, forKey: "RecentCOLOR")
        
    }
    
    static func getColorRecent()->[UIColor]{
        let defaults = UserDefaults.standard
        let colorList = defaults.stringArray(forKey: "RecentCOLOR") ?? [String]()
        return colorList.map{$0.hexStringToUIColor()}.reversed()
    }
    
}


extension DataAssets{
    
    
    static let c1 = ["#2b3c8a","#2f4094","#4970b3","#85a8d6","#cbd8e6","#b4cce4","#87b0dc","#384e9c","#2a3a7c","#2c55a1","#3e5ea6","#4b90cb","#a6c7df","#96c3e1","#74b2de","#509dd5","#406aaf","#28569b","#b6d9e2","#bad8e5","#76bde2","#50a2d9","#4577b8","#2f669d","#83cae5","#56b5de","#4487c4","#3674aa","#3d839e","#4596b7"]
    static let c2 = ["#c0e0dd","#82c7c6","#59b9b8","#459892","#3a8781","#377d78","#8acac9","#64bcbb","#459892","#337069","#265950","#2c6965","#a9d6d5","#aed7d3","#3a8781","#377d78","#8acac9","#64bcbb","#4ca696","#429083","#367c6f","#235447","#275f54","#418f85","#56b7a9","#70bfb6","#9ccfc6","#cde5d9","#baddd1","#91cbc1"]
    static let c3 = ["#cacbcd","#bababd","#a4a5a9","#a0a1a4","#9b9ca1","#98999d","#909194","#8d8e91","#898a8d","#86878a","#818285","#959598","#7e7f82","#7a7b7e","#757679","#727377","#6e6e72","#6b6b6d","#464648","#4c4d4e","#4f4f51","#555657","#59585a","#5d5e60","#383839","#2e2e2f","#222223","#171718","#0b0b0b","#000000"]
    static let c4 = ["#7d4928","#a37a44","#debe88","#a06333","#c89d65","#ecdca5","#ce8545","#e2b983","#f7eac7","#eca460","#f1cd9c","#fdf4d5","#efb074","#f6d1af","#f6f7da","#f2c28a","#f7ddb8","#f6f7da","#f0c181","#f8deb6","#fefdee","#f7d0a1","#f9e7c9","#fdfbf4","#f6e2c5","#faf1e2","#e8ebe2","#f9e5cc","#f9f1eb","#ffffff"]
    static let c5 = ["#050303","#050303","#371a0d","#220f0c","#0d0608","#2e160e","#572215","#36160e","#190d0c","#4f2013","#7d3d24","#70321e","#250f0d","#5c2d1d","#974e34","#70321e","#3d1911","#7c4536","#b9765c","#9b543e","#5a2312","#9a6354","#d39d86","#b97865","#9e573f","#c19789","#ebd0c5","#e1b4a5","#c8a191","#eedace"]
    static let c6 = ["#711d2a","#751e30","#581827","#58131f","#391519","#5f191b","#462713","#72341f","#5a2312","#752e1e","#60271f","#631b1b","#98472c","#9b4731","#b64a32","#a13c2c","#8d3327","#bf3731","#902934","#992b3f","#832435","#992c2e","#8c2832","#a83033","#bd3242","#cb3554","#c03448","#ca3636","#c73534","#d53a32"]
    static let c7 = ["#959445","#aaad4c","#c5cc4f","#d2dc50","#d8df50","#e0e365","#b0bb4f","#c3d652","#d2dc50","#dae162","#e2e786","#e7e87d","#a2a94b","#828340","#68753c","#86a14c","#98c455","#a2c955","#a2c955","#d0e1a2","#dde8b5","#dce8ac","#d7e398","#c8da7b","#7fbc56","#77b455","#709c4d","#709c4d","#578647","#5e9b50"]
    static let c8 = ["#4a2851","#5e2d77","#6e308b","#a174ad","#c4a3c8","#c4aeae","#5a335b","#4b2e43","#402933","#533343","#876976","#ad949b","#66386f","#ac8caf","#c1a4c0","#c6b1b6","#a68999","#8b6c80","#c986b4","#8e2d83","#762a69","#572443","#48243b","#6e4a60","#daa7c8","#daa8af","#c88d9b","#6d2e39","#5c242c","#472123"]
    static let c9 = ["#b8554e","#ba6c67","#ab655b","#df624f","#e06b57","#e58670","#9a6e4e","#a66d4f","#d4885f","#eca68c","#e37850","#f1c0b4","#e47f3f","#e6864d","#cc9777","#e68a49","#edaa7b","#978370","#f5d2ab","#e8ad76","#d4af8a","#c78d5c","#e9cfbc","#c39876","#f2c28a","#f3deb2","#eeab4d","#e9dbc5","#efbb5d","#e0c797"]
    static let c10 = ["#245488","#181f32","#4f7631","#676b69","#f4be42","#eca739","#e9c38b","#be421d","#842722","#3c1916","#efe9ee","#a3a7ad","#474849","#1c1d21","#0b0b0b","#172a3b","#f0eaee","#afaaad","#5b5e69","#333235","#363846","#272e38","#363a41","#666d81","#7583b3","#acac9b","#646240","#49544f","#4c4b33","#f3ae3f"]
    static let c11 = ["#e75227","#e7632b","#ea963c","#f1b247","#f9da59","#f6fbc3","#fdfce8","#87ab36","#66882b","#375218","#354027","#2e292c","#a0a8ba","#487090","#c89f52","#c68846","#b57436","#a4652b","#885a28","#21150d","#2b1a09","#412317","#54230b","#733e1f","#87452e","#935427","#794718","#65411c","#774b24","#b27036"]
    static let c12 = ["#d9cec2","#b5bcbe","#97a4ab","#899ba0","#67452f","#4a3326","#26221e","#34342f","#1b1713","#576240","#405146","#323932","#1c2020","#101715","#252839","#393461","#4c3b6f","#7557a0","#b55198","#f2dfbe","#8e818b","#808b8e","#9ca7aa","#ced8e0","#efe2d2","#84573e","#7c5642","#49413a","#51514b","#3a322b"]
    static let c13 = ["#e74b59","#9c293a","#681a2c","#50121f","#3f1017","#0b163d","#0b1232","#0a1023","#0f270a","#0a1614","#5a6f5e","#47594e","#304045","#1f2d34","#384253","#203047","#233445","#263743","#8390a1","#b1b9c6","#8a7279","#9d817f","#b37f83","#d0a1ab","#e3c8ae","#d8d7d5","#4e1418","#3d080d","#424c6a","#222c4c"]
    static let c14 = ["#76a030","#6c7e2a","#547025","#efefb9","#efefb9","#446ad4","#7d96cd","#5e2a24","#9b473a","#514329","#503d1e","#3c2d1a","#493017","#202010","#1b1f16","#272e2f","#394238","#3d4949","#2e3a22","#455b40","#6d8d6c","#9fcdb2","#3b3020","#5a4729","#565146","#8f977b","#a9b398","#cbd4c1","#b1b99e","#5d6758"]
    static let c15 = ["#f2aaae","#ef909e","#db7d8d","#b3616a","#3a0d08","#130c07","#0a1131","#607696","#b8d4e3","#8eb1e2","#79a0cf","#3e6d98","#7398b2","#6d120a","#871c14","#aa261e","#fcfd58","#ea9d40","#cc7d2e","#8871a6","#392c56","#251842","#2c1216","#240a09","#c88c9f","#a96185","#713b53","#7f2d50","#3d1a21","#3f1111"]
    static let c16 = ["#56701e","#343c0d","#28280b","#271c0c","#1e0704","#d4c94f","#cfbe4b","#b2a033","#947e27","#74621c","#604a1d","#3c2713","#e1cc8e","#dcb366","#c98855","#b46e41","#cc884a","#c26d3a","#bb612e","#a64728","#6b301c","#471c10","#260809","#451311","#bb708a","#8a2e37","#592532","#c0a256","#d89474","#d47560"]
    static let c17 = ["#6bac91","#528d74","#497b66","#3d6459","#33494d","#232935","#1d1f2c","#1e1b29","#1c0c0d","#d59f82","#c28d73","#b6856f","#a26c60","#754a44","#552b1e","#3a2223","#967060","#754f40","#6d4243","#77443c","#583430","#4a2d2b","#4c231f","#3a1d22","#74a4ca","#3a5372","#36435c","#282b43","#141825","#413c49"]
    static let c18 = ["#f6b494","#f29691","#c8785e","#fdcf9a","#cf9d56","#1e3173","#245498","#e16269","#d35658","#fdfeff","#d5e6f7","#95bbdc","#4584bc","#184e87","#3880c0","#6babde","#77bdf6","#d81216","#f5e205","#ff7abb","#ffe85b","#e4b5b6","#b60801","#eb0900","#eb4a8d","#1354c3","#417fdf","#67a9ef","#8bbff4","#01104a"]
    
    
    static func getDefaultColor() ->[ColorSet]{
        return [
            ColorSet(title: "Shades of Blue", colors: c1),
            ColorSet(title: "Shades of Green", colors: c2),
            ColorSet(title: "Shades of Grey", colors: c3),
            ColorSet(title: "Shades of Brown", colors: c4),
            ColorSet(title: "Dark & Earthy", colors: c5),
            ColorSet(title: "Tropical Punch", colors: c6),
            ColorSet(title: "Outdoors & Nature", colors: c7),
            ColorSet(title: "Shades of Purple", colors: c8),
            ColorSet(title: "Bright Orange Color", colors: c9),
            ColorSet(title: "Discord Color", colors:  c10),
            ColorSet(title: "Lava in Forest", colors:  c11),
            ColorSet(title: "Magic Tower", colors:  c12),
            ColorSet(title: "Mermaid Dark", colors:  c13),
            ColorSet(title: "Forest Clearing", colors:  c14),
            ColorSet(title: "Twilight Sparkle", colors:  c15),
            ColorSet(title: "Sunny Stump", colors:  c16),
            ColorSet(title: "Moonlight Stump", colors:  c17),
            ColorSet(title: "Retro Punch", colors:  c18),
            
        ]
    }
}




