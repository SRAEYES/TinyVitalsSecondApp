//
//  ForgotPasswordViewController.swift
//  TinyVitalsSecondApp
//
//  Created by user66 on 11/11/25.
//

import UIKit

class ForgotPasswordViewController: UIViewController {

    
    @IBOutlet weak var emailTextField: UITextField!
    @IBOutlet weak var submitButton: UIButton!
    
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
    }

    
    @IBAction func sumitButton(_ sender: UIButton) {
        guard let email = emailTextField.text, !email.isEmpty else {
                   print("Enter ur email id ")
                   return
               }
        
        let otpVC = OTPVerificationViewController(nibName: "OTPVerificationViewController", bundle: nil)
               otpVC.enteredContact = email
               otpVC.generatedOTP = "1234" // Later, replace with real OTP API
               present(otpVC, animated: true)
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
