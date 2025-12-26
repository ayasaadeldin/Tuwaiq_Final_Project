//
//  Post.swift
//  Tuwaiq_Final_Project
//
//  Created by Aya Hussien on 18/11/2025.
//

import Foundation
import UIKit


struct Post:Decodable{
    var id: String
    var image: String
    var likes: Int
    var text: String
    var owner: User
    var tags: [String]?
}
