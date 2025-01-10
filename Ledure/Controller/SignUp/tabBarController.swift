//
//  tabBarController.swift
//  BridgeB2C
//
//  Created by Ashutosh on 28/09/22.
//

import UIKit
//import HHTabBarView

class tabBarController: UITabBarController {

//   let hhTabBarView = HHTabBarView.shared
//   let referenceUITabBarController = HHTabBarView.shared.referenceUITabBarController
    
    override func viewDidLoad() {
        super.viewDidLoad()
        customizedTabs()
        setupTabBarAppearance()
        self.addSeparatorLine()

        
       // setupReferenceUITabBarController()
      //  setupHHTabBarView()
        self.selectedIndex = 0
        // Do any additional setup after loading the view.
    }
 

    private func addSeparatorLine() {
          let separatorHeight: CGFloat = 0
          let separatorColor = UIColor.lightGray
          
          let separatorView = UIView()
          separatorView.backgroundColor = separatorColor
          separatorView.translatesAutoresizingMaskIntoConstraints = false
          view.addSubview(separatorView)
          
          NSLayoutConstraint.activate([
              separatorView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
              separatorView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
              separatorView.bottomAnchor.constraint(equalTo: tabBar.topAnchor),
              separatorView.heightAnchor.constraint(equalToConstant: separatorHeight)
          ])
        
        if let items = self.tabBar.items, items.count > 0 {
            // Assuming you want to change the text color for the first tab bar item
            let selectedColor = UIColor.systemGreen // Change this to your desired selected color
            let defaultColor = UIColor.gray // Change this to your desired default color
            
            // Create dictionaries with text color attributes for both selected and default states
            let selectedAttributes: [NSAttributedString.Key: Any] = [
                NSAttributedString.Key.foregroundColor: selectedColor
            ]
            
            let defaultAttributes: [NSAttributedString.Key: Any] = [
                NSAttributedString.Key.foregroundColor: defaultColor
            ]
            
            // Apply the text colors to the first tab bar item for both selected and default states
            items[0].setTitleTextAttributes(selectedAttributes, for: .selected)
            items[0].setTitleTextAttributes(defaultAttributes, for: .normal)
            
            items[1].setTitleTextAttributes(selectedAttributes, for: .selected)
            items[1].setTitleTextAttributes(defaultAttributes, for: .normal)

            items[2].setTitleTextAttributes(selectedAttributes, for: .selected)
            items[2].setTitleTextAttributes(defaultAttributes, for: .normal)

            items[3].setTitleTextAttributes(selectedAttributes, for: .selected)
            items[3].setTitleTextAttributes(defaultAttributes, for: .normal)

            items[4].setTitleTextAttributes(selectedAttributes, for: .selected)
            items[4].setTitleTextAttributes(defaultAttributes, for: .normal)

        }
        

      }
    func customizedTabs(){
     
        UITabBar.appearance().backgroundColor = UIColor.white//#colorLiteral(red: 0.906231463, green: 0.9643732905, blue: 0.8531027436, alpha: 1)
        tabBar.layer.shadowOffset = CGSize(width: 0, height: 0)
        tabBar.layer.shadowRadius = 5
        tabBar.layer.shadowColor = UIColor(named: "ThemeColor")?.cgColor
        tabBar.layer.shadowOpacity = 0.3
     
    //    UITabBar.appearance().backgroundColor = #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)
        UITabBar.appearance().contentMode = .scaleAspectFill
        
        
        
        self.tabBar.items?[0].title = "Team"
        self.tabBar.items?[1].title = "Attendance"
        self.tabBar.items?[2].title = "Dashboard"
        self.tabBar.items?[3].title = "Customer"
        self.tabBar.items?[4].title = "Media"
        //Menu Sequence: Sales, Scheme, Order, Payment, Media - Done
           self.tabBar.items?[0].image = UIImage(named: "ic_team")?.withRenderingMode(.alwaysOriginal)
           self.tabBar.items?[1].image = UIImage(named: "ic_attendance")?.withRenderingMode(.alwaysOriginal)
           self.tabBar.items?[2].image = UIImage(named: "ic_dashboardNonSelected")?.withRenderingMode(.alwaysOriginal)
           self.tabBar.items?[3].image = UIImage(named: "ic_customer")?.withRenderingMode(.alwaysOriginal)
           self.tabBar.items?[4].image = UIImage(named: "ic_media")?.withRenderingMode(.alwaysOriginal)

           self.tabBar.items?[0].selectedImage =  UIImage(named: "ic_teamSelected")?.withRenderingMode(.alwaysOriginal)
           self.tabBar.items?[1].selectedImage =  UIImage(named: "ic_teamGreen")?.withRenderingMode(.alwaysOriginal)
           self.tabBar.items?[2].selectedImage =  UIImage(named: "ic_dashboardImage")?.withRenderingMode(.alwaysOriginal)
           self.tabBar.items?[3].selectedImage =  UIImage(named: "ic_customerSelected")?.withRenderingMode(.alwaysOriginal)
           self.tabBar.items?[4].selectedImage =  UIImage(named: "ic_mediaGreen")?.withRenderingMode(.alwaysOriginal)

    
//        self.tabBar.items?[0].title = "Sales"
//        self.tabBar.items?[1].title = "Orders"
//        self.tabBar.items?[2].title = "Payment"
//        self.tabBar.items?[3].title = "Media"
//        self.tabBar.items?[4].title = "Scheme"
//
//           self.tabBar.items?[0].image = UIImage(named: "AnalyticsU")?.withRenderingMode(.alwaysOriginal)
//           self.tabBar.items?[1].image = UIImage(named: "homeUnSelected")?.withRenderingMode(.alwaysOriginal)
//           self.tabBar.items?[2].image = UIImage(named: "dashboard-NoFill")?.withRenderingMode(.alwaysOriginal)
//           self.tabBar.items?[3].image = UIImage(named: "ItemsU")?.withRenderingMode(.alwaysOriginal)
//           self.tabBar.items?[4].image = UIImage(named: "moreNofill")?.withRenderingMode(.alwaysOriginal)
//
//           self.tabBar.items?[0].selectedImage =  UIImage(named: "Analytics")?.withRenderingMode(.alwaysOriginal)
//           self.tabBar.items?[1].selectedImage =  UIImage(named: "homeSelected")?.withRenderingMode(.alwaysOriginal)
//           self.tabBar.items?[2].selectedImage =  UIImage(named: "dashboard-fill")?.withRenderingMode(.alwaysOriginal)
//           self.tabBar.items?[3].selectedImage =  UIImage(named: "ItemsS")?.withRenderingMode(.alwaysOriginal)
//           self.tabBar.items?[4].selectedImage =  UIImage(named: "morefill")?.withRenderingMode(.alwaysOriginal)
        
//separater between tabs
        
        // QR CODE
        
        //Bank Acc Name
        //Bank Acc No.
        //Bank Acc Type
        //Bank Name
        //Bank Branch
        //IFSC Code
        //MICR Code
  
  if let items = self.tabBar.items {

         //Get the height of the tab bar

      let height = self.tabBar.bounds.height

         //Calculate the size of the items

         let numItems = CGFloat(items.count)
         let itemSize = CGSize(
                          width: tabBar.frame.width / numItems,
                          height: tabBar.frame.height)

         for (index, _) in items.enumerated() {

             //We don't want a separator on the left of the first item.

             if index > 0 {

                 //Xposition of the item

                 let xPosition = itemSize.width * CGFloat(index)

                 
                 let separator = UIView(frame: CGRect(
                      x: xPosition, y: 5, width: 0, height: height))
              separator.backgroundColor = UIColor.lightGray
              tabBar.insertSubview(separator, at: 1)
        }
    }
}
    }
    
