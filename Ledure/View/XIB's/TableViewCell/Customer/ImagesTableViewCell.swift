//
//  ImagesTableViewCell.swift
//  ledure
//
//  Created by Abhay on 30/11/24.
//

import UIKit

class ImagesTableViewCell: UITableViewCell {

    var collectionviewData =  [AttachmentModel]()
    @IBOutlet weak var titleLbl: UILabel!
    @IBOutlet weak var outletCollectionview: UICollectionView!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
extension ImagesTableViewCell: UICollectionViewDataSource,UICollectionViewDelegate {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return collectionviewData.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
           let cell = outletCollectionview.dequeueReusableCell(withReuseIdentifier: "ImagesCollectionViewCell", for: indexPath) as! ImagesCollectionViewCell
        if !collectionviewData.isEmpty {
            let imageUrl = DEVELOPMENT_WEBSERVICES_BASEURL + collectionviewData[indexPath.item].File
            cell.imageView.loadImage(from: imageUrl, placeholder: UIImage(named: "placeholderIcon"))
        }
        
       
           return cell
       }
    
}
