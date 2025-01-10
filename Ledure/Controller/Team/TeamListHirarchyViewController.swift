//
//  TeamListHirarchyViewController.swift
//  ledure
//
//  Created by Abhay on 03/11/24.
//

import UIKit
import Alamofire
class TeamListHirarchyViewController: UIViewController, AddNewDataDelegate{

    var tableDataIndex = 0
    var navigationName: String = "Team"
   
    var rootEmployees : [EmployeeListModel] = []
    var displayedEmployees : [EmployeeListModel] = []
    var selectedIndex = 0
      
    
    var flatData: [TeamListModel] = []
    var data = [TeamListModel]()
    var teamlist = [TeamListModel]()
    var reportees = [TeamListModel]()
    //private var filteredItemList = [TeamListModel]()
    
    
    
    @IBOutlet weak var titleNameNavigation: UILabel!
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var searchView: UIView!
    override func viewDidLoad() {
        super.viewDidLoad()
        secondApiCall()
        updateDisplayedEmployees()
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        
       
       // resetHierarchyExpansion()
      
        
        titleNameNavigation.text = navigationName
        tableView.register(UINib(nibName: "TeamListHirarchyTableViewCell", bundle: nil), forCellReuseIdentifier: "TeamListHirarchyTableViewCell")
        searchView.setCorner(borderWidth: 1, borderColor: AppColor.greenThemeColor?.cgColor, cornerRadius: searchView.frame.height/2)
        NotificationCenter.default.addObserver(self, selector: #selector(reloadEmployeeList(_ :)), name: .exployeeListReload, object: nil)
    }
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        
        // Optional: Reset all employees to collapsed state when navigating away
        //resetHierarchyExpansion()
    }

    
    
    @objc func reloadEmployeeList(_ notification: Notification) {
//        self.rootEmployees.removeAll()
//        self.displayedEmployees.removeAll()
//        loadSampleData()
//        updateDisplayedEmployees()


    }
    // Update displayed employees by flattening the hierarchy
        func updateDisplayedEmployees() {
            displayedEmployees = []
            for employee in rootEmployees {
                addEmployeeToDisplay(employee, level: 0)
            }
        }
        
        // Recursive function to flatten the hierarchy and add employees to the displayed list
    func addEmployeeToDisplay(_ employee: EmployeeListModel, level: Int) {
            displayedEmployees.append(employee)
            
            // If the employee is expanded, add reportees recursively
            if employee.isExpanded {
                for reportee in employee.reportees {
                    addEmployeeToDisplay(reportee, level: level + 1)
                }
            }
        }
        
        // Handle expand/collapse toggle
        func toggleExpandCollapse(at index: Int) {
//            guard index >= 0 && index < displayedEmployees.count else {
//                   print("Index \(index) is out of bounds for displayedEmployees with count \(displayedEmployees.count)")
//                   return
//               }
            var employee = displayedEmployees[index]
            employee.isExpanded.toggle()
            
            // Update the original data structure with the changed state
            updateEmployeeInHierarchy(employee, in: &rootEmployees)
            
            // Update the displayed list and reload the table view
            updateDisplayedEmployees()
            tableView.reloadData()
        }
        
        // Update the employee's state in the original hierarchy
        func updateEmployeeInHierarchy(_ updatedEmployee: EmployeeListModel, in employees: inout [EmployeeListModel]) {
            
            for i in 0..<employees.count {
                if employees[i].id == updatedEmployee.id {
                    employees[i] = updatedEmployee
                    return
                }
                updateEmployeeInHierarchy(updatedEmployee, in: &employees[i].reportees)
            }
        }

    func resetHierarchyExpansion() {
        for i in 0..<rootEmployees.count {
            resetEmployeeExpansion(&rootEmployees[i])
        }
        updateDisplayedEmployees()
    }

