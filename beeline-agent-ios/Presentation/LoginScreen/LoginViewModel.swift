//
//  LoginViewModel.swift
//  beeline-agent-ios
//
//  Created by Samat on 28/7/25.
//

import Foundation
import Combine

final class LoginViewModel: ObservableObject {
    
    private let repository: LoginRepository
    
    
    
    init(repository: LoginRepository) {
        self.repository = repository
    }
    
    
}
