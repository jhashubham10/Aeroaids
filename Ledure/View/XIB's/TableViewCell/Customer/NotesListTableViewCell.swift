//
//  NotesListTableViewCell.swift
//  ledure
//
//  Created by Abhay on 27/11/24.
//

import UIKit

class NotesListTableViewCell: UITableViewCell {
    
   
    @IBOutlet weak var titleLbl: UILabel!
    @IBOutlet weak var mainVw: UIView!
    @IBOutlet weak var remarkLbl: UILabel!
    @IBOutlet weak var imageVw: UIImageView!
    @IBOutlet weak var subtitleLbl: UILabel!
    @IBOutlet weak var imageHeight: NSLayoutConstraint!
    
    
    override func awakeFromNib() {
        super.awakeFromNib()
        mainVw.setCorner(borderWidth: 1, borderColor: AppColor.app_FontLightGray?.cgColor, cornerRadius: mainVw.frame.width/30)
       
        //updateConstraints()
    }
    override func updateConstraints() {
        super.updateConstraints()
        if imageVw.image == nil {
            
        } else {
            imageHeight.constant = 40
        }
        contentView.layoutIfNeeded()
    }
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        
    }
    
}

