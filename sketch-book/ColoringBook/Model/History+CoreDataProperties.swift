//
//  History+CoreDataProperties.swift
//  ColoringBook
//
//  Created by Admin on 2017-12-06.
//  Copyright © 2017 Odyssey. All rights reserved.
//
//

import Foundation
import CoreData


extension History {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<History> {
        return NSFetchRequest<History>(entityName: "History")
    }

    @NSManaged public var time: NSDate
    @NSManaged public var undoA: Float
    @NSManaged public var undoB: Float
    @NSManaged public var undoG: Float
    @NSManaged public var undoR: Float
    @NSManaged public var undoX: Float
    @NSManaged public var undoY: Float
    @NSManaged public var redoA: Float
    @NSManaged public var redoB: Float
    @NSManaged public var redoG: Float
    @NSManaged public var redoR: Float
    @NSManaged public var hasArtwork: Artwork?

}
