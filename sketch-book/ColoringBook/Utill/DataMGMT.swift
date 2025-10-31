//
//  DataMGMT.swift
//  doodleart
//
//  Created by Rezwan on 10/6/25.
//

import Foundation
import CoreData
import UIKit

class DataMGMT
{
    static func extractData() -> ( artworks : [Artwork], images : [UIImage],colorsNPointsArray : [[(UIColor,CGPoint,UIColor)]])
    {
        var artworks = [Artwork]()
        var images = [UIImage]()
        var colorsNPointsArray = [[(UIColor,CGPoint,UIColor)]]()
        
        let appDelegate = UIApplication.shared.delegate as! AppDelegate
        let context = appDelegate.persistentContainer.viewContext
        let request = NSFetchRequest<NSFetchRequestResult>(entityName: "Artwork")
        request.returnsObjectsAsFaults = false
        do{
                artworks = try context.fetch(request) as! [Artwork]
                for object in artworks
                {
                    images.append(UIImage(data: object.image as Data)!)
                    var colorNPoints = [(UIColor,CGPoint,UIColor)]()
                    var arrayOfHistory = Array(object.hasHistory) as! [History]
                    arrayOfHistory =  arrayOfHistory.sorted(by: { (first : History, second : History) -> Bool in
                        return second.time.earlierDate(first.time as Date ) == first.time as Date
                    })
                    
                    for each in arrayOfHistory
                    {
                        let history = each
                        let color = UIColor(red: CGFloat(history.undoR), green: CGFloat(history.undoG), blue: CGFloat(history.undoB), alpha: CGFloat(history.undoA))
                        let point = CGPoint(x: CGFloat(history.undoX), y: CGFloat(history.undoY))
                        
                        let a2ndColor = UIColor(red: CGFloat(history.redoR), green: CGFloat(history.redoG), blue: CGFloat(history.redoB), alpha: CGFloat(history.redoA))
                        colorNPoints.append((color,point,a2ndColor))
                        
                    }
                    
                    colorsNPointsArray.append(colorNPoints)
                    
                }
                
            }
        
        catch{
            
            print("Error \(error)")
        }
        
        artworks.reverse()
        images.reverse()
        colorsNPointsArray.reverse()
        
        return (artworks,images,colorsNPointsArray)
    }
    
   
    
}

