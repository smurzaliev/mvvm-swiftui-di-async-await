//
//  LaunchRepository.swift
//  beeline-agent-ios
//
//  Created by Samat on 28/7/25.
//

protocol LaunchRepository: AnyObject {
    func checkLaunchDirection() async -> Result<LaunchDirection, Error>
}
