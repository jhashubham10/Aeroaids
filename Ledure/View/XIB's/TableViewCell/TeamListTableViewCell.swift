//
//  TeamListTableViewCell.swift
//  ledure
//
//  Created by Abhay on 29/10/24.
//

import UIKit

class TeamListTableViewCell: UITableViewCell {

    @IBOutlet weak var profileIconImg: UIImageView!
    @IBOutlet weak var teamNameLbl: UILabel!
    @IBOutlet weak var rightArrowBtn: UIButton!
    override func awakeFromNib() {
        super.awakeFromNib()
        
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)


    }
    
}
