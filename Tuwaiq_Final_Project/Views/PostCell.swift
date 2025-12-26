//
//  PostCell.swift
//  Tuwaiq_Final_Project
//
//  Created by Aya Hussien on 18/11/2025.
//

import UIKit

class PostCell: UITableViewCell {
    var tags: [String] = []
    
    //MARK: OUTLETS
    @IBOutlet weak var tagsCollectionView: UICollectionView!{didSet{
        tagsCollectionView.delegate = self
        tagsCollectionView.dataSource = self
        
    }
        
    }
    
    
    @IBOutlet weak var userStackView: UIStackView!{didSet{
        userStackView.addGestureRecognizer(UITapGestureRecognizer(target: self, action:#selector( userStackViewTapped)))
    }
        
    }
    @IBOutlet weak var likesNumberLabel: UILabel!
    
    @IBOutlet weak var userImageView: UIImageView!
    @IBOutlet weak var postImageView: UIImageView!
    @IBOutlet weak var postTextLabel: UILabel!
   
    @IBOutlet weak var userNameLabel: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    // MARK: Actions
    @objc func userStackViewTapped(){
        NotificationCenter.default.post(name: NSNotification.Name("userStackViewTapped"), object: nil, userInfo: ["cell":self])

    }

    
    
}


extension PostCell:UICollectionViewDelegate,UICollectionViewDataSource{
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return tags.count
        
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = tagsCollectionView.dequeueReusableCell(withReuseIdentifier: "PostTagCell", for: indexPath)as! PostTagCell
        
        cell.tagNameLabel.text! = tags[indexPath.row]
        return cell
        
    }
    
    
}
