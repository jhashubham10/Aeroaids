//
//  PendingSaleOrderListTableCell.swift
//  DMSApps
//
//  Created by mac on 11/04/24.
//

import UIKit

class PendingSaleOrderListTableCell: UITableViewCell {
    @IBOutlet weak var ItemNameLbl: UILabel!
    @IBOutlet weak var AmountLbl: UILabel!
    @IBOutlet weak var QuantityLbl: UILabel!
    @IBOutlet weak var ItemCodeLbl: UILabel!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
  
