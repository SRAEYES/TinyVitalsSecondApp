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
        let loginVC = ForgotPasswordViewController(nibName: "ForgotPasswordViewController", bundle: nil)
                self.present(loginVC, animated: true, completion: nil)

    }
}
