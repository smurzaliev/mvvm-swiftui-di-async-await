//
//  LoginRepositoryImpl.swift
//
//  Created by Samat on 28/7/25.
//

import Foundation

// Models
enum LaunchDirection: Hashable {
    case login
    case auth
    case otp(phoneNumber: String)
}

enum ResultStatus {
    case loading
    case success(LaunchDirection)
    case error(String)
}

final class LoginRepositoryImpl: LoginRepository {
    
    private let service: LoginService
    
    init(service: LoginService) {
        self.service = service
    }
}
