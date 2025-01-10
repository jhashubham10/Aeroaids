//
//  StockGroupHeaderTableViewCell.swift
//  BridgeB2C
//
//  Created by Ashutosh on 08/09/23.
//

import UIKit

class StockGroupHeaderTableViewCell: UITableViewCell {

    
    @IBOutlet weak var rawMaterialStockGroupLabel: UILabel!
    
    @IBOutlet weak var priceLabelStockGroup: UILabel!
    
    
    @IBOutlet weak var amountNumberStockGroupLabel: UILabel!
    
    @IBOutlet weak var dropdownStockGroupBtn: UIButton!
    
    
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

       
    }
    
}
