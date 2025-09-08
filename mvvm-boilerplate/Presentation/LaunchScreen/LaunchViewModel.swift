//
//  LaunchViewModel.swift
//  beeline-agent-ios
//
//  Created by Samat on 28/7/25.
//

import Foundation
import Combine

final class LaunchViewModel: ObservableObject {
    private let repository: LaunchRepository
    private var cancellables = Set<AnyCancellable>()
    
    @Published var isAnimating: Bool = false
    @Published var showRetryButton: Bool = false
    @Published var errorMessage: String? = nil
    @Published var resultStatus: ResultStatus = .loading
    @Published var path: [LaunchDirection] = []
    
    // Mock mode toggle
    private let useMock: Bool = false // Set to false to use real repository
    
    init(repository: LaunchRepository) {
        self.repository = repository
    }
    
    func onRetry() {
        resultStatus = .loading
        isAnimating = true
        if useMock {
            simulateMockFailure()
        } else {
            checkLaunchDirection()
        }
    }
    
    private func simulateMockFailure() {
        // Simulate a 2-second delay before showing retry button
        DispatchQueue.main.asyncAfter(deadline: .now() + 5.0) { [weak self] in
            self?.resultStatus = .error("Mock error: Failed to load")
            self?.isAnimating = false
            self?.showRetryButton = true
            self?.errorMessage = "Mock error: Failed to load"
        }
    }
    
    private func checkLaunchDirection() {
        Task {
            DispatchQueue.main.asyncAfter(deadline: .now() + 3.0) { [weak self] in

                self?.path.append(.login) // or .auth or .otp(phoneNumber)

            }
//            let result = await repository.checkLaunchDirection()
//            await MainActor.run {
//                switch result {
//                case .success(let direction):
//                    self.resultStatus = .success(direction)
//                case .failure(let error):
//                    self.resultStatus = .error(error.localizedDescription)
//                    self.isAnimating = false
//                }
//            }
        }
    }
}
