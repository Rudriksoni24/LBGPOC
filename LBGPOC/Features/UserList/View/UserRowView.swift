//
//  UserRowView.swift
//  LBGPOC
//
//  Created by Rudrik on 2026-01-11.
//

import SwiftUI

struct UserRowView: View {
    let user: User
    
    var body: some View {
        HStack(alignment: .center, spacing: 15) {
            Text(String(user.id))
                .padding()
                .font(.headline)
                .foregroundColor(.primary)
            Text(user.name ?? "")
                .padding()
                .font(.headline)
                .foregroundColor(.primary)
            Spacer()
            Image(systemName: Images.UserListRow.ChevronRight)
                .padding()
                .font(.headline)
                .foregroundColor(.primary)
                .frame(alignment: .bottomTrailing)
        }
    }
}

#Preview {
    UserRowView(user: User(id: 1, name: "Rudrik", username: "rudrik", email: "rudriksoni@gmail.com", phone: "8460394107", address: Address(city: "Pune", zipcode: "411057")))
}
