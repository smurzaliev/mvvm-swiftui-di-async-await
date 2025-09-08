//
//  LaunchScreen.swift
//  beeline-agent-ios
//
//  Created by Samat on 28/7/25.
//

import SwiftUI

struct LaunchScreen: View {
    @StateObject var viewModel: LaunchViewModel
    @Environment(\.diManager) private var di

    var body: some View {
        NavigationStack(path: $viewModel.path) {
            VStack {
                Spacer()
                LaunchLogoView(isAnimating: $viewModel.isAnimating)
                Button("Retry") {
                    viewModel.onRetry()
                }
                .hidden(!viewModel.showRetryButton)
                Spacer()
                Text(viewModel.errorMessage ?? "")
                    .foregroundColor(.red)
                    .hidden(viewModel.errorMessage == nil)
            }
            .navigationDestination(for: LaunchDirection.self) { direction in
                switch direction {
                case .login:
                    LoginScreen(viewModel: di.resolve())
                case .auth:
//                    AuthView()
                    do{}
                case .otp(let phoneNumber):
//                    OTPView(phoneNumber: phoneNumber)
                    do{}
                }
            }
            .onReceive(viewModel.$resultStatus) { status in
                switch status {
                case .loading:
                    viewModel.isAnimating = true
                    viewModel.showRetryButton = false
                    viewModel.errorMessage = nil
                case .success(let direction):
                    viewModel.isAnimating = false
                    viewModel.path.append(direction)
                case .error(let message):
                    viewModel.isAnimating = false
                    viewModel.showRetryButton = true
                    viewModel.errorMessage = message
                }
            }
            .onAppear {
                viewModel.onRetry()
            }
        }
    }
}


//#Preview {
//    LaunchScreen(viewModel: LaunchViewModel())
//}
