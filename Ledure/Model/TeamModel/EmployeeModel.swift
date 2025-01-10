//
//  EmployeeModel.swift
//  ledure
//
//  Created by Abhay on 14/11/24.
//

import Foundation
struct EmployeeBaseListModel: Codable {
    let message: String
    let status: Int
    let data: [EmployeeListModel]
}

// MARK: - Datum
struct EmployeeListModel: Codable {
    var id: Int
    var salesEmployeeCode, salesEmployeeName, employeeID: String
    var firstName, lastName: String?
    var mobile, role, fullName: String
    var reportees: [EmployeeListModel]

    var isExpanded: Bool = false
    enum CodingKeys: String, CodingKey {
        case id
        case salesEmployeeCode = "SalesEmployeeCode"
        case salesEmployeeName = "SalesEmployeeName"
        case employeeID = "EmployeeID"
        case firstName, lastName
        case mobile = "Mobile"
        case role
        case fullName = "full_name"
        case reportees
    }
    init(id: Int, salesEmployeeCode: String, salesEmployeeName: String, employeeID: String, firstName: String?, lastName: String?, mobile: String, role: String, fullName: String, reportees: [EmployeeListModel]) {
        self.id = id
        self.salesEmployeeCode = salesEmployeeCode
        self.salesEmployeeName = salesEmployeeName
        self.employeeID = employeeID
        self.firstName = firstName
        self.lastName = lastName
        self.mobile = mobile
        self.role = role
        self.fullName = fullName
        self.reportees = reportees
      //  self.isExpanded = isExpanded
    }
}
//import UIKit
//
//
//class TeamUserAdapter: NSObject, UICollectionViewDataSource, UICollectionViewDelegate, UICollectionViewDelegateFlowLayout {
//
//    private var itemList: [TeamListModel]
//    private var filteredItemList: [TeamListModel]
//    private var onItemClickListener: ((TeamListModel, Int) -> Void)?
//    private var onItemForwardClickListener: ((TeamListModel, Int) -> Void)?
//    private var context: UIViewController
//    private var fromWhere: String
//
//    init(itemList: [TeamListModel], context: UIViewController, fromWhere: String) {
//        self.itemList = itemList
//        self.filteredItemList = itemList
//        self.context = context
//        self.fromWhere = fromWhere
//    }
//
//    func setOnItemClickListener(listener: @escaping (TeamListModel, Int) -> Void) {
//        self.onItemClickListener = listener
//    }
//
//    func setOnItemForwardClickListener(listener: @escaping (TeamListModel, Int) -> Void) {
//        self.onItemForwardClickListener = listener
//    }
//
//    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
//        return filteredItemList.count
//    }
//
//    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
//        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "TeamUserCell", for: indexPath) as! TeamUserCell
//        let item = filteredItemList[indexPath.row]
//
//        if !item.EmployeeID.isEmpty {
//            cell.tvUser.text = "\(item.firstName) \(item.lastName) -(\(item.EmployeeID))"
//        } else {
//            cell.tvUser.text = "\(item.firstName) \(item.lastName)"
//        }
//
//        cell.tvUser.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(handleTap(_:))))
//        cell.ivForwradHeadeBigr.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(handleForwardTap(_:))))
//
//        return cell
//    }
//
//    @objc func handleTap(_ sender: UITapGestureRecognizer) {
//        if let cell = sender.view?.superview as? TeamUserCell,
//           let indexPath = context.collectionView.indexPath(for: cell) {
//            let item = filteredItemList[indexPath.row]
//            item.isExpanded.toggle()
//            if item.isExpanded {
//                cell.recyclerView.isHidden = false
//            } else {
//                cell.recyclerView.isHidden = true
//            }
//            Snackbar.make(cell.recyclerView, "Loading please wait....", Snackbar.LENGTH_SHORT).show()
//            getListing(item.SalesEmployeeCode, cell, indexPath.row)
//        }
//    }
//
//    @objc func handleForwardTap(_ sender: UITapGestureRecognizer) {
//        if let cell = sender.view?.superview as? TeamUserCell,
//           let indexPath = context.collectionView.indexPath(for: cell) {
//            let item = filteredItemList[indexPath.row]
//            onItemForwardClickListener?(item, indexPath.row)
//        }
//    }
//
//    func filterList(query: String) {
//        filteredItemList = query.isEmpty ? itemList : itemList.filter { $0.SalesEmployeeName.contains(query) }
//        context.collectionView.reloadData()
//    }
//
//    private func getListing(dateStr: String, cell: TeamUserCell, position: Int) {
//        let hde = ["SalesEmployeeCode": dateStr]
//
//        RetrofitClient.apiService.callHerirachyListing(hde) { response in
//            if let data = response.data, !data.isEmpty {
//                self.setupRecyclerView(data, cell, position)
//            }
//        }
//    }
//
//    private func setupRecyclerView(employees: [DataHeirarchYList], cell: TeamUserCell, position: Int) {
//        if !employees.isEmpty {
//            let adapter = EmployeeAdapter(employees: employees.first?.reportees ?? [], onItemClickListener: { dataHeirarchYList, level in
//                // Handle the click on an employee item
//            })
//
//            cell.recyclerView.delegate = adapter
//            cell.recyclerView.dataSource = adapter
//            cell.recyclerView.reloadData()
//
//            adapter.setOnForwardItemClickListener { dataHeirarchYList, i in
//                if self.fromWhere == Constant.WHERE_INTENT_VALUE_STATUS {
//                    self.context.performSegue(withIdentifier: "AttendanceBackGroundListActivity", sender: dataHeirarchYList)
//                } else if self.fromWhere == Constant.WHERE_INTENT_VALUE_LEAVE {
//                    self.context.performSegue(withIdentifier: "LeaveActivity", sender: dataHeirarchYList)
//                } else if self.fromWhere == Constant.WHERE_INTENT_VALUE_EXPENSE {
//                    self.context.performSegue(withIdentifier: "ExpenseRequestActivity", sender: dataHeirarchYList)
//                } else if self.fromWhere == Constant.WHERE_INTENT_VALUE_ATTENDANCE {
//                    self.context.performSegue(withIdentifier: "AttendanceActivity", sender: dataHeirarchYList)
//                    PrefsByShubh.putString(Constant.SALESEMPLOYEECODE, dataHeirarchYList.SalesEmployeeCode)
//                    PrefsByShubh.putString(Constant.SALESEMPLOYEENAME, dataHeirarchYList.SalesEmployeeName)
//                    PrefsByShubh.putString(Constant.FLAG, "_FROM_ATTENDANCE")
//                }
//            }
//        } else {
//            Toast.makeText(context, "no Data Found", Toast.LENGTH_SHORT).show()
//        }
//    }
//}
//
//class TeamUserCell: UICollectionViewCell {
//    let tvUser = UILabel()
//    let ivForwradHeadeBigr = UIImageView()
//    let recyclerView = UICollectionView(frame: .zero, collectionViewLayout: UICollectionViewFlowLayout())
//
//    override init(frame: CGRect) {
//        super.init(frame: frame)
//        setupViews()
//    }
//
//    required init?(coder: NSCoder) {
//        fatalError("init(coder:) has not been implemented")
//    }
//
//    private func setupViews() {
//        addSubview(tvUser)
//        addSubview(ivForwradHeadeBigr)
//        addSubview(recyclerView)
//
//        tvUser.snp.makeConstraints { make in
//            make.top.equalToSuperview().offset(10)
//            make.leading.equalToSuperview().offset(10)
//        }
//
//        ivForwradHeadeBigr.snp.makeConstraints { make in
//            make.top.equalTo(tvUser.snp.bottom).offset(10)
//            make.leading.equalToSuperview().offset(10)
//        }
//
//        recyclerView.snp.makeConstraints { make in
//            make.top.equalTo(ivForwradHeadeBigr.snp.bottom).offset(10)
//            make.leading.trailing.bottom.equalToSuperview()
//        }
//    }
//}
