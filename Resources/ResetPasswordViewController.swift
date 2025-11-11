//
//  ResetPasswordViewController.swift
//  TinyVitalsSecondApp
//
//  Created by user66 on 11/11/25.
//

import UIKit

class ResetPasswordViewController: UIViewController {

    @IBOutlet weak var newPasswordTextField: UITextField!
    
    @IBOutlet weak var onfirmPasswordTextField: UITextField!
    
    @IBOutlet weak var resetButton: UIButton!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        resetButton.layer.cornerRadius = 10
        // Do any additional setup after loading the view.
    }

    @IBAction func resetButtonTapped(_ sender: UIButton) {
        guard let newPassword = newPasswordTextField.text, !newPassword.isEmpty,
              let confirmPassword = onfirmPasswordTextField.text, !confirmPassword.isEmpty else {
            print("Please fill both fields")
            return
        }

        guard newPassword == confirmPassword else {
            print("Passwords do not match ")
            return
        }

        // Simulate password reset
        print(" Password reset successful! New password: \(newPassword)")

        // Dismiss all modals and return to Login screen
        // Option 1: Present new Login screen directly
        // Simulate password reset success
        print(" Password reset successful! Returning to Login screen...")

        // Dismiss all presented screens back to Login
        self.view.window?.rootViewController?.dismiss(animated: true, completion: nil)

    }
    

    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */

}
