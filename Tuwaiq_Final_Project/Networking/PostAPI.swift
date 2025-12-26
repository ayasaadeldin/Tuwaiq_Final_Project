//
//  PostAPI.swift
//  Tuwaiq_Final_Project
//
//  Created by Aya Hussien on 09/12/2025.
//

import Foundation
import Alamofire
import SwiftyJSON

class PostAPI:API{
    
    
    static func getAllPosts(page: Int,tag: String?,completionHandler:@escaping ([Post],Int)->()){
        
       var url = baseURL + "post"
        if var myTag = tag {
             myTag = myTag.trimmingCharacters(in: .whitespaces)
             url = baseURL + "tag/\(myTag)/post"

        }
        
        let params = ["page": "\(page)",
                      "limit":"5"]
        
        AF.request(url,parameters: params,encoder: URLEncodedFormParameterEncoder.default,headers:headers).responseJSON { response in
            
            let jsonData = JSON(response.value)
            let data = jsonData["data"]
            let total = jsonData["total"].intValue
            let decoder = JSONDecoder()
            
            do{
                let posts  = try  decoder.decode([Post].self, from: data.rawData() )
                completionHandler(posts,total)
                
            }catch let error{
                print(error)
            }
            
            
        }
        
    }
    
    static func addNewPost(text:String,userId:String,completionHandler:@escaping ()->()){
        
        
        let url = "\(baseURL)post/create"
        //"https://dummyapi.io/data/v1/user/create"
        let params = [
           
                "owner": userId,
                "text": text
        ]
        
        //print(params)
        
        AF.request(url,method: .post,parameters: params,encoder: JSONParameterEncoder.default,headers:headers).validate().responseJSON { response in
            
            switch response.result {
                
            case .success:
               
                    completionHandler()
                    
                
            case .failure(let error):
                

                print(error)
                
                
          
            }
            
        }
            
        }
    
    
    static func getPostComments(id:String,completionHandler:@escaping ([Comment])->()){
    
    let url =   "\(baseURL)/post/\(id)/comment"

   
    
    AF.request(url,headers:headers).responseJSON { response in
      
        let jsonData = JSON(response.value)
        
        let data = jsonData["data"]
         
        let decoder = JSONDecoder()
        do{
            let comments  = try  decoder.decode([Comment].self, from: data.rawData() )
            completionHandler(comments)
        }catch let error{
            print(error)
        }
    }
    }
    
    // MARK: TAG API
    static func getAllTags(completionHandler:@escaping ([String])->()){
         let url = baseURL + "/tag"
         
         
         
         AF.request(url,headers:headers).responseJSON { response in
             
             let jsonData = JSON(response.value)
             let data = jsonData["data"]
             let decoder = JSONDecoder()
             
             do{
                 let tags  = try  decoder.decode([String?].self, from: data.rawData() )
                 let cleanTags = tags.compactMap { $0 }
                 completionHandler(cleanTags)
                 
             }catch let error{
                 print(error)
             }
          //   print(data)
             
         }
         
     }
     
    
    // MARK: COMMENT API
    static func addNewCommentToPost(postId:String,userId:String,message:String,completionHandler:@escaping ()->()){
        
        
        let url = "\(baseURL)comment/create"
        //"https://dummyapi.io/data/v1/user/create"
        let params = [
            "post":postId,
                "message": message,
                "owner": userId
        ]
        
        //print(params)
        
        AF.request(url,method: .post,parameters: params,encoder: JSONParameterEncoder.default,headers:headers).validate().responseJSON { response in
            
            switch response.result {
                
            case .success:
               
                    completionHandler()
                    
                
            case .failure(let error):
                

                print(error)
                
                
          
            }
            
        }
            
        }
    }
    

