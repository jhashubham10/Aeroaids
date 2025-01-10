import UIKit

protocol HorizontalScrollTableViewCellDelegate: AnyObject {
    func horizontalScrollDidScroll(to offset: CGFloat)
}

class HorizontalScrollTableViewCell: UITableViewCell {
   // static let identifier = "HorizontalScrollTableViewCell"
    
    weak var delegate: HorizontalScrollTableViewCellDelegate?
    var SelectedIndexpath  = 0
 
          
    
    let imageViewName = UIImageView(image: UIImage(named: "PDFShare"))

    
     let fixedColumn1Label: UILabel = {
        let label = UILabel()
        label.textAlignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private var dynamicData: [String] = []

    let collectionView: UICollectionView
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        // Set up the collection view layout
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .horizontal
        layout.minimumLineSpacing = 0
        
        
        // Create the UIImageView
        imageViewName.translatesAutoresizingMaskIntoConstraints = false
        imageViewName.contentMode = .scaleAspectFit
        imageViewName.widthAnchor.constraint(equalToConstant: 16).isActive = true
        imageViewName.heightAnchor.constraint(equalToConstant: 16).isActive = true
        
        collectionView = UICollectionView(frame: .zero, collectionViewLayout: layout)
        collectionView.showsHorizontalScrollIndicator = false
        collectionView.translatesAutoresizingMaskIntoConstraints = false
        
 
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        
        collectionView.dataSource = self
        collectionView.delegate = self
        collectionView.register(ColumnCollectionViewCell.self, forCellWithReuseIdentifier: ColumnCollectionViewCell.identifier)
        
        contentView.addSubview(fixedColumn1Label)
        contentView.addSubview(collectionView)
        contentView.addSubview(imageViewName)

        if #available(iOS 13.0, *) {
            fixedColumn1Label.backgroundColor = .systemBackground
        } else {
            // Fallback on earlier versions
        } // Customize as needed
        
        // Layout constraints
        NSLayoutConstraint.activate([
            
            
            fixedColumn1Label.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            fixedColumn1Label.topAnchor.constraint(equalTo: contentView.topAnchor),
            fixedColumn1Label.bottomAnchor.constraint(equalTo: contentView.bottomAnchor),
            fixedColumn1Label.widthAnchor.constraint(equalToConstant: 135),
 
            collectionView.leadingAnchor.constraint(equalTo: fixedColumn1Label.trailingAnchor),
            collectionView.topAnchor.constraint(equalTo: contentView.topAnchor),
            collectionView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor),
            collectionView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor)
        ])
        
 
                // Fixed Column 1 Label constraints
                NSLayoutConstraint.activate([
                    fixedColumn1Label.centerYAnchor.constraint(equalTo: contentView.centerYAnchor)
                ])
                
                // CollectionView constraints
                NSLayoutConstraint.activate([
                    collectionView.leadingAnchor.constraint(equalTo: fixedColumn1Label.trailingAnchor, constant: 8),
                    collectionView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -8),
                    collectionView.topAnchor.constraint(equalTo: contentView.topAnchor),
                    collectionView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor)
                ])
        
        // Set up constraints for the label and image view
              NSLayoutConstraint.activate([
                fixedColumn1Label.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
                fixedColumn1Label.centerYAnchor.constraint(equalTo: contentView.centerYAnchor),
                  
                imageViewName.leadingAnchor.constraint(equalTo: fixedColumn1Label.trailingAnchor, constant: -14),
                imageViewName.centerYAnchor.constraint(equalTo: fixedColumn1Label.centerYAnchor)
              ])
        
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func configure(fixedColumn1Text: String) {
        fixedColumn1Label.text = fixedColumn1Text
    }
 
    func configure(fixedColumn1Text: String, dynamicData: [String], dynamicFont: UIFont,IndexPath: Int) {
          fixedColumn1Label.text = fixedColumn1Text
          self.dynamicData = dynamicData
        //  self.fixedColumn1ImageView.image = UIImage(named: "PDFShare")
          self.SelectedIndexpath = IndexPath
        
        if self.SelectedIndexpath == 0{
            fixedColumn1Label.font = UIFont.boldSystemFont(ofSize: 15) // Set bold font for fixed column label
            fixedColumn1Label.backgroundColor = .App_ExtraLightGrayColor
         }else{
            fixedColumn1Label.font = UIFont.systemFont(ofSize: 14)
             if #available(iOS 13.0, *) {
                 fixedColumn1Label.backgroundColor = .systemBackground
             } else {
                 // Fallback on earlier versions
             }

        }
          collectionView.reloadData()
      }
    
}

extension HorizontalScrollTableViewCell: UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return 4 // The number of horizontally scrolling columns
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: ColumnCollectionViewCell.identifier, for: indexPath) as! ColumnCollectionViewCell
//        cell.label.text = "Column \(indexPath.item + 4)" // Customize as needed
        cell.label.text = dynamicData[indexPath.item]

        if self.SelectedIndexpath == 0{
            cell.label.backgroundColor = .App_ExtraLightGrayColor
            cell.label.font = UIFont.boldSystemFont(ofSize: 15) // Set bold font for fixed column label
 
        }else{
            cell.label.font = UIFont.systemFont(ofSize: 14)
            if #available(iOS 13.0, *) {
                cell.label.backgroundColor = .systemBackground
            } else {
                // Fallback on earlier versions
            }

        }
        
        if #available(iOS 13.0, *) {
            cell.backgroundColor = .systemBackground
        } else {
            // Fallback on earlier versions
        } // Just for visibility
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(width: 125, height: collectionView.bounds.height) // Customize item size
    }
    
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        delegate?.horizontalScrollDidScroll(to: scrollView.contentOffset.x)
    }
}
