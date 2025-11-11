//
//  SignupViewController2.swift
//  TinyVitalsSecondApp
//
//  Created by user66 on 11/11/25.
//

import UIKit

class SignupViewController2: UIViewController {
    
    
    @IBOutlet weak var emailTextField: UITextField!
    
    @IBOutlet weak var phoneNoTextField: UITextField!
    
    @IBOutlet weak var passwordTextField: UITextField!
    
    @IBOutlet weak var confirmPassTextField: UITextField!
    
    @IBOutlet weak var signupButton: UIButton!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        // Do any additional setup after loading the view.
    }

    func setupUI() {
            signupButton.layer.cornerRadius = 10
            signupButton.clipsToBounds = true
        }
    
    @IBAction func signupButtonTapped(_ sender: UIButton) {
        guard let email = emailTextField.text, !email.isEmpty,
              let phoneNo = phoneNoTextField.text, !phoneNo.isEmpty,
              let password = passwordTextField.text, !password.isEmpty,
              let confirmPassword = confirmPassTextField.text, !confirmPassword.isEmpty else {
            print(" All fields are required")
            return
        }
        
        guard password == confirmPassword else {
            print(" Passwords do not match")
            return
        }
        
        print(" Signup successful for \(email)")
        /*
         // MARK: - Navigation
         
         // In a storyboard-based application, you will often want to do a little preparation before navigation
         override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
         // Get the new view controller using segue.destination.
         // Pass the selected object to the new view controller.
         }
         */
    }
}
