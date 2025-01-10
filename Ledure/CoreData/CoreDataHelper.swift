//
//  CoreDataHelper.swift
//  BridgeB2C
//
//  Created by mac on 19/09/23.
//

import Foundation
import CoreData
 
  var PartyPersistentContainer: NSPersistentContainer = {
      let container = NSPersistentContainer(name: "PartyListCoreData")
      container.loadPersistentStores { (storeDescription, error) in
          if let error = error {
              fatalError("Failed to load Core Data stack: \(error)")
          }
      }
      return container
  }()

  func saveContext() {
      let context = PartyPersistentContainer.viewContext
      if context.hasChanges {
          do {
              try context.save()
          } catch {
              let nserror = error as NSError
              fatalError("Unresolved error \(nserror), \(nserror.userInfo)")
          }
      }
  }
 
