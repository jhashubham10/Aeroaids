//
//  NotesNewListTableViewCell.swift
//  ledure
//
//  Created by Abhay on 03/12/24.
//

import UIKit

class NotesNewListTableViewCell: UITableViewCell {

    var collectionviewImages =  [AttachmentModel]()
   
    @IBOutlet weak var titleLbl: UILabel!
    @IBOutlet weak var mainVw: UIView!
    @IBOutlet weak var remarkLbl: UILabel!
    @IBOutlet weak var imagesCollectionview: UICollectionView!
   
    @IBOutlet weak var subtitleLbl: UILabel!
    @IBOutlet weak var imageHeight: NSLayoutConstraint!
    
    
    override func awakeFromNib() {
        super.awakeFromNib()
        mainVw.setCorner(borderWidth: 1, borderColor: AppColor.app_FontLightGray?.cgColor, cornerRadius: mainVw.frame.width/30)
       
        
        imagesCollectionview.register(UINib(nibName: "NotesImagesShowCollectionViewCell", bundle: nil), forCellWithReuseIdentifier: "NotesImagesShowCollectionViewCell")
     //   imagesCollectionview.reloadData()
        updateConstraints()
    }
    override func updateConstraints() {
        super.updateConstraints()
        if collectionviewImages.count < 0 {
            imageHeight.constant = 0
        } else {
            imageHeight.constant = 40
        }
        imagesCollectionview.reloadData()
        contentView.layoutIfNeeded()
    }
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        
    }
    
}
extension NotesNewListTableViewCell: UICollectionViewDelegate, UICollectionViewDataSource {
   
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return collectionviewImages.count
    }
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "NotesImagesShowCollectionViewCell", for: indexPath) as! NotesImagesShowCollectionViewCell
        let imageUrl = DEVELOPMENT_WEBSERVICES_BASEURL + collectionviewImages[indexPath.item].File
        cell.imageView.loadImage(from: imageUrl, placeholder: UIImage(named: "placeholderIcon"))
        return cell
    }
//    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
//        if  let cell = imagesCollectionview.dequeueReusableCell(withReuseIdentifier: "NotesImagesShowCollectionViewCell", for: indexPath) as? NotesImagesShowCollectionViewCell {
//            // !collectionviewData.isEmpty {
//            let imageUrl = DEVELOPMENT_WEBSERVICES_BASEURL + collectionviewImages[indexPath.item].File
//            cell.imageView.loadImage(from: imageUrl, placeholder: UIImage(named: "placeholderIcon"))
//            //  collectionView.reloadData()
//            //   }
//            return cell
//        }
//        return UICollectionViewCell()
//    }
    func collectionView(_ collectionView: UICollectionView, willDisplay cell: UICollectionViewCell, forItemAt indexPath: IndexPath) {
        DispatchQueue.main.async {
            self.updateConstraints()
        }
    }
    
}
