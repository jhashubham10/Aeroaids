//
//  AttendanceTableViewCell.swift
//  ledure
//
//  Created by Abhay on 28/10/24.
//

import UIKit

class AttendanceTableViewCell: UITableViewCell {

  
    @IBOutlet weak var dataLbl: UILabel!
    @IBOutlet weak var timecheckIN: UILabel!
    @IBOutlet weak var CheckOutTimeLbl: UILabel!
    @IBOutlet weak var totlHrsLbl: UILabel!
    @IBOutlet weak var checkInImgBtn: UIButton!
    @IBOutlet weak var checkOutImgBtn: UIButton!
    @IBOutlet weak var checkInLocationBtn: UIButton!
    @IBOutlet weak var checkOutLocationBtn: UIButton!
    @IBOutlet weak var mainvw: UIView!
    override func awakeFromNib() {
        super.awakeFromNib()
        mainvw.setCorner(borderWidth: 1, borderColor: UIColor.black.cgColor, cornerRadius: mainvw.frame.height / 6)
    }
    
    @IBAction func checkOutLocationBtnActn(_ sender: Any) {
        
    }
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        
    }
    
}
