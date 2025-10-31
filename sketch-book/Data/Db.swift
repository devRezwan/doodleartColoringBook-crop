//
//  Db.swift
//  sketch-book
//
//  Created by Odyssey Apps on 12/27/22.
//



class Db{
//    class func getRealm()->Realm!{
//        do {
//            
//            let config = Realm.Configuration.defaultConfiguration
//            // config.schemaVersion = 1
//            return try Realm(configuration: config)
//            
//        } catch let error  {
//            print(error.localizedDescription)
//            return nil
//        }
//        
//    }
    
    
    
    class func addNewColorSet(colorSet:ColorSet){
//        if  let realm = getRealm(){
//            do {
//                try realm.write {
//                    realm.add(colorSet)
//                }
//            } catch let error {
//                print(error.localizedDescription)
//            }
//            
//        }else{
//            print("realm nil")
//        }
        
    }
    
    
    class func updateColorSetColor(colorSet:ColorSet,colorIndex:Int, color:String){
//        if  let realm = getRealm(){
//            do {
//                try realm.write {
//                    colorSet.colors[colorIndex] = color
//                }
//            } catch let error {
//                print(error.localizedDescription)
//            }
//            
//        }else{
//            print("realm nil")
//        }
        
    }
    
    class func updateColorSetTitle(colorSet:ColorSet,title:String){
//        if  let realm = getRealm(){
//            do {
//                try realm.write {
//                    colorSet.title = title
//                }
//            } catch let error {
//                print(error.localizedDescription)
//            }
//            
//        }else{
//            print("realm nil")
//        }
        
    }
    
    
    
    
    class func getAllFolder()-> [ColorSet]{
//        if let realm = getRealm(){
//            let objects = realm.objects(ColorSet.self).sorted(byKeyPath: "currenttime", ascending: true)
//            
//            return objects.toArray(ofType: ColorSet.self)
//        }else{
//            return []
//        }
       
       
        return []
        
    }
    
    class func setPin(colorSet:ColorSet?){
//        if let realm = getRealm(){
//            let objects = realm.objects(ColorSet.self)
//            
//            do {
//                try realm.write {
//                    objects.forEach { item in
//                        if colorSet != nil{
//                            if item == colorSet{
//                                item.pin = true
//                            }else{
//                                item.pin = false
//                            }
//                             
//                        }else{
//                            item.pin = false
//                        }
//                        
//                    }
//                }
//            } catch let error {
//                print(error.localizedDescription)
//            }
//            
//        }
    }
    
    
    
    
    
    class func addNewColorSet(){
        //print("------- Add")
//        let list = List<String>()
//        Array(1...30).forEach { _ in list.append("") }
//        let colorSet =  ColorSet(title: "Untitled Palette", colors: list)
//        colorSet.dafault = false
//        addNewColorSet(colorSet: colorSet)
        
    }
    
    
    
    
    
    class func deleteColorSet(colorSet:ColorSet){
//        if  let realm = getRealm(){
//            do {
//                try realm.write {
//                    realm.delete(colorSet)
//                }
//            } catch let error {
//                print(error.localizedDescription)
//            }
//            
//        }else{
//            print("realm nil")
//        }
        
    }
    
    
   
    
}
