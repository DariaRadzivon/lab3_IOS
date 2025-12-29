//
//  ViewController.swift
//  Lab3IOS
//
//  Created by Daria💜 on 18.11.2025.
//

import UIKit

class ViewController: UIViewController, UIPickerViewDataSource, UIPickerViewDelegate {


    @IBOutlet weak var FirstnameTextFaild: UITextField!
    @IBOutlet weak var ValueSwich: UISwitch!
    @IBOutlet weak var LastnameTextFaild: UITextField!
    @IBOutlet weak var GenderPickerView: UIPickerView!

    
    private let genderOptions = ["чоловік", "жінка", "кіт"]
    private var selectedGender = "жінка"

    
    
    
    
    
    @IBAction func SaveButton(_ sender: Any) {
        guard let firstName = FirstnameTextFaild.text, !firstName.isEmpty else {
                print("First name is empty")
                return
            }
        guard let lastName = LastnameTextFaild.text, !lastName.isEmpty else {
                print("Last name is empty")
                return
            }
        let switchValue = ValueSwich.isOn
        
        let user = User(firstName: firstName, lastName: lastName, switchWalue: switchValue, gender: selectedGender)
        user.PrintInfo()
    }
    override func viewDidLoad() {
        super.viewDidLoad()

        GenderPickerView.dataSource = self
        GenderPickerView.delegate = self

        GenderPickerView.selectRow(1, inComponent: 0, animated: false)
        selectedGender = genderOptions[1]
        // Do any additional setup after loading the view.
    }
    

    
    // MARK: - UIPickerViewDataSource
    func numberOfComponents(in pickerView: UIPickerView) -> Int {
        return 1
    }

    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
        return genderOptions.count
    }

    // MARK: - UIPickerViewDelegate
    func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String? {
        return genderOptions[row]
    }

    func pickerView(_ pickerView: UIPickerView, didSelectRow row: Int, inComponent component: Int) {
        selectedGender = genderOptions[row]
    }



}

