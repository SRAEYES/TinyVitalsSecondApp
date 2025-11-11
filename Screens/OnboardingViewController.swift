//
//  OnboardingViewController.swift
//  TinyVitalsSecondApp
//
//  Created by user66 on 11/11/25.
//

import UIKit

class OnboardingViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
    }
    
    @IBAction func nextButtonTapped(_ sender: UIButton) {
        let signupVC = SignupViewController2(nibName: "SignupViewController2", bundle: nil)
        self.present(signupVC, animated: true, completion: nil)

    }
}
