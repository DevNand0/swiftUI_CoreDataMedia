//
//  Medias+CoreDataProperties.swift
//  SwiftUI_MediaCD
//
//  Created by Pedro Iperti on 1/8/25.
//
//

import Foundation
import CoreData


extension Medias {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<Medias> {
        return NSFetchRequest<Medias>(entityName: "Medias")
    }

    @NSManaged public var nombre: String
    @NSManaged public var detalles: String
    @NSManaged public var favorito: Bool
    @NSManaged public var fecha: Date?
    @NSManaged public var imageData: Data?
    @NSManaged public var id: UUID?

}

extension Medias : Identifiable {

}
