//
//  StockItemTableViewCell.swift
//  BridgeB2C
//
//  Created by Ashutosh on 10/02/23.
//

import UIKit

class StockItemTableViewCell: UITableViewCell {

    @IBOutlet weak var StackView: UIStackView!
    @IBOutlet weak var NameLbl: UILabel!
    @IBOutlet weak var PriceLbl: UILabel!
    @IBOutlet weak var QuantityLbl: UILabel!
    override func awakeFromNib() {
        super.awakeFromNib()
        
        StackView.axis = .horizontal // Stack items vertically
        StackView.spacing = 8 // Set spacing between labels

         // Set constraints to make the stack view fill the parent view
        StackView.translatesAutoresizingMaskIntoConstraints = false
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
