//
//  CreateProfileViewController.swift
//  TinyVitalsSecondApp
//
//  Created by user66 on 11/11/25.
//

import UIKit

class CreateProfileViewController: UIViewController {

    @IBOutlet weak var nameTextField: UITextField!
    @IBOutlet weak var datePicker: UIDatePicker!
    @IBOutlet weak var genderSegment: UISegmentedControl!
    @IBOutlet weak var saveButton: UIButton!

    override func viewDidLoad() {
        super.viewDidLoad()
        saveButton.layer.cornerRadius = 10
    }

    @IBAction func saveButtonTapped(_ sender: UIButton) {
        let name = nameTextField.text ?? "Unnamed"
        let gender = genderSegment.selectedSegmentIndex == 0 ? "Male" : "Female"
        let birthdate = datePicker.date
        print("Created profile: \(name), \(gender), \(birthdate)")

        self.dismiss(animated: true) // Returns to Profiles screen
    }
}
