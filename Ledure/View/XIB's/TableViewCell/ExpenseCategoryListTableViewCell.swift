//
//  ExpenseCategoryListTableViewCell.swift
//  ledure
//
//  Created by Abhay on 01/11/24.
//

import UIKit

class ExpenseCategoryListTableViewCell: UITableViewCell {

    @IBOutlet weak var profileIconImg: UIImageView!
    @IBOutlet weak var nameLbl: UILabel!
    @IBOutlet weak var addBtn: UIButton!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
