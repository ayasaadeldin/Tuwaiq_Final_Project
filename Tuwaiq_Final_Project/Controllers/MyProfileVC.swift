//
//  MyProfileVC.swift
//  Tuwaiq_Final_Project
//
//  Created by Aya Hussien on 24/12/2025.
//

import UIKit
import NVActivityIndicatorView

class MyProfileVC: UIViewController {

    
    //MARK: OUTLETS
    
    @IBOutlet weak var loaderView: NVActivityIndicatorView!
    @IBOutlet weak var userImageView: UIImageView!
    @IBOutlet weak var nameLabel: UILabel!
    @IBOutlet weak var firstNameTextField: UITextField!
    @IBOutlet weak var phoneTextField: UITextField!
    @IBOutlet weak var imageUrlTextField: UITextField!
    override func viewDidLoad() {
        super.viewDidLoad()

        setupUI()
    }
    
    func setupUI(){
        if let user = UserManager.loggedInUser{
            userImageView.makeCircularImage()

            if let image = user.picture{
                userImageView.setImageFromStringUrl(stringUrl: image)
            }
            nameLabel.text = user.firstName + " " + user.lastName
            firstNameTextField.text = user.firstName
            phoneTextField.text = user.phone
            imageUrlTextField.text = user.picture
        }
    }
   
    
    //MARK: ACTIONS
    
    @IBAction func submitButtonClicked(_ sender: UIButton) {
        guard let loggedinUser = UserManager.loggedInUser else{return}
      
        loaderView.startAnimating()
        UserAPI.updateUserInfo(userId: loggedinUser.id, firstName: firstNameTextField.text!, phone: phoneTextField.text!, imageUrl: imageUrlTextField.text!) { user, message in
                self .loaderView.stopAnimating()
            
            if let responseUser = user{
                if let image = user?.picture{

                self.userImageView.setImageFromStringUrl(stringUrl: image)
            }
                    self.nameLabel.text = responseUser.firstName + " " + responseUser.lastName
            
            }
            
        }
    }
}
