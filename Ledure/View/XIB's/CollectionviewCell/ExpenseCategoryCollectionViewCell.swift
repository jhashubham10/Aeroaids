//
//  ExpenseCategoryCollectionViewCell.swift
//  ledure
//
//  Created by Abhay on 29/10/24.
//

import UIKit

class ExpenseCategoryCollectionViewCell: UICollectionViewCell {
    @IBOutlet weak var categoryBtn: UIButton!
    @IBOutlet weak var mainVw: UIView!
    override func awakeFromNib() {
        super.awakeFromNib()
        mainVw.setCorner(borderWidth: 0, borderColor: .none, cornerRadius: mainVw.frame.height/2)
    }
}
