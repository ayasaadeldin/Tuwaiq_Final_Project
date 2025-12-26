//
//  RegisterVC.swift
//  Tuwaiq_Final_Project
//
//  Created by Aya Hussien on 10/12/2025.
//

import UIKit

class RegisterVC: UIViewController {
    
    //MARK: OUTLETS
    

    @IBOutlet weak var lastNameTextField: UITextField!
    
    @IBOutlet weak var emailTextField: UITextField!
    @IBOutlet weak var firstNameTextField: UITextField!
   
    //MARK: LIFECYCLE METHODS
    
    override func viewDidLoad() {
        super.viewDidLoad()

    }
    
    //MARK: ACTIONS
    
    @IBAction func registerButtonClicked(_ sender: UIButton) {
        UserAPI.registerNewUser(firstName: firstNameTextField.text!, lastName: lastNameTextField.text!, email: emailTextField.text!) { user,errorMessage  in
            if errorMessage != nil{
                let alert = UIAlertController(title: "Error", message: errorMessage, preferredStyle: .alert)
                let okAction = UIAlertAction(title: "ok", style: .default, handler: nil)
                alert.addAction(okAction)
                self.present(alert, animated: true, completion: nil)
            }else{
                let alert = UIAlertController(title:"Success", message: "User created", preferredStyle: .alert)
                let okAction = UIAlertAction(title: "ok", style: .default, handler: nil)
                alert.addAction(okAction)
                self.present(alert, animated: true, completion: nil)
            }
            
        }
    }
    
    @IBAction func signInButtonClicked(_ sender: UIButton) {
        self.dismiss(animated: true, completion: nil)
    }
    
}
