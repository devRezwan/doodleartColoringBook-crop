//
//  Artwork+CoreDataProperties.swift
//  ColoringBook
//
//  Created by Admin on 2017-11-08.
//  Copyright © 2017 Odyssey. All rights reserved.
//
//

import Foundation
import CoreData


extension Artwork {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<Artwork> {
        return NSFetchRequest<Artwork>(entityName: "Artwork")
    }

    @NSManaged public var name:String
    @NSManaged public var id: Int64
    @NSManaged public var image: NSData
    @NSManaged public var hasHistory: NSSet

}

// MARK: Generated accessors for hasHistory
extension Artwork {

    @objc(addHasHistoryObject:)
    @NSManaged public func addToHasHistory(_ value: History)

    @objc(removeHasHistoryObject:)
    @NSManaged public func removeFromHasHistory(_ value: History)

    @objc(addHasHistory:)
    @NSManaged public func addToHasHistory(_ values: NSSet)

    @objc(removeHasHistory:)
    @NSManaged public func removeFromHasHistory(_ values: NSSet)

}
