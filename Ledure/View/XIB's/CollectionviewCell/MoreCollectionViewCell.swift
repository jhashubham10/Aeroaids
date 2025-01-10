//
//  MoreCollectionViewCell.swift
//  LedureUI
//
//  Created by Ashutosh on 04/09/23.
//

import UIKit

class MoreCollectionViewCell: UICollectionViewCell {
    var imageURL: URL? // To track the current image loading task

    @IBOutlet weak var moreImageWidth: NSLayoutConstraint!
    
//    @IBOutlet weak var ImgHeightContraints: NSLayoutConstraint!
    @IBOutlet weak var viewMore: UIView!
    
    @IBOutlet weak var moreImage: UIImageView!
        
    @IBOutlet weak var moreLabel: UILabel!
    
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

}
