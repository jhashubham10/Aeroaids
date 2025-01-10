import UIKit
import ImageIO

extension UIImageView {
    func loadGif(named: String) {
        guard let path = Bundle.main.path(forResource: named, ofType: "gif"),
              let data = NSData(contentsOfFile: path),
              let source = CGImageSourceCreateWithData(data, nil) else {
            return
        }

        var images = [UIImage]()
        let count = CGImageSourceGetCount(source)

        for i in 0..<count {
            if let cgImage = CGImageSourceCreateImageAtIndex(source, i, nil) {
                images.append(UIImage(cgImage: cgImage))
            }
        }

        animationImages = images
        animationDuration = Double(images.count) * 0.1  // Adjust duration as needed
        startAnimating()
    }
}
extension UIView {
    func makeCornerRadius(_ cornerRadius: CGFloat = 2) {
        self.layer.masksToBounds = true
        self.layer.cornerRadius = cornerRadius
        self.clipsToBounds = true
        
    }
    
    func setCorner(borderWidth:CGFloat , borderColor:CGColor?, cornerRadius:CGFloat){
        self.layer.borderWidth = borderWidth
        self.layer.borderColor = borderColor
        self.layer.cornerRadius = cornerRadius
        self.clipsToBounds = true
    }
    
    func setShadowColor(shadowColor:CGColor?) {
        self.clipsToBounds = true
        self.layer.shadowColor = shadowColor
        self.layer.shadowRadius = 4
        self.layer.shadowOffset = CGSize(width: 0.5, height: 0.5)
        self.layer.shadowOpacity = Float(0.5)
        self.layer.masksToBounds = false
//        self.layer.borderWidth = borderWidth
//        self.layer.borderColor = borderColor
    //    self.layer.cornerRadius = cornerRadius
//        self.clipsToBounds = true
    }
}
extension UITableView {
    
    func contentHeight() -> CGFloat {
        var height = CGFloat(0)
        for sectionIndex in 0..<numberOfSections {
            height += rect(forSection: sectionIndex).size.height
        }
        return height
    }
    
    func setEmptyView(image : String) {
        let emptyView = UIView(frame: CGRect(x: self.center.x, y: self.center.y, width: 150, height: 150))
        let imageview = UIImageView()
        imageview.translatesAutoresizingMaskIntoConstraints = false
        emptyView.addSubview(imageview)
        
        imageview.centerYAnchor.constraint(equalTo: emptyView.centerYAnchor).isActive = true
        imageview.centerXAnchor.constraint(equalTo: emptyView.centerXAnchor).isActive = true
        imageview.heightAnchor.constraint(equalToConstant: 100).isActive = true
        imageview.widthAnchor.constraint(equalToConstant: 100).isActive = true
        imageview.image = UIImage(named: image)
        imageview.sizeToFit()
        imageview.contentMode = .scaleAspectFit
        self.backgroundView = emptyView
        self.separatorStyle = .none
    }
    func restore() {
        self.backgroundView = nil
        self.separatorStyle = .none
    }
    
    
}
