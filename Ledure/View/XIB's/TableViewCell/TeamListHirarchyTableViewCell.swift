//
//  TeamListHirarchyTableViewCell.swift
//  ledure
//
//  Created by Abhay on 03/11/24.
//

import UIKit
protocol AddNewDataDelegate: AnyObject{
    func didAddTapped(id: Int)

}


class TeamListHirarchyTableViewCell: UITableViewCell {

    weak var delegate: AddNewDataDelegate?
    var id = Int()
    @IBOutlet weak var leftSideArrowBtn: UIButton!
    @IBOutlet weak var teamNameLbl: UILabel!
    @IBOutlet weak var rightSideArrowBtn: UIButton!
    @IBOutlet weak var leftConstraitn: NSLayoutConstraint!
    override func awakeFromNib() {
        super.awakeFromNib()
        
    }
    func configure(with employee: EmployeeListModel, isExpanded: Bool, level: Int) {
        id = level
        if level == 0 {
            teamNameLbl.text = "\(employee.fullName)"
        } else {
            teamNameLbl.text = "\(employee.fullName) -(\(employee.employeeID))"
        }
          // roleLabel.text = employee.role
           self.indentationLevel = level
           self.indentationWidth = 0
        let hasTwoOrMoreReportees = employee.reportees.count >= 2
        let indent = CGFloat(level * 20)
        let leftInset: CGFloat = hasTwoOrMoreReportees ? 20.0 : 0.0
      //  leftSideArrowBtn.contentEdgeInsets = UIEdgeInsets(top: 0, left: leftInset, bottom: 0, right: 0)
        
       
        
       // leftSideArrowBtn.contentEdgeInsets = UIEdgeInsets(top: 0, left: indent, bottom: 0, right: 0)
          
        leftSideArrowBtn.isHidden = employee.reportees.isEmpty
           if !employee.reportees.isEmpty {
               print(level)
               
             //  rightSideArrowBtn.isHidden = false
              // leftConstraitn.constant += 5
              // leftSideArrowBtn.setTitle(isExpanded ? "Collapse" : "Expand", for: .normal)
           } else {
               
           }
       }
    
    @IBAction func addBtnAction(_ sender: Any) {
        delegate?.didAddTapped(id: id)
    }
    
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

    }
    
}
