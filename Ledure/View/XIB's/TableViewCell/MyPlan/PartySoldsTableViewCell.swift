//
//  PartySoldsTableViewCell.swift
//  BridgeB2C
//
//  Created by Ashutosh on 12/06/23.
//

import UIKit

class PartySoldsTableViewCell: UITableViewCell {

    @IBOutlet weak var AmountTextLbl: UILabel!
    @IBOutlet weak var UnitPriceLbl: UILabel!
    @IBOutlet weak var totalQuantityLbl: UILabel!
    @IBOutlet weak var ItemNameLbl: UILabel!
    @IBOutlet weak var DateLbl: UILabel!
    
    @IBOutlet weak var partyStackView: UIStackView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