    func resetEmployeeExpansion(_ employee: inout EmployeeListModel) {
        employee.isExpanded = false
        for i in 0..<employee.reportees.count {
            resetEmployeeExpansion(&employee.reportees[i])
        }
    }
    
    
    @IBAction func backButtonTapped(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
    }
    
//    @IBAction func SearchBttnAction(_ sender: UIButton) {
//        
//        let search = self.storyboard?.instantiateViewController(withIdentifier: "SearchPopUpViewController") as! SearchPopUpViewController
//        search.modalPresentationStyle = .overFullScreen
//       // search.delegate = self
//        self.present(search, animated: false)
//    }
//    
    func didAddTapped(id: Int) {
        guard id >= 0 && id < displayedEmployees.count else {
                print("Index \(id) is out of bounds for displayedEmployees with count \(displayedEmployees.count)")
                return
            }
        
         let titleName = displayedEmployees[id].salesEmployeeName
        let salesemployeeCode = displayedEmployees[id].salesEmployeeCode
        if tableDataIndex == 0 {
            let vc = TeamStatusLocationViewController.instantiate(fromAppStoryboard: .ExpenseModule)
            vc.titleName = titleName
            vc.salesEmployeeCode = salesemployeeCode
            self.navigationController?.pushViewController(vc, animated: false)
        } else if tableDataIndex == 1 {
            let vc = LeaveListViewController.instantiate(fromAppStoryboard: .ExpenseModule)
            vc.isfromAttendace = true
            vc.tableDataIndex = 1
            vc.titleName = displayedEmployees[id].fullName
            vc.salesEmployeeCode = displayedEmployees[id].salesEmployeeCode
            self.navigationController?.pushViewController(vc, animated: false)
        } else if tableDataIndex == 2 {
            let vc = LeaveListViewController.instantiate(fromAppStoryboard: .ExpenseModule)
            vc.isfromAttendace = true
            vc.tableDataIndex = 2
            vc.titleName = displayedEmployees[id].fullName
            vc.salesEmployeeCode = displayedEmployees[id].salesEmployeeCode
            self.navigationController?.pushViewController(vc, animated: false)
        } else if tableDataIndex == 3 {
            let vc = LeaveListViewController.instantiate(fromAppStoryboard: .ExpenseModule)
            vc.titleName = displayedEmployees[id].fullName
            vc.salesEmployeeCode = displayedEmployees[id].salesEmployeeCode
            vc.isfromAttendace = false
            vc.tableDataIndex = 3
            self.navigationController?.pushViewController(vc, animated: false)
        } else if tableDataIndex == 4 {
            let vc = MyPlanViewController.instantiate(fromAppStoryboard: .Dashboard)
//            vc.titleName = displayedEmployees[id].fullName
            vc.salesEmployeeCode = displayedEmployees[id].salesEmployeeCode
//            vc.isfromAttendace = false
//            vc.tableDataIndex = 4
            self.navigationController?.pushViewController(vc, animated: false)
        }
        
    }
    func getHierarchyLevel(for employee: EmployeeListModel, in hierarchy: [EmployeeListModel], level: Int = 0) -> Int {
        for parentEmployee in hierarchy {
            if parentEmployee.reportees.contains(where: { $0.id == employee.id }) {
                return level + 1
            }
            let foundLevel = getHierarchyLevel(for: employee, in: parentEmployee.reportees, level: level + 1)
            if foundLevel > level { // If foundLevel is greater, it means the employee exists in the hierarchy
                return foundLevel
            }
        }
        return level
    }
    func setEdgeInsets(for button: UIButton, hierarchyLevel: Int) {
        let leftInset = CGFloat(hierarchyLevel * 20) // Adjusting 20 points per hierarchy level
        button.contentEdgeInsets = UIEdgeInsets(top: 0, left: leftInset, bottom: 0, right: 0)
    }
   
}

extension TeamListHirarchyViewController: UITableViewDataSource, UITableViewDelegate {

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        //  return reportees.count
        return displayedEmployees.count
        
    }
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(
            withIdentifier: "TeamListHirarchyTableViewCell",
            for: indexPath
        ) as! TeamListHirarchyTableViewCell
        let employee = displayedEmployees[indexPath.row]
        
        // Configure the cell based on the employee and its hierarchy level
        
        cell.configure(with: employee, isExpanded: employee.isExpanded, level: indexPath.row)
        cell.delegate = self
        print("the level is \(indexPath.row)")
        

        let hierarchyLevel = getHierarchyLevel(for: employee, in: rootEmployees)

            // Set the button's edge insets based on hierarchy level
        if indexPath.row == 0 {
            cell.leftSideArrowBtn.contentEdgeInsets = UIEdgeInsets(top: 0, left: 10, bottom: 0, right: 0)
        } else {
            setEdgeInsets(for: cell.leftSideArrowBtn, hierarchyLevel: hierarchyLevel)
        }
         
        return cell
    }
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        selectedIndex = indexPath.row
        toggleExpandCollapse(at: indexPath.row)
        
       
    }
}



extension TeamListHirarchyViewController {
    func secondApiCall() {
        var requestDic = [String:Any]()
        singleton().SalesEmployeeCode = UserDefaults.standard.value(forKey: "_SalesEmployeeCode_") as! String
        requestDic = ["SalesEmployeeCode": singleton().SalesEmployeeCode
          
        ]  as [String : Any]
        var url = DEVELOPMENT_WEBSERVICES_BASEURL + API_User_Reporting_Schemes
        AF.request(url, method: .post, parameters: requestDic, encoding: JSONEncoding.default)
            .responseDecodable(of: EmployeeBaseListModel.self) { [self] response in
                switch response.result {
                case .success(let data):
                    print("Success with response: \(data)")
             
                    self.rootEmployees = data.data
        
                    self.updateDisplayedEmployees()
                    self.tableView.reloadData()
                case .failure(let error):
                    print("Error: \(error)")
                }
            }
    }
    
}
//extension TeamListHirarchyViewController : UITextFieldDelegate {
//    
//    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
//        // Update the search query
//        if let text = textField.text as NSString? {
//            searchTextData = text.replacingCharacters(in: range, with: string)
//        }
//
//        // Cancel the previous timer
//        searchTimer?.invalidate()
//         // Set a new timer to make the API call after a brief delay (e.g., 0.5 seconds)
//        searchTimer = Timer.scheduledTimer(withTimeInterval: 1, repeats: false) { [weak self] _ in
// 
//         self?.API_DOCUMENTS_LISTS()
//          
//      }
//        return true
//    }
//    
//    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
//        textField.resignFirstResponder()
//        return true
//    }
//    
//}

