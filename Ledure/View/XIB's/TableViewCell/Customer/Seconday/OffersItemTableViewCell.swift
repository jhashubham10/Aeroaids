//
//  OffersItemTableViewCell.swift
//  DMSApps
//
//  Created by mac on 03/05/24.
//

import UIKit

class OffersItemTableViewCell: UITableViewCell {
    var imageURL: URL? // To track the current image loading task
    @IBOutlet weak var ImageTapBttn: UIButton!

    @IBOutlet weak var CrossIconBttn: UIButton!
    @IBOutlet weak var SpqValueChngeLbl: UILabel!
    @IBOutlet weak var ItemImageView: UIImageView!
    @IBOutlet weak var DiscountLbl: UILabel!
    @IBOutlet weak var MinusBttn: UIButton!
    @IBOutlet weak var PlusBttn: UIButton!
    @IBOutlet weak var QuantityLbl: UILabel!
    @IBOutlet weak var ItemCodeLbl: UILabel!
    @IBOutlet weak var ItemPerPackageLbl: UILabel!
    @IBOutlet weak var PriceLbl: UILabel!
    @IBOutlet weak var ItemNameLbl: UILabel!
    @IBOutlet weak var oldPriceLbl: UILabel!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
