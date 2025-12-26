//
//  NewPostVC.swift
//  Tuwaiq_Final_Project
//
//  Created by Aya Hussien on 21/12/2025.
//

import UIKit
import NVActivityIndicatorView

class NewPostVC: UIViewController {
    @IBOutlet weak var PostImageTextField: UITextField!
    
    @IBOutlet weak var addButton: UIButton!
    @IBOutlet weak var loaderView: NVActivityIndicatorView!
    @IBOutlet weak var PostTextTextField: UITextField!
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
    }
    

    @IBAction func addPostButtonClicked(_ sender: UIButton) {
        if let user = UserManager.loggedInUser{
            addButton.setTitle("", for: .normal)
            loaderView.startAnimating()
            PostAPI.addNewPost(text: PostTextTextField.text!, userId: user.id) {
                self.loaderView.stopAnimating()
                self.addButton.setTitle("Add", for: .normal)

                NotificationCenter.default.post(name: NSNotification.Name("NewPostAdded"), object: nil, userInfo: nil)
                self.dismiss(animated: true, completion: nil)
            }

    }
    }

    @IBAction func closeButtonClicked(_ sender: UIButton) {
        self.dismiss(animated: true, completion: nil)
    }
}
