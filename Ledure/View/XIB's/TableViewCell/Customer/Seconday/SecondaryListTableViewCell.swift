//
//  CustomerListTableViewCell.swift
//  ledure
//
//  Created by Abhay on 25/11/24.
//

import UIKit

class SecondaryListTableViewCell: UITableViewCell {

    @IBOutlet weak var mainVw: UIView!
    @IBOutlet weak var profileImg: UIImageView!
    @IBOutlet weak var titleLbl: UILabel!
    @IBOutlet weak var locationBtn: UIButton!
    @IBOutlet weak var subtitleLbl: UILabel!
    @IBOutlet weak var mobileLbl: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        mainVw.setShadowColor(shadowColor: AppColor.app_FontLightGray?.cgColor)
        
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

       
    }
    
}
