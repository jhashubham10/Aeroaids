//
//  MyBeatPlanTableViewCell.swift
//  ledure
//
//  Created by Abhay on 13/11/24.
//

import UIKit

class MyBeatPlanTableViewCell: UITableViewCell {

    @IBOutlet weak var mainVw: UIView!
    @IBOutlet weak var profileImg: UIImageView!
    @IBOutlet weak var callingImg: UIImageView!
    @IBOutlet weak var circleVw: UIView!
    @IBOutlet weak var titleLbl: UILabel!
    @IBOutlet weak var cityLbl: UILabel!
    @IBOutlet weak var timingLbl: UILabel!
    @IBOutlet weak var approveStatusLbl: UILabel!
    @IBOutlet weak var priorityLbl: UILabel!
    @IBOutlet weak var remarkLbl: UILabel!
    @IBOutlet weak var directionBtn: UIButton!
    @IBOutlet weak var rescheduelBtn: UIButton!
    override func awakeFromNib() {
        super.awakeFromNib()
        mainVw.setShadowColor(shadowColor: AppColor.app_FontLightGray?.cgColor)
        circleVw.setCorner(borderWidth: 0, borderColor: nil, cornerRadius: circleVw.frame.width/2)
        directionBtn.setCorner(borderWidth: 1, borderColor: AppColor.app_GrayText?.cgColor, cornerRadius: directionBtn.frame.height/4)
        rescheduelBtn.setCorner(borderWidth: 1, borderColor: AppColor.app_GrayText?.cgColor, cornerRadius: rescheduelBtn.frame.height/4)
       
    }
    
    @IBAction func imageBtnActn(_ sender: Any) {
        
    }
    @IBAction func callingBtnActn(_ sender: Any) {
        
    }
    @IBAction func rescheduelBtnActn(_ sender: Any) {
        
    }
    @IBAction func mapBtnActn(_ sender: Any) {
        
    }
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        
    }
    
}
