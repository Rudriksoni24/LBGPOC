//
//  JailBreakView.swift
//  LBGPOC
//
//  Created by Rudrik on 2026-01-12.
//

import SwiftUI

struct JailBreakView: View {
    var body: some View {
        ZStack {
            Color.red.ignoresSafeArea()
            
            VStack(spacing: 20) {
                Image(systemName: Images.Common.errorExclamationMarkFill)
                    .font(.system(size: 80))
                    .foregroundColor(.white)
                
                Text(Strings.ViewStrings.jailBreakTitle)
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                
                Text(Strings.ViewStrings.jailBreakDescription)
                    .font(.title2)
                    .multilineTextAlignment(.center)
                    .foregroundColor(.white)
                    .padding(.horizontal)
            }
        }
    }
}

#Preview {
    JailBreakView()
}