    func setupTabBarAppearance() {
            // Set the tab bar background color (adjust as needed)
            tabBar.barTintColor = UIColor.white

            // Set the tab bar item appearance
            tabBar.itemPositioning = .centered
            tabBar.itemWidth = UIScreen.main.bounds.width / 2
            tabBar.itemSpacing = 0
            tabBar.tintColor = UIColor.systemGreen // Set the selected item tint color
            tabBar.unselectedItemTintColor = UIColor.green // Set the unselected item tint color

            // Add a shadow for a nice visual effect (optional)
            tabBar.layer.shadowColor = UIColor.gray.cgColor
            tabBar.layer.shadowOffset = CGSize(width: 0, height: -1)
            tabBar.layer.shadowRadius = 4.0
            tabBar.layer.shadowOpacity = 0.3
        
        }
 }
  
class CustomTabBar: UITabBar {
    override func draw(_ rect: CGRect) {
        super.draw(rect)

        // Add your custom drawing code here to create the curved line.
        let curvePath = UIBezierPath()
        curvePath.move(to: CGPoint(x: 0, y: 0))
        curvePath.addQuadCurve(to: CGPoint(x: rect.width, y: 0), controlPoint: CGPoint(x: rect.width / 2, y: -20))

        let shapeLayer = CAShapeLayer()
        shapeLayer.path = curvePath.cgPath
        shapeLayer.fillColor = UIColor.white.cgColor// #colorLiteral(red: 0.906231463, green: 0.9643732905, blue: 0.8531027436, alpha: 1) // Set the background color of the curve.
        self.layer.addSublayer(shapeLayer)
    }
}
