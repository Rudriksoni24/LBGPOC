//
//  UserDetailsView.swift
//  LBGPOC
//
//  Created by Rudrik on 2026-01-12.
//

import SwiftUI

struct UserDetailsView: View {
    
    let user: User
    
    var body: some View {
        Form {
            Section(header: Text(Strings.Section.personalInfo)) {
                HStack {
                    Image(systemName: "person.fill")
                        .foregroundColor(.blue)
                    Text(Strings.UserDetails.name)
                    Spacer()
                    Text(user.name ?? "")
                        .foregroundColor(.secondary)
                        .accessibilityIdentifier(Strings.UserDetailsIdentifiers.nameValueId)
                }
                HStack {
                    Image(systemName: "at")
                        .foregroundColor(.blue)
                    Text(Strings.UserDetails.username)
                    Spacer()
                    Text(user.username ?? "")
                        .accessibilityIdentifier(Strings.UserDetailsIdentifiers.usernameValueId)
                }
            }
            Section(header: Text(Strings.Section.contactInfo)) {
                HStack {
                    Image(systemName: "envelope.fill")
                        .foregroundColor(.green)
                    Text(Strings.UserDetails.email)
                    Spacer()
                    Text(user.email ?? "")
                        .foregroundColor(.secondary)
                        .accessibilityIdentifier(Strings.UserDetailsIdentifiers.emailValueId)
                }
                HStack {
                    Image(systemName: "phone.fill")
                        .foregroundColor(.green)
                    Text(Strings.UserDetails.phone)
                    Spacer()
                    Text(user.phone ?? "")
                        .accessibilityIdentifier(Strings.UserDetailsIdentifiers.phoneValueId)
                }
            }
            Section(header: Text(Strings.Section.address)) {
                HStack {
                    Image(systemName: "mappin.and.ellipse")
                        .foregroundColor(.orange)
                    Text(Strings.UserDetails.city)
                    Spacer()
                    Text(user.address?.city ?? "")
                        .foregroundColor(.secondary)
                        .accessibilityIdentifier(Strings.UserDetailsIdentifiers.cityValueId)
                }
                HStack {
                    Image(systemName: "location.fill")
                        .foregroundColor(.orange)
                    Text(Strings.UserDetails.zipcode)
                    Spacer()
                    Text(user.address?.zipcode ?? "")
                        .accessibilityIdentifier(Strings.UserDetailsIdentifiers.zipcodeValueId)
                }
            }
        }
        .navigationTitle(Strings.Title.userProfile)
    }
}

#Preview {
    UserDetailsView(user: User(id: 1, name: "Rudrik", username: "rudrik", email: "rudriksoni@gmail.com", phone: "8460394107", address: Address(city: "Pune", zipcode: "411057")))
}
