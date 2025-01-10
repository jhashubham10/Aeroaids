//
//  FooterOrderTableViewCell.swift
//  DMSApp
//
//  Created by mac on 07/03/24.
//

import UIKit

class FooterOrderTableViewCell: UITableViewCell {

    @IBOutlet weak var OrderUnderApprovalBttn: UIButton!
    @IBOutlet weak var OrderWiseBttn: UIButton!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
