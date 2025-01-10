//
//  VideosListTableViewCell.swift
//  DMSApp
//
//  Created by mac on 28/02/24.
//

import UIKit

class VideosListTableViewCell: UICollectionViewCell {
    var imageURL: URL? // To track the current image loading task

    @IBOutlet weak var tagaLbl: UILabel!
    @IBOutlet weak var fileFormatLbl: UILabel!
    @IBOutlet weak var sizeLbl: UILabel!
    @IBOutlet weak var TimeLbl: UILabel!
    @IBOutlet weak var SubTitleLbl: UILabel!
    @IBOutlet weak var TitleLbl: UILabel!
    @IBOutlet weak var MainBoxView: UIView!
    @IBOutlet weak var PlayIcon: UIImageView!
    @IBOutlet weak var ThumnnailIcon: UIImageView!
    
    @IBOutlet weak var ShareBttn: UIButton!
    override func awakeFromNib() {
        super.awakeFromNib()
        
        MainBoxView.layer.cornerRadius = 10
        MainBoxView.layer.borderWidth = 0.5
        MainBoxView.layer.borderColor = UIColor.lightGray.cgColor
        // Initialization code
    }

//    override func setSelected(_ selected: Bool, animated: Bool) {
//        super.setSelected(selected, animated: animated)
//
//        // Configure the view for the selected state
//    }
    
}
