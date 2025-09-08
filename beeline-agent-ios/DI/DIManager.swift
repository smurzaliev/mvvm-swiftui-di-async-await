//
//  DIManager.swift
//  beeline-agent-ios
//
//  Created by Samat on 28/7/25.
//

import Foundation
import Swinject

final class DIManager {
    private let container = Container()
    
    // MARK: - Registering dependencies
    init() {
        registerRepositories()
        registerLoginViewModel()
        registerLaunchViewModel()
    }
    
    private func registerRepositories() {
        
        container.register(LaunchService.self) { _ in
            LaunchServiceImpl()
        }.inObjectScope(.weak)
        
        container.register(LaunchRepository.self) { c in
            LaunchRepositoryImpl(service: c.resolve(LaunchService.self)!)
        }.inObjectScope(.container)
        
        container.register(LoginService.self) { _ in
            LoginServiceImpl()
        }.inObjectScope(.weak)
        
        container.register(LoginRepository.self) { c in
            LoginRepositoryImpl(service: c.resolve(LoginService.self)!)
        }.inObjectScope(.container)
    }
    
    private func registerLoginViewModel() {
        container.register(LoginViewModel.self) { c in
            LoginViewModel(repository: c.resolve(LoginRepository.self)!)
        }.inObjectScope(.weak)
    }
    
    private func registerLaunchViewModel() {
        container.register(LaunchViewModel.self) { c in
            LaunchViewModel(repository: c.resolve(LaunchRepository.self)!)
        }.inObjectScope(.weak)
    }
    
    // MARK: - Getting dependencies
    public func resolve<T>() -> T {
        resolve(T.self)!
    }
    
    public func resolve<T>(_ type: T.Type) -> T? {
        container.resolve(type)
    }
}
