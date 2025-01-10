//
//  ExpenseListTableViewCell.swift
//  ledure
//
//  Created by Abhay on 29/10/24.
//

import UIKit

class ExpenseListTableViewCell: UITableViewCell {

    @IBOutlet weak var mainVw: UIView!
    @IBOutlet weak var dateBtn: UIButton!
    @IBOutlet weak var expenseTypeLbl: UILabel!
    @IBOutlet weak var expenseStatus: UIButton!
    override func awakeFromNib() {
        super.awakeFromNib()
        mainVw.setCorner(borderWidth: 1, borderColor: UIColor.lightGray.cgColor, cornerRadius: mainVw.frame.height/8)
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
