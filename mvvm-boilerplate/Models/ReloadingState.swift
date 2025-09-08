//
//  ReloadingState.swift
//  beeline-agent-ios
//
//  Created by Samat on 28/7/25.
//

import Foundation

enum ReloadingState: Equatable {
    case none
    case reload
    case loading
    case error(message: String)
}
