//
//  CommentCell.swift
//  Tuwaiq_Final_Project
//
//  Created by Aya Hussien on 29/11/2025.
//

import UIKit

class CommentCell: UITableViewCell {

    @IBOutlet weak var commentMessageLabel: UILabel!
    
    @IBOutlet weak var userNameLabel: UILabel!
    @IBOutlet weak var userImageView: UIImageView!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
