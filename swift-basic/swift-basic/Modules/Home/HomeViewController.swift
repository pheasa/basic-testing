//
//  HomeViewController.swift
//  swift-basic
//
//  Created by Pheak Pheasa on 4/23/25.
//

import UIKit

class HomeViewController: UIViewController {
	private let viewModel: HomeViewModel = .init()
	@IBOutlet weak var collectionView: UICollectionView!
	
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
		
		
//		// MARK: Configure flow layout first way.
//		let layout = UICollectionViewFlowLayout()
//		let cellWidth = (UIScreen.main.bounds.width - 60) / 3 // 4 cells per row with some spacing
//		layout.itemSize = CGSize(width: cellWidth, height: cellWidth)
//		layout.minimumInteritemSpacing = 5
//		layout.minimumLineSpacing = 10
//		layout.sectionInset = UIEdgeInsets(top: 10, left: 10, bottom: 10, right: 10)
//		
//		collectionView.collectionViewLayout = layout
//		collectionView.backgroundColor = .systemBackground
		
		// MARK: Configure flow layout third way.
		collectionView.collectionViewLayout = HomeUICollectionViewFlowLayout()
		collectionView.backgroundColor = .systemBackground
		// Register the cell
		let nib = UINib(nibName: "HomeCollectionViewCell", bundle: nil)
		collectionView.register(nib, forCellWithReuseIdentifier: "HomeCollectionViewCell")
//		collectionView.register(HomeCollectionViewCell.self, forCellWithReuseIdentifier: "HomeCollectionViewCell")
		// Set delegates
		collectionView.dataSource = self
		collectionView.delegate = self
    }

}

// setUp for collection veiw
extension HomeViewController: UICollectionViewDataSource, UICollectionViewDelegate {
	func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
		return 5
	}
	
	func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
		let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "HomeCollectionViewCell", for: indexPath) as! HomeCollectionViewCell
		cell.configure(with: indexPath)
		return cell
	}
}

//// MARK: Configure flow layout second way.
//extension HomeViewController: UICollectionViewDelegateFlowLayout {
//	// setUp cell size
//	func collectionView(_ collectionView: UICollectionView,
//						layout collectionViewLayout: UICollectionViewLayout,
//						sizeForItemAt indexPath: IndexPath) -> CGSize {
//		let cellWidth = (UIScreen.main.bounds.width - 60) / 3
//		return CGSize(width: cellWidth, height: cellWidth)
//	}
//	
//	// Line spacing
//	func collectionView(_ collectionView: UICollectionView,
//						layout collectionViewLayout: UICollectionViewLayout,
//						minimumLineSpacingForSectionAt section: Int) -> CGFloat {
//		return 10
//	}
//	
//	// Item spacing
//	func collectionView(_ collectionView: UICollectionView,
//						layout collectionViewLayout: UICollectionViewLayout,
//						minimumInteritemSpacingForSectionAt section: Int) -> CGFloat {
//		return 5
//	}
//	
//	// Section insets
//	func collectionView(_ collectionView: UICollectionView,
//						layout collectionViewLayout: UICollectionViewLayout,
//						insetForSectionAt section: Int) -> UIEdgeInsets {
//		return UIEdgeInsets(top: 10, left: 10, bottom: 10, right: 10)
//	}
//}
