//
//  PostTagCell.swift
//  Tuwaiq_Final_Project
//
//  Created by Aya Hussien on 17/12/2025.
//

import UIKit

class PostTagCell: UICollectionViewCell {
    @IBOutlet weak var tagNameLabel: UILabel!
    
    @IBOutlet weak var backView: UIView!{didSet{
        backView.layer.cornerRadius = 10
    }}
}
