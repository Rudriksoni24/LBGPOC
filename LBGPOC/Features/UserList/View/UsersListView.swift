//
//  UsersListView.swift
//  LBGPOC
//
//  Created by Rudrik on 2026-01-11.
//

import SwiftUI

struct UsersListView: View {
    @StateObject private var usersVM = UserViewModel()
    
    var body: some View {
        NavigationStack {
            mainListView
        }
        .task {
            await usersVM.fetchUser()
        }
    }
    
    @ViewBuilder
    private var mainListView: some View {
        switch usersVM.apiCallState {
        case .idle:
            Color.clear
        case .loading:
            LoadingView()
                .navigationTitle("Users")
        case .success:
            List(usersVM.users) { user in
                NavigationLink(value: user) {
                    UserRowView(user: user)
                }
                .buttonStyle(.plain)
                .listRowSeparator(.hidden)
                .navigationLinkIndicatorVisibility(.hidden)
                .scrollContentBackground(.hidden)
            }
            .navigationTitle("Users")
            .navigationDestination(for: User.self) { user in
                UserDetailsView(user: user)
            }
        case .error:
            ErrorView(errorMessage: usersVM.errorMessage ?? "Unknown Error Occurred. Please try after sometime")
        }
    }
}

#Preview {
    UsersListView()
}
