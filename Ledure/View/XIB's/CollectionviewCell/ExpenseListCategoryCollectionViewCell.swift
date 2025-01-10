//
//  ExpenseListCategoryCollectionViewCell.swift
//  ledure
//
//  Created by Abhay on 01/11/24.
//

import UIKit

class ExpenseListCategoryCollectionViewCell: UICollectionViewCell {
    
    @IBOutlet weak var categoryBtn: UIButton!
    @IBOutlet weak var mainVw: UIView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        categoryBtn.setCorner(borderWidth: 0, borderColor: .none, cornerRadius: categoryBtn.frame.height/3)
        
    }
}
