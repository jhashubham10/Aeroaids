//
//  BankDetailsViewController.swift
//  DMSApps
//
//  Created by mac on 05/06/24.
//

import UIKit

class BankDetailsTableCell: UITableViewCell {
    
    
    @IBOutlet weak var BankNameLbl: UILabel!
    @IBOutlet weak var SecondNameLbl: UILabel!
    @IBOutlet weak var ThirdNameLbl: UILabel!
    @IBOutlet weak var FourthNameLbl: UILabel!
    
    @IBOutlet weak var FifthNameLbl: UILabel!
    @IBOutlet weak var SixthNameLbl: UILabel!
    @IBOutlet weak var SeventhNameLbl: UILabel!


}


class BankDetailsViewController: UIViewController {

    @IBOutlet weak var Titelbl: UILabel!
    
    @IBOutlet weak var TableView: UITableView!
    @IBOutlet weak var SegmentTab: UISegmentedControl!
    @IBOutlet weak var ScannerImg: UIImageView!
    override func viewDidLoad() {
        super.viewDidLoad()
        Titelbl.text = "Scan & Pay in a Flash!!"
        TableView.separatorStyle = .none
        TableView.delegate = self
        TableView.dataSource = self
        self.TableView.isHidden = true
        TableView.isScrollEnabled = false
        // Do any additional setup after loading the view.
    }
    
    @IBAction func BackBttnAction(_ sender: UIButton) {
        
        self.dismiss(animated: true)
    }
 
    @IBAction func SegmentsTabAction(_ sender: UISegmentedControl) {
        
        if SegmentTab.selectedSegmentIndex == 0{
            
            Titelbl.text = "Scan & Pay in a Flash!!"
            ScannerImg.isHidden = false
            self.TableView.isHidden = true

        }else{
            Titelbl.text = "Pay With Bank Details"
            ScannerImg.isHidden = true
            self.TableView.isHidden = false

        }
    }
    
}
extension BankDetailsViewController : UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 1
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let cell = tableView.dequeueReusableCell(withIdentifier: "BankDetailsTableCell", for: indexPath) as! BankDetailsTableCell
        
        cell.BankNameLbl.text = "Account Name: Ledure Lightings Ltd."
        cell.SecondNameLbl.text = "Account No: 499293587001"
        cell.ThirdNameLbl.text = "Account Type: Current"
        cell.FourthNameLbl.text = "Bank Name: HSBC"
        cell.FifthNameLbl.text = "Bank Branch: NOIDA (U.P.)"
        cell.SixthNameLbl.text = "IFSC Code: HSBC0110007"
        cell.SeventhNameLbl.text = "MICR Code: 110039007"
 
        return cell
        
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        
    }
 
    func tableView(_ tableView: UITableView, willDisplay cell: UITableViewCell, forRowAt indexPath: IndexPath) {
        
     }
}
