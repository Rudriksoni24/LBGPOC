//
//  LoadingView.swift
//  LBGPOC
//
//  Created by Rudrik on 2026-01-12.
//

import SwiftUI

struct LoadingView: View {
    var body: some View {
        VStack {
            ProgressView()
            Text("Please Wait ...")
                .accessibilityIdentifier("loadingText")
                .foregroundColor(.secondary)
                .padding(.top)
        }
    }
}

#Preview {
    LoadingView()
}
