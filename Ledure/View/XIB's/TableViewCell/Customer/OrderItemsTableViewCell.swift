//
//  OrderItemsTableViewCell.swift
//  
//
//  Created by mac on 10/03/24.
//

import UIKit

class OrderItemsTableViewCell: UITableViewCell {

    @IBOutlet weak var ImageTapBttn: UIButton!
    var imageURL: URL? // To track the current image loading task
    @IBOutlet weak var ItemImageView: UIImageView!
    @IBOutlet weak var SpqValueChngeLbl: UILabel!
    @IBOutlet weak var MinusBttn: UIButton!
    @IBOutlet weak var PlusBttn: UIButton!
    @IBOutlet weak var QuantityLbl: UILabel!
    @IBOutlet weak var DateLbl: UILabel!
    @IBOutlet weak var ItemPerPackageLbl: UILabel!
    @IBOutlet weak var PriceLbl: UILabel!
    @IBOutlet weak var ItemNameLbl: UILabel!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
