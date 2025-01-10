//
//  SwipeNavigationController.swift
//  BridgeB2C
//
//  Created by mac on 15/09/23.
//

 
import UIKit

class SwipeNavigationController: UINavigationController, UIGestureRecognizerDelegate {

    override func viewDidLoad() {
        super.viewDidLoad()

        // Enable the interactive pop gesture.
        self.interactivePopGestureRecognizer?.delegate = self
        self.interactivePopGestureRecognizer?.isEnabled = true
    }
}
extension SwipeNavigationController {
    func gestureRecognizerShouldBegin(_ gestureRecognizer: UIGestureRecognizer) -> Bool {
        return viewControllers.count > 1
    }
}
