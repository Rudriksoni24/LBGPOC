//
//  Strings.swift
//  LBGPOC
//
//  Created by Rudrik on 2026-01-13.
//

enum Strings {
    enum Title {
        static let users = "Users"
        static let userProfile = "User Profile"
    }
    
    enum Section {
        static let personalInfo = "Personal Information"
        static let contactInfo = "Contact Information"
        static let address = "Address"
    }
    
    enum UserDetails {
        static let name = "Name"
        static let username = "Username"
        static let email = "Email"
        static let phone = "Phone"
        static let city = "City"
        static let zipcode = "Zipcode"
    }
    
    enum UserDetailsIdentifiers {
        static let userDetailsId = "UserDetailsView"
        static let nameValueId = "nameValue"
        static let usernameValueId = "userNameValue"
        static let emailValueId = "userEmailValue"
        static let phoneValueId = "userPhoneValue"
        static let cityValueId = "userCityValue"
        static let zipcodeValueId = "userZipcodeValue"
    }
    
    enum ViewStrings {
        static let commonErrorMessage = "Something went wrong"
        static let jailBreakTitle = "Jailbreak Detected"
        static let jailBreakDescription = "This app cannot run on jailbroken devices"
        static let loadingDescription = "Please Wait ..."
    }
    
    enum CommonIdentifiers {
        static let userRowId = "userRow_"
        static let loadingTextId = "loadingText"
    }
    
}
