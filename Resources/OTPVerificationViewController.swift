//
//  OTPVerificationViewController.swift
//  TinyVitalsSecondApp
//
//  Created by user66 on 11/11/25.
//

import UIKit

class OTPVerificationViewController: UIViewController {

    var enteredContact: String?
    var generatedOTP: String?

    
    @IBOutlet weak var otpTextField: UITextField!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        print("OTP sent to: \(enteredContact ?? "Unknown") — OTP: \(generatedOTP ?? "")")
           
        // Do any additional setup after loading the view.
    }

    @IBAction func verifyButtonTapped(_ sender: UIButton) {
        guard let enteredOTP = otpTextField.text, !enteredOTP.isEmpty else {
            print("Please enter OTP")
            return
        }
        if enteredOTP == generatedOTP {
            print(" OTP verified successfully!")
            // Navigate to Reset Password screen next
        } else {
            print(" Incorrect OTP")
        }
        if enteredOTP == generatedOTP {
            print(" OTP verified successfully!")
            
            let resetVC = ResetPasswordViewController(nibName: "ResetPasswordViewController", bundle: nil)
            self.present(resetVC, animated: true)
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
}
