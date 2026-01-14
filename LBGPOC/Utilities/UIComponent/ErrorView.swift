//
//  ErrorView.swift
//  LBGPOC
//
//  Created by Rudrik on 2026-01-12.
//

import SwiftUI

struct ErrorView: View {
    let errorMessage: String
    var body: some View {
        VStack {
            Image(systemName: Images.Common.errorExclamationMark)
                .font(.system(size: 50))
                .foregroundColor(.red)
            Text(errorMessage)
                .multilineTextAlignment(.center)
                .foregroundColor(.primary)
        }
    }
}

#Preview {
    ErrorView(errorMessage: Strings.ViewStrings.commonErrorMessage)
}
