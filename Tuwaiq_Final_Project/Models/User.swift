//
//  User.swift
//  Tuwaiq_Final_Project
//
//  Created by Aya Hussien on 19/11/2025.
//

import Foundation
import UIKit

struct User:Decodable{
    var id: String
    var firstName: String
    var lastName: String
    var picture: String?
    var phone: String?
    var email: String?
    var gender: String?
   // var country: String?
    var location: Location?

}
