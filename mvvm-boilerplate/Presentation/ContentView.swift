//
//  ContentView.swift
//  beeline-agent-ios
//
//  Created by Samat on 25/7/25.
//

import SwiftUI

struct ContentView: View {
    
    @Environment(\.colorScheme) private var colorScheme
    @AppStorage("appTheme") private var appTheme = AppTheme.device
    
    @Environment(\.diManager) private var di
    
    var body: some View {
        NavigationStack {
            LaunchScreen(viewModel: di.resolve())
        }
        .preferredColorScheme(appTheme.scheme(colorScheme))
    }
}

#Preview {
    ContentView()
}
