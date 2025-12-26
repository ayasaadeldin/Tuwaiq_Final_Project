//
//  Comment.swift
//  Tuwaiq_Final_Project
//
//  Created by Aya Hussien on 28/11/2025.
//

import Foundation

struct Comment: Decodable{
    var id: String
    var message: String
    var owner: User
}
