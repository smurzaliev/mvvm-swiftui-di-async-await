//
//  LoginScreen.swift
//  beeline-agent-ios
//
//  Created by Samat on 28/7/25.
//

import SwiftUI

struct LoginScreen: View {
    @StateObject var viewModel: LoginViewModel
    @Environment(\.diManager) private var di
    
    var body: some View {
        VStack{
            Text("Welcome to LoginScreen")
        }
        .navigationBarHidden(true)
    }
}

//#Preview {
//    LoginScreen()
//}
