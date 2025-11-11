//
//  ProfilesViewController.swift
//  TinyVitalsSecondApp
//
//  Created by user66 on 11/11/25.
//

import UIKit

class ProfilesViewController: UIViewController, UICollectionViewDataSource, UICollectionViewDelegate {
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "ProfileCell", for: indexPath) as! ProfileCollectionViewCell
            let profileName = profiles[indexPath.item]
            
            cell.nameLabel.text = profileName
            cell.avatarImageView.image = UIImage(named: "defaultAvatar") // use placeholder
            
            return cell
    }
    

    @IBOutlet weak var collectionView: UICollectionView!
    @IBOutlet weak var addProfileButton: UIButton!

    var profiles: [String] = ["Child 1", "Child 2"] // Replace with real model later

    override func viewDidLoad() {
        super.viewDidLoad()
        collectionView.dataSource = self
        collectionView.delegate = self
        addProfileButton.layer.cornerRadius = 10
    }

    @IBAction func addProfileTapped(_ sender: UIButton) {
        let createVC = CreateProfileViewController(nibName: "CreateProfileViewController", bundle: nil)
        self.present(createVC, animated: true)
    }

    // MARK: - UICollectionView
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return profiles.count
    }



}
