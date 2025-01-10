//
//  LeaveListTableViewCell.swift
//  ledure
//
//  Created by Abhay on 29/10/24.
//

import UIKit

class LeaveListTableViewCell: UITableViewCell {

    var leaveStatus = ["","Pending","Approved","rejected"]
    
    @IBOutlet weak var mainVw: UIView!
    @IBOutlet weak var dateBtn: UIButton!
    @IBOutlet weak var leaveTypeLbl: UILabel!
    @IBOutlet weak var leaveStatusLbl: UILabel!
    @IBOutlet weak var editBtn: UIButton!
    @IBOutlet weak var pedningBtn: UIButton!
    override func awakeFromNib() {
        super.awakeFromNib()
        mainVw.setCorner(borderWidth: 1, borderColor: UIColor.lightGray.cgColor, cornerRadius: mainVw.frame.height/8)
        dateBtn.setCorner(borderWidth: 1, borderColor: UIColor.lightGray.cgColor, cornerRadius: dateBtn.frame.height/4)
    }
    
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

    }
    
}
