//
//  PendingSaleOrderHeaderTableCell.swift
//  DMSApps
//
//  Created by mac on 11/04/24.
//

import UIKit

class PendingSaleOrderHeaderTableCell: UITableViewCell {

    @IBOutlet weak var LeadingConstraints: NSLayoutConstraint!
    @IBOutlet weak var FilterBttn: UIButton!
    @IBOutlet weak var TitleLbl: UILabel!
    @IBOutlet weak var itemNameLbl: UILabel!
    @IBOutlet weak var AmountLbl: UILabel!
    @IBOutlet weak var ItemCodeLbl: UILabel!
    
    @IBOutlet weak var QuantityFilterBttn: UIButton!
    @IBOutlet weak var AmountFilterBttn: UIButton!
    @IBOutlet weak var QuantityLbl: UILabel!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
