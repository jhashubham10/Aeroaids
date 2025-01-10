//
//  CartTableViewCell.swift
//  DMSApps
//
//  Created by mac on 29/03/24.
//

import UIKit

class CartTableViewCell: UITableViewCell {
    var imageURL: URL? // To track the current image loading task

    @IBOutlet weak var AdditionalDiscountStaticLbl: UILabel!
    @IBOutlet weak var SpecialDiscountStaticLbl: UILabel!
    @IBOutlet weak var DealerDiscountStaticLbl: UILabel!
    @IBOutlet weak var AdditionalDiscountLbl: UILabel!
    //@IBOutlet weak var GSTStaicLbl: UILabel!
    @IBOutlet weak var ItemImageView: UIImageView!
    @IBOutlet weak var QuantityLbl: UILabel!
    @IBOutlet weak var DealerDicountLbl: UILabel!
    @IBOutlet weak var SpecialDiscountLbl: UILabel!
    @IBOutlet weak var PlusMinusView: UIView!
    @IBOutlet weak var billingAmtLbl: UILabel!
    @IBOutlet weak var DeleteIcon: UIButton!
    @IBOutlet weak var discountLbl: UILabel!
    @IBOutlet weak var ItemNameLbl: UILabel!
    @IBOutlet weak var MinusBttn: UIButton!
    @IBOutlet weak var PlusBttn: UIButton!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
