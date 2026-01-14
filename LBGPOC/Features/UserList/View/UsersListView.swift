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
                .navigationTitle(Strings.UserDetailsIdentifiers.userDetailsId)
        case .success:
            List(usersVM.users) { user in
                NavigationLink(value: user) {
                    UserRowView(user: user)
                }
                .buttonStyle(.plain)
                .listRowSeparator(.hidden)
                .navigationLinkIndicatorVisibility(.hidden)
                .scrollContentBackground(.hidden)
                .accessibilityIdentifier("\(Strings.CommonIdentifiers.userRowId)\(user.id)")
            }
            .navigationTitle(Strings.Title.users)
            .navigationDestination(for: User.self) { user in
                UserDetailsView(user: user)
                    .accessibilityIdentifier(Strings.UserDetailsIdentifiers.userDetailsId)
            }
        case .error:
            ErrorView(errorMessage: (usersVM.errorMessage ?? ApiError.none.errorDescription) ?? "")
        }
    }
}

#Preview {
    UsersListView()
}
