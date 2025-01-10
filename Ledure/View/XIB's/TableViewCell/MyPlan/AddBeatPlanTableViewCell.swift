//
//  AddBeatPlanTableViewCell.swift
//  ledure
//
//  Created by Abhay on 20/11/24.
//

import UIKit
import DropDown

protocol BeatPlanDataCardNameCode: AnyObject {
    func sendData(data: [[String: String]]) 
}


class AddBeatPlanTableViewCell: UITableViewCell , UITextFieldDelegate {
    
   
    
    var cardsArray: [[String: String]] = []
    var searchTimer: Timer?
    weak var delegate: BeatPlanDataCardNameCode?
    var cardCode = ""
    var cardName = ""
    var bpid = ""
    var timing = "Morning"
    var priority = "High"
    var remarData = ""
    var currentDate = ""
    var currenttime = ""
    private let dropDown = DropDown()
    var beatPlanList = [BeatListModel]()
    var filteredSuggestions: [String] = []
    let listtableView = UITableView()
    
    //MARK: --outlets--
    @IBOutlet weak var customerLbl: UILabel!
    @IBOutlet weak var conrnerView: UIView!
    @IBOutlet weak var customerTxt: UITextField!
    @IBOutlet weak var timingBtn: UIButton!
    @IBOutlet weak var priorityBtn: UIButton!
    @IBOutlet weak var remarkTxt: UITextField!
    @IBOutlet weak var crossBtn: UIButton!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        beatPlanListApi()
        setupTableView()
        customerTxt.delegate = self
        remarData = remarkTxt.text ?? ""
        conrnerView.setCorner(borderWidth: 0.5, borderColor: AppColor.app_FontLightGray?.cgColor, cornerRadius: conrnerView.frame.width/18)
        timingBtn.setCorner(borderWidth: 1, borderColor: AppColor.app_BlackPrimary?.cgColor, cornerRadius: timingBtn.frame.width/18)
        priorityBtn.setCorner(borderWidth: 1, borderColor: AppColor.app_BlackPrimary?.cgColor, cornerRadius: priorityBtn.frame.width/18)
        remarkTxt.setCorner(borderWidth: 1, borderColor: AppColor.app_BlackPrimary?.cgColor, cornerRadius: remarkTxt.frame.width/34)
        customerTxt.setCorner(borderWidth: 1, borderColor: AppColor.app_BlackPrimary?.cgColor, cornerRadius: customerTxt.frame.width/34)
        customerTxt.addTarget(self, action: #selector(textFieldDidChange(_:)), for: .editingChanged)
        print("the card array is \(cardsArray)")
        
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        currentDate = formatter.string(from: Date())
        let formatter1 = DateFormatter()
        formatter1.dateFormat = "HH:mm a"
        currenttime = formatter1.string(from: Date())
        delegate?.sendData(data: cardsArray)
    }
    @objc func textFieldDidChange(_ textField: UITextField) {
        guard let text = customerTxt.text else { return }
        print("Current text: \(text)")
        guard let query = customerTxt.text, !query.isEmpty else {
            filteredSuggestions.removeAll()
            listtableView.isHidden = true
            return
        }
        let s = beatPlanList.filter { $0.CardName.lowercased().contains(query.lowercased()) }
        for data in s {
            filteredSuggestions.append(data.CardName)
        }
        listtableView.isHidden = filteredSuggestions.isEmpty
        listtableView.reloadData()
        searchTimer?.invalidate()
        searchTimer = Timer.scheduledTimer(timeInterval: 0.3, target: self, selector: #selector(filterData), userInfo: query, repeats: false)
        
    }
    @objc func filterData(timer: Timer) {
        guard let query = timer.userInfo as? String else { return }
        let filteredData = beatPlanList.filter { $0.CardName.lowercased().contains(query.lowercased()) }
        filteredSuggestions = filteredData.map { $0.CardName }
        listtableView.isHidden = filteredSuggestions.isEmpty
        listtableView.reloadData()
    }
    
    func setupTableView() {
        listtableView.frame = CGRect(x: self.customerTxt.bounds.minX, y: self.customerTxt.bounds.maxY + 45, width: contentView.frame.width - 40, height: 250)
        listtableView.isHidden = true  // Initially hidden
        listtableView.delegate = self
        listtableView.dataSource = self
        listtableView.register(UITableViewCell.self, forCellReuseIdentifier: "Cell")
        listtableView.layer.borderWidth = 1.0
        listtableView.layer.borderColor = UIColor.lightGray.cgColor
        listtableView.layer.cornerRadius = 5.0
        contentView.addSubview(listtableView)
        }
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
    }
    @IBAction func timingActn(_ sender: UIButton) {
        print(cardsArray)
        dropDown.anchorView = timingBtn
        dropDown.selectionAction = { [unowned self] (index: Int, item: String) in
            timing = item
            timingBtn.setTitle(item, for: .normal)
            
            let index = sender.tag
            print("the timing indexpath is \(index)")
            if !cardsArray.isEmpty {
                if cardsArray.indices.contains(index)  {
                    cardsArray[index]["Purpose"] = timing
                }
            }
        }
        delegate?.sendData(data: cardsArray)
        print("the card array is \(cardsArray)")
        dropDown.direction = .bottom
        dropDown.selectionBackgroundColor = AppColor.app_Green ?? .green
        dropDown.selectedTextColor = .white
        dropDown.bottomOffset = CGPoint(x: 0, y:timingBtn.frame.height)
        dropDown.dataSource = ["Morning", "Evening", "Afternoon"]
        dropDown.show()
    }
    @IBAction func priorityActn(_ sender: UIButton) {
        dropDown.anchorView = priorityBtn
        dropDown.selectionAction = { [unowned self] (index: Int, item: String) in
            priority = item
            priorityBtn.setTitle(priority, for: .normal)
            let index = sender.tag
            print("the priority indexpath is \(index)")
            if !cardsArray.isEmpty {
                if cardsArray.indices.contains(index) {
                    cardsArray[index]["Priority"] = priority
                }
            }
        }
        delegate?.sendData(data: cardsArray)
        dropDown.direction = .bottom
        dropDown.selectionBackgroundColor = AppColor.app_Green ?? .green
        dropDown.selectedTextColor = .white
        dropDown.bottomOffset = CGPoint(x: 0, y:priorityBtn.frame.height)
        dropDown.dataSource = ["High", "Medium", "Low"]
        dropDown.show()
    }
    // MARK: - UITextFieldDelegate Methods
    func textFieldDidBeginEditing(_ textField: UITextField) {
        textField.layer.borderColor = UIColor.green.cgColor
        textField.layer.borderWidth = 2.0

        if textField == customerTxt {
            customerLbl.textColor = UIColor.green
        } else {
           
        }
    }
    func textFieldDidEndEditing(_ textField: UITextField) {
        textField.layer.borderColor = AppColor.app_BlackPrimary?.cgColor
        textField.layer.borderWidth = 1.0
        customerLbl.textColor = .black
        if textField == customerTxt {
//            if let tableView = self.superview as? UITableView {
//                if let indexPath = tableView.indexPath(for: self) {
//                    print("TextField in cell at index path: \(indexPath)")
//                    let index = indexPath.item
//                    print("the customer indexpath is \(index)")
//                  //  cardName = customerTxt.text ?? ""
//                    guard let targetName = customerTxt.text, !targetName.isEmpty else { return }
//                    print("the text is: \(customerTxt.text)")
//                        if let result = beatPlanList.first(where: { $0.CardName == targetName }) {
//                        cardCode = result.CardCode
//                        bpid = String(result.id)
//                        print("Found ID: \(cardCode), \(bpid)")
//                        if !cardsArray.isEmpty {
//                            if cardsArray.indices.contains(index)  {
//                                cardsArray[index]["CardCode"] = cardCode
//                                cardsArray[index]["bpid"] = bpid
//                                cardsArray[index]["CardName"] = cardName
//                            }
//                        }
//                    } else {
//                        print("No match found")
//                    }
//                    print("the cards array is \(cardsArray)")
//                    delegate?.sendData(data: cardsArray)
//                }
//            }
        } else if textField == remarkTxt {
            if let tableView = self.superview as? UITableView {
                if let indexPath = tableView.indexPath(for: self) {
                    print("TextField in cell at index path: \(indexPath)")
                    let index = indexPath.item
                    print("the remark indexpath is \(index)")
                    if cardsArray.indices.contains(index) {
                        cardsArray[index]["Remark"] = remarkTxt.text ?? ""
                    }
                }
                delegate?.sendData(data: cardsArray)
            }
            
        }
        //customerLbl.textColor = .black
    }
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        // Dismiss the keyboard
        if textField == customerTxt {
            customerTxt.resignFirstResponder()
        } else if textField == remarkTxt {
            remarkTxt.resignFirstResponder()
        }
        return true
    }
    func beatPlanListApi() {
        
        let requestDic = [
                          "SalesEmployeeCode": singleton().SalesEmployeeCode,
                          ]  as [String : Any]
        print(requestDic)
        Debug.log("Req is  ==\(requestDic)")

        ServiceHelper.request(requestDic, method: .post, apiName: API_beatPlanDropList, hudType: .simple) {(result, error, code) in

            if result == nil{  AlertController.alert(title: "", message: "Something went wrong.");return}
            
            let responseDict = result as! [String:Any]
            let responseCode = responseDict.validatedValue("status", expected: "" as AnyObject) as! String
            let responseMessagefromServer = responseDict.validatedValue("message", expected: "" as AnyObject) as! String
            if responseCode == String(200)
            {
                
                let resultsTempDict = responseDict.validatedValue("data", expected: [[:]] as AnyObject) as! [[String : Any]]
                self.beatPlanList.removeAll()
               
                self.beatPlanList = BeatListModel.beatListData(responseArray: resultsTempDict)
                self.listtableView.reloadData()
                
                Debug.log("Response  ==\(responseDict)")
            }
            else
            {
                AlertController.alert(message: responseMessagefromServer)
            }
        }
            
      
       
    }
}
extension AddBeatPlanTableViewCell : UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
            return filteredSuggestions.count
        }

        func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
            // Create and return cell for each suggestion
            let cell = tableView.dequeueReusableCell(withIdentifier: "Cell", for: indexPath)
            cell.textLabel?.text = filteredSuggestions[indexPath.item]
            return cell
        }

        // MARK: - UITableViewDelegate

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        // When a suggestion is selected, update the text field and hide the table view
        customerTxt.text = filteredSuggestions[indexPath.item]
        listtableView.isHidden = true
        customerTxt.resignFirstResponder() // Close the keyboard
          self.contentView.endEditing(true)
        if let tableView = self.superview as? UITableView {
            if let indexPath = tableView.indexPath(for: self) {
                print("TextField in cell at index path: \(indexPath)")
                let index = indexPath.item
                print("the customer indexpath is \(index)")
              //  cardName = customerTxt.text ?? ""
                guard let targetName = customerTxt.text, !targetName.isEmpty else { return }
                print("the text is: \(customerTxt.text)")
                    if let result = beatPlanList.first(where: { $0.CardName == targetName }) {
                    cardCode = result.CardCode
                    bpid = String(result.id)
                    print("Found ID: \(cardCode), \(bpid)")
                    if !cardsArray.isEmpty {
                        if cardsArray.indices.contains(index)  {
                            cardsArray[index]["CardCode"] = cardCode
                            cardsArray[index]["bpid"] = bpid
                            cardsArray[index]["CardName"] = targetName
                        }
                    }
                } else {
                    print("No match found")
                }
                print("the cards array is \(cardsArray)")
                delegate?.sendData(data: cardsArray)
            }
        }
    }
}
