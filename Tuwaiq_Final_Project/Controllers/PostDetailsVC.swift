//
//  PostDetailsVC.swift
//  Tuwaiq_Final_Project
//
//  Created by Aya Hussien on 28/11/2025.
//

import UIKit

import NVActivityIndicatorView

class PostDetailsVC: UIViewController {

    var post: Post!
    var comments: [Comment] = []
    var loggedInUser: User?
    
    // MARK: OUTLETS
    
    @IBOutlet weak var loaderView: NVActivityIndicatorView!
    @IBOutlet weak var numerOfLikesLabel: UILabel!
    @IBOutlet weak var postTextLabel: UILabel!
    @IBOutlet weak var postImageView: UIImageView!
    @IBOutlet weak var userNameLabel: UILabel!
    @IBOutlet weak var userImageView: UIImageView!
//
    @IBOutlet weak var commentsTableView: UITableView!
    
    @IBOutlet weak var exitButton: UIButton!
    
    @IBOutlet weak var commentTextField: UITextField!
    
   
    @IBOutlet weak var newCommentStackView: UITextField!
    // MARK: LIFE CYCLE ETHODS
    override func viewDidLoad() {
        super.viewDidLoad()
        if loggedInUser == nil{
            newCommentStackView.isHidden = true
        }
        
        commentsTableView.delegate = self
        commentsTableView.dataSource = self
        
        
        userNameLabel.text = post.owner.firstName + " " + post.owner.lastName
        postTextLabel.text = post.text
        numerOfLikesLabel.text = String(post.likes)
        
        if let image = post.owner.picture{
            userImageView.setImageFromStringUrl(stringUrl: image)

        }
        userImageView.makeCircularImage()
        postImageView.setImageFromStringUrl(stringUrl: post.image)
        
        exitButton.layer.cornerRadius = exitButton.layer.frame.width/2

        
        // Getting the comments of the post from the API
     
     

       getPostComments()
        }
    
        func getPostComments(){
            loaderView.startAnimating()

            PostAPI.getPostComments(id: post.id) { commentsResponse in

                self.comments = commentsResponse
                self.commentsTableView.reloadData()
               self.loaderView.stopAnimating()
                
            }
        
        }

    
    // MARK: ACTIONS
    
    @IBAction func closeBtnClicked(_ sender: UIButton) {
        self.dismiss(animated: true, completion: nil)
    }
    
    @IBAction func sendButtonClicked(_ sender: UIButton) {
        let message = commentTextField.text!
        
        if let user = loggedInUser{
            loaderView.startAnimating()
        PostAPI.addNewCommentToPost(postId: post.id, userId: user.id , message: message) {
            self.getPostComments()
            self.commentTextField.text! = ""
        }
    }
    }
}

extension PostDetailsVC: UITableViewDelegate,UITableViewDataSource{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return comments.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "CommentCell") as! CommentCell
        
        let currentComment = comments[indexPath.row]
        cell.commentMessageLabel.text = currentComment.message
        
        
        cell.userNameLabel.text = currentComment.owner.firstName + " " + currentComment.owner.lastName
        
        let strinrgUrl = currentComment.owner.picture
        
        if let userImage = strinrgUrl{
        cell.userImageView.setImageFromStringUrl(stringUrl: userImage )
        }
        cell.userImageView.makeCircularImage()
        return cell
        
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 110
        
    }
    
    
    
}

