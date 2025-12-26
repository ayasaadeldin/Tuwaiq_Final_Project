//
//  UIImage+StringUrlToImage.swift
//  Tuwaiq_Final_Project
//
//  Created by Aya Hussien on 03/12/2025.
//

import Foundation
import UIKit

extension UIImageView{
    func setImageFromStringUrl(stringUrl: String){
        
        if let imageUrl = URL(string: stringUrl){
            
            if  let imageData = try? Data(contentsOf: imageUrl){
               self.image = UIImage(data: imageData)
            }
        }
    }
    func makeCircularImage(){
        self.layer.cornerRadius = self.layer.frame.width/2
    }
}
