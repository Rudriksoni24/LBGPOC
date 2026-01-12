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
            Section(header: Text("Personal Information")) {
                HStack {
                    Image(systemName: "person.fill")
                        .foregroundColor(.blue)
                    Text("Name")
                    Spacer()
                    Text(user.name ?? "")
                        .foregroundColor(.secondary)
                }
                HStack {
                    Image(systemName: "at")
                        .foregroundColor(.blue)
                    Text("User Name")
                    Spacer()
                    Text(user.username ?? "")
                }
            }
            Section(header: Text("Contact Information")) {
                HStack {
                    Image(systemName: "envelope.fill")
                        .foregroundColor(.green)
                    Text("Email")
                    Spacer()
                    Text(user.email ?? "")
                        .foregroundColor(.secondary)
                }
                HStack {
                    Image(systemName: "phone.fill")
                        .foregroundColor(.green)
                    Text("Phone")
                    Spacer()
                    Text(user.phone ?? "")
                }
            }
            Section(header: Text("Address")) {
                HStack {
                    Image(systemName: "mappin.and.ellipse")
                        .foregroundColor(.orange)
                    Text("City")
                    Spacer()
                    Text(user.address?.city ?? "")
                        .foregroundColor(.secondary)
                }
                HStack {
                    Image(systemName: "location.fill")
                        .foregroundColor(.orange)
                    Text("Zipcode")
                    Spacer()
                    Text(user.address?.zipcode ?? "")
                }
            }
        }
    }
}

#Preview {
    UserDetailsView(user: User(id: 1, name: "Rudrik", username: "rudrik", email: "rudriksoni@gmail.com", phone: "8460394107", address: Address(city: "Pune", zipcode: "411057")))
}
