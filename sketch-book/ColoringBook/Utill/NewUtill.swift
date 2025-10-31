//
//  NewUtill.swift
//  doodleart
//
//  Created by Rezwan on 10/8/25.
//

import UIKit


extension UIView{
    func Tag1()->Bool{
        if self.tag == 0{
            self.tag = 1
            return true
        }else{
            return false
        }
    }
}
