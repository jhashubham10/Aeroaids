//
//  NotesImagesCollectionViewCell.swift
//  ledure
//
//  Created by Abhay on 30/11/24.
//

import UIKit

class NotesImagesCollectionViewCell: UICollectionViewCell {

    @IBOutlet weak var imageView: UIImageView!
    @IBOutlet weak var deleteButton: UIButton!
    override func awakeFromNib() {
        super.awakeFromNib()
        imageView.contentMode = .scaleAspectFill
        imageView.clipsToBounds = true
        
    }
    func configure(with image: UIImage) {
        imageView.image = image
        }
}
