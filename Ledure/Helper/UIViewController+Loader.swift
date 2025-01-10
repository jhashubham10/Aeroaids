//
//  SignInViewController.swift
//  PowerPointz
//
//  Created by admin on 24/09/19.
//  Copyright © 2019 admin. All rights reserved.
//

import Foundation
import NVActivityIndicatorView
import UIKit

extension UIViewController: NVActivityIndicatorViewable {
    
    func showLoader(){
        let size = CGSize(width: 40, height:40)
        startAnimating(size,type: .lineSpinFadeLoader,color:UIColor(named: "ThemeColor"), backgroundColor: UIColor.black.withAlphaComponent(0.7))
    }
    
    func hideLoader(){
        self.stopAnimating()
    }
}

extension UIViewController {
    //Show a basic alert
    func showAlert(alertText : String, alertMessage : String) {
        let alert = UIAlertController(title: alertText, message: alertMessage, preferredStyle: UIAlertController.Style.alert)
        alert.addAction(UIAlertAction(title: "OK", style: UIAlertAction.Style.default, handler: nil))
        //Add more actions as you see fit
        self.present(alert, animated: true, completion: nil)
    }
    
    func showAlert(){
        let alert = UIAlertController(title: "Session", message: "Your Session Expired!.", preferredStyle: .alert)

        alert.addAction(UIAlertAction(title: "LOGOUT", style: .default, handler: { action in
            self.goToLoginVC1()
        }))
        
        alert.addAction(UIAlertAction(title: "CONTINUE", style: .default, handler: { action in
           
        }))

        self.present(alert, animated: true)
    }
    //MARK:- GO TO LOGIN_VC
    func goToLoginVC1(){
  
    }
    
    
    //MARK:- GO TO goToCustomTabbar
    func goToCustomTabbar1(){
     
    }
    
}

extension UIViewController {
    
    func callheight (_ tableView: UITableView, _ heightCnst: NSLayoutConstraint) {
        heightCnst.constant = CGFloat.greatestFiniteMagnitude
        tableView.layoutIfNeeded()
        heightCnst.constant = tableView.contentSize.height
        tableView.reloadData()
    }
}
@available(iOS 13.0, *)
class SearchBarView: UIView {

    let textField: UITextField = {
        let tf = UITextField()
        tf.placeholder = "What are you looking for?"
        tf.borderStyle = .none
        tf.translatesAutoresizingMaskIntoConstraints = false
        return tf
    }()
    
    let iconImageView: UIImageView = {
        let iv = UIImageView(image: UIImage(named: "magnifyingglass"))
        iv.tintColor = .gray
        iv.translatesAutoresizingMaskIntoConstraints = false
        return iv
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupView()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupView()
    }
    
    private func setupView() {
        backgroundColor = .white
        layer.cornerRadius = 8
        layer.shadowColor = UIColor.black.cgColor
        layer.shadowOpacity = 0.1
        layer.shadowOffset = CGSize(width: 0, height: 2)
        layer.shadowRadius = 4
        
        addSubview(iconImageView)
        addSubview(textField)
        
        NSLayoutConstraint.activate([
            iconImageView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 8),
            iconImageView.centerYAnchor.constraint(equalTo: centerYAnchor),
            iconImageView.widthAnchor.constraint(equalToConstant: 24),
            iconImageView.heightAnchor.constraint(equalToConstant: 24),
            
            textField.leadingAnchor.constraint(equalTo: iconImageView.trailingAnchor, constant: 8),
            textField.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -8),
            textField.topAnchor.constraint(equalTo: topAnchor),
            textField.bottomAnchor.constraint(equalTo: bottomAnchor)
        ])
        
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(startEditing))
        addGestureRecognizer(tapGesture)
    }
    
    @objc private func startEditing() {
        textField.becomeFirstResponder()
    }
}
