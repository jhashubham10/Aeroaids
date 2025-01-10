//
//  ChangePinViewController.swift
//  DMSApp
//
//  Created by mac on 06/02/24.
//
 
import UIKit

class ChangePinViewController: UIViewController {

    @IBOutlet weak var MPinTextField: UITextField!
    @IBOutlet weak var ConfirmMPinTextField: UITextField!

    @IBOutlet weak var CurrentMPinTextField: UITextField!
    @IBOutlet weak var CurrentMPinView: UIView!
    @IBOutlet weak var ContinueBttn: UIButton!
    @IBOutlet weak var LoginBoxView: UIView!
    @IBOutlet weak var MPINInputView: UIView!
    @IBOutlet weak var ConfirmMPINInputView: UIView!
    var modelObj = modelClass()

  //  var viewModel = LoginViewModel()

    override func viewDidLoad() {
        super.viewDidLoad()
        DesignViewUpdate()
        MPinTextField.delegate = self
        MPinTextField.keyboardType = .numberPad
        ConfirmMPinTextField.delegate = self
        ConfirmMPinTextField.keyboardType = .numberPad
        
        MPinTextField.text = modelObj.setpin
        ConfirmMPinTextField.text = modelObj.confirmSetPin
        CurrentMPinTextField.text = modelObj.CurrentMPin

        MPinTextField.delegate = self
        ConfirmMPinTextField.delegate = self
        CurrentMPinTextField.delegate = self
        
        MPinTextField.tag = 100
        ConfirmMPinTextField.tag = 101
        CurrentMPinTextField.tag = 102

        // Do any additional setup after loading the view.
    }
    
    func DesignViewUpdate() {
        
        ContinueBttn.layer.cornerRadius = 20
        MPINInputView.layer.cornerRadius = 5
        MPINInputView.layer.borderColor = UIColor.lightGray.cgColor
        MPINInputView.layer.borderWidth = 0.75

        ConfirmMPINInputView.layer.cornerRadius = 5
        ConfirmMPINInputView.layer.borderColor = UIColor.lightGray.cgColor
        ConfirmMPINInputView.layer.borderWidth = 0.75
       
        LoginBoxView.layer.cornerRadius = 15
        LoginBoxView.layer.borderColor = UIColor.lightGray.cgColor
        LoginBoxView.layer.borderWidth = 0.0
        
        CurrentMPinView.layer.cornerRadius = 5
        CurrentMPinView.layer.borderColor = UIColor.lightGray.cgColor
        CurrentMPinView.layer.borderWidth = 0.5
        
    }

    @IBAction func BackBttnAction(_ sender: UIButton) {
        self.navigationController?.popViewController(animated: true)
    }
    
    
    @IBAction func SendOTPBttnAction(_ sender: UIButton) {
  
     
        if CurrentMPinTextField.text == ""{
            AlertController.alert(message: "Please Enter Current Pin")
        }
        
            else if MPinTextField.text == ""{
                AlertController.alert(message: "Enter New Pin")
            }else if ConfirmMPinTextField.text == ""{
                AlertController.alert(message: "Enter Confirm Pin")
            }else if MPinTextField.text!.count < 4{
                AlertController.alert(message: "Enter 4 Digits Pin")
            }
            else if MPinTextField.text != ConfirmMPinTextField.text{
                AlertController.alert(message: "Please Enter Same Confirm Pin")
            }else{
                
                UserDefaults.standard.set(self.ConfirmMPinTextField.text, forKey: "PINVALUE")
                UserDefaults.standard.synchronize()
 
                self.navigationController?.popViewController(animated: true)
                
    
            }
       
    }
}
//MARK:- Should Change characters validations
extension ChangePinViewController: UITextFieldDelegate{
    
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool{
        
        if let text = textField.text as NSString? {
            
            let txtAfterUpdate = text.replacingCharacters(in: range, with: string)
            let numUpdate = txtAfterUpdate.count
            if numUpdate > 4 {
                return false
            }
            
            switch textField.tag - 100 {
                
            case 0:
                
                modelObj.setpin = txtAfterUpdate
                
                if numUpdate > 4
                {
                    return false
 
                }
 
            case 1:
                
                modelObj.confirmSetPin = txtAfterUpdate
                
                if numUpdate > 4
                {
                    return false
                }
                
                
            case 2:
                
                modelObj.confirmSetPin = txtAfterUpdate
                
                if numUpdate > 4
                {
                    return false
                }
                
                
            default:
                
                break
                
            }
        }
        
        return true
    }
     
}
 
