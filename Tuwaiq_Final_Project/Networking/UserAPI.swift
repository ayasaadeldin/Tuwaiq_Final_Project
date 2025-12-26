//
//  UserAPI.swift
//  Tuwaiq_Final_Project
//
//  Created by Aya Hussien on 10/12/2025.
//

import Foundation
import Alamofire
import SwiftyJSON

class UserAPI: API{
    
    static func getUserData(id:String,completionHandler:@escaping (User)->()){
        
        
        let url = "\(baseURL)/user/\(id)"
        AF.request(url,headers:headers).responseJSON { response in
            
            let jsonData = JSON(response.value)
            
            let decoder = JSONDecoder()
            do{
                let user  = try  decoder.decode(User.self, from: jsonData.rawData())
                completionHandler(user)
                
            }catch let error{
                print(error)
            }
        }
    }
    
    
    static func registerNewUser(firstName:String,lastName:String,email:String,completionHandler:@escaping (User?,String?)->()){
        
        
        let url = "\(baseURL)user/create"
        //"https://dummyapi.io/data/v1/user/create"
        let params = [
            "firstName":firstName,
            "lastName":lastName,
            "email":email
        ]
        
        //print(params)
        
        AF.request(url,method: .post,parameters: params,encoder: JSONParameterEncoder.default,headers:headers).validate().responseJSON { response in
            
            switch response.result {
                
            case .success:
                let jsonData = JSON(response.value)
                print(jsonData)
                let decoder = JSONDecoder()
                do{
                    let user  = try  decoder.decode(User.self, from: jsonData.rawData())
                    completionHandler(user,nil)
                    
                }catch let error{
                    print(error)
                }
            case .failure(let error):
                let jsonData = JSON(response.data)
                let data = jsonData["data"]
                
                // error messages
                let emailError = data["email"].stringValue
                let firstNamelError = data["firstName"].stringValue
                let lastNameError = data["lastName"].stringValue
                let errorMessage = firstNamelError + " " + lastNameError + " " + emailError
                
                completionHandler(nil, errorMessage)
                
                
                print(errorMessage)
                
                //print(jsonData)
            }
            
        }
    }
    
    
    
    
    static func signInUser(firstName:String,lastName:String,completionHandler:@escaping (User?,String?)->()){
        
        
        let url = "\(baseURL)user"
        //"https://dummyapi.io/data/v1/user/create"
        let params = [
            "created":"1"
        ]
        
        //print(params)
        
        AF.request(url,method: .get,parameters: params,encoder: URLEncodedFormParameterEncoder.default,headers:headers).validate().responseJSON { response in
            
            switch response.result {
                
            case .success:
                let jsonData = JSON(response.value)
                let data = jsonData["data"]
                
                print(jsonData)
                let decoder = JSONDecoder()
                do{
                    let users  = try  decoder.decode([User].self, from: data.rawData())
                    print(users)
                    //        completionHandler(users,nil)
                    
                    var foundUser:User?
                    
                    for user in users{
                        if user.firstName == firstName && user.lastName == lastName{
                            foundUser = user
                            break
                        }
                    }
                    if let user = foundUser  {
                        completionHandler(user,nil)
                        
                    }else{
                        completionHandler(nil,"The first name or the last name don't match any user")
                    }
                }catch let error{
                    print(error)
                }
            case .failure(let error):
                let jsonData = JSON(response.data)
                let data = jsonData["data"]
                
                // error messages
                let emailError = data["email"].stringValue
                let firstNamelError = data["firstName"].stringValue
                let lastNameError = data["lastName"].stringValue
                let errorMessage = firstNamelError + " " + lastNameError + " " + emailError
                
                completionHandler(nil, errorMessage)
                
                
                print(errorMessage)
                
                //print(jsonData)
            }
            
        }
    }
    
  
    static func updateUserInfo(userId: String,firstName:String,phone:String,imageUrl:String,completionHandler:@escaping (User?,String?)->()){
        
        
        let url = "\(baseURL)user/\(userId)"
        //"https://dummyapi.io/data/v1/user/"
        let params = [
            "firstName":firstName,
            "phone":phone,
            "picture":imageUrl
        ]
        
        
        AF.request(url,method: .put,parameters: params,encoder: JSONParameterEncoder.default,headers:headers).validate().responseJSON { response in
            
            switch response.result {
                
            case .success:
                let jsonData = JSON(response.value)
                
                let decoder = JSONDecoder()
                do{
                    let user  = try  decoder.decode(User.self, from: jsonData.rawData())
                     completionHandler(user,nil)
                }catch let error{
                    print(error)
                }
                   
            case .failure(let error):
                let jsonData = JSON(response.data)
                let data = jsonData["data"]
                
                // error messages
                let emailError = data["email"].stringValue
                let firstNamelError = data["firstName"].stringValue
                let lastNameError = data["lastName"].stringValue
                let errorMessage = firstNamelError + " " + lastNameError + " " + emailError
                
                completionHandler(nil, errorMessage)
                
                
                print(errorMessage)
                
                //print(jsonData)
            }
            
        }
    }
}
