//
//  headerTableViewCell.swift
//  BridgeB2C
//
//  Created by Ashutosh on 09/02/23.
//

import UIKit

class headerTableViewCell: UITableViewCell {

    @IBOutlet weak var headericon: UIImageView!
    @IBOutlet weak var titelLbl: UILabel!
    @IBOutlet weak var DropIconBttn: UIButton!

    @IBOutlet weak var SelectBttn: UIButton!
    @IBOutlet weak var ImageWidthConstraints: NSLayoutConstraint!
    @IBOutlet weak var PriceLbl: UILabel!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
