//
//  User.swift
//  Lab3IOS
//
//  Created by Daria💜 on 18.11.2025.
//

import Foundation

//myclass
class User {
    private var firstName: String
    private var lastName: String
    private var switchWalue: Bool
    private var gender: String
    
    init(firstName: String, lastName: String, switchWalue: Bool, gender: String) {
        self.firstName = firstName
        self.lastName = lastName
        self.switchWalue = switchWalue
        self.gender = gender
    }

    func PrintInfo() {
        print("Прізвище: \(lastName) \nІм`я: \(firstName)\nГендер: \(gender)\nПеремикач: \(switchWalue)")
    }

}
