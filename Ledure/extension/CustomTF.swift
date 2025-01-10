//
//  CustomTextField.swift
//  Berluminaty
//
//  Created by BizBrolly on 06/01/23.
//

import UIKit

@IBDesignable
class CustomTF: UITextField, UITextFieldDelegate {

    @IBInspectable var paddingImage: UIImage? = UIImage(named: "ic_rupees"){
        didSet {
            configureLeftPadding()
        }
    }
  
    override init(frame: CGRect) {
        super.init(frame: frame)
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        configure()
        self.delegate = self
    }
    
    func configure() {
        //Basic texfield Setup
        self.borderStyle = .none
        self.backgroundColor = .white
        setShadow(shadowColor: AppColor.shadowColor!)
        //To apply corner radius
        DispatchQueue.main.async {
            self.layer.cornerRadius = self.layer.frame.height/4

        }
       configureLeftPadding()
        configureFont()
        
    }
    
    func setShadow(shadowColor:UIColor) {
        self.clipsToBounds = true
        self.layer.shadowColor = shadowColor.cgColor
        self.layer.shadowRadius = 4
        self.layer.shadowOffset = CGSize(width: 0.5, height: 0.5)
        self.layer.shadowOpacity = Float(0.5)
        self.layer.masksToBounds = false
    }
    
    private func configureLeftPadding(){
        //To apply padding
        let height = self.frame.height  // padding view height
        let width = height + 10     // padding view width
        let separatorY = 8.5    // separator Y position
        let paddingView : UIView = UIView(frame: CGRect(x: 0, y: 0, width: width, height: height))
        paddingView.layer.cornerRadius = height/2
        paddingView.layer.maskedCorners = [.layerMinXMinYCorner, .layerMinXMaxYCorner]
        
        paddingView.backgroundColor = .clear
        
        // Separator
     
            let separator : UILabel = UILabel(frame: CGRect(x: width-12, y: separatorY, width: 1, height: height - 2*separatorY))
            separator.backgroundColor = UIColor(red: 200/255, green: 200/255, blue: 200/255, alpha: 1)
            paddingView.addSubview(separator)
        
        
        // Adding left image
        let paddingImage : UIImageView = UIImageView(image: paddingImage)
        paddingImage.center = CGPoint(x: paddingView.center.x-4, y: paddingView.center.y)
        paddingImage.contentMode = .scaleAspectFit
        paddingView.addSubview(paddingImage)
        self.leftView = paddingView // Adding padding view to text field
        self.leftViewMode = .always
    }
    
    func configureFont(){
        self.font = UIFont.init(name: "Poppins-SemiBold", size: 15.0)
        self.autocorrectionType = .no
        self.returnKeyType = .default
        self.attributedPlaceholder = NSAttributedString(
            string: placeholder ?? "",
            attributes: [NSAttributedString.Key.foregroundColor: UIColor(red: 0, green: 0, blue: 0.0980392, alpha: 0.22)]
        )
    }
    
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        self.resignFirstResponder()
        return true
    }
}
