//
//  LaunchLogoView.swift
//  beeline-agent-ios
//
//  Created by Samat on 28/7/25.
//

import SwiftUI

struct LaunchLogoView: View {
    @Binding var isAnimating: Bool
    @State private var scale: CGFloat = 1.0
    
    var body: some View {
        Image(.logoApp)
            .resizable()
            .scaledToFit()
            .frame(width: 100, height: 100)
            .scaleEffect(scale)
            .onAppear {
                startOrStopAnimation()
            }
            .onChange(of: isAnimating) { _ in
                startOrStopAnimation()
            }
    }
    
    private func startOrStopAnimation() {
        if isAnimating {
            animatePulse()
        } else {
            scale = 1.0
        }
    }
    
    private func animatePulse() {
        withAnimation(.easeInOut(duration: 0.6)) {
            scale = 0.9
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.6) {
            withAnimation(.easeInOut(duration: 0.6)) {
                scale = 1.0
            }
            
            // Repeat if still animating
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.6) {
                if isAnimating {
                    animatePulse()
                }
            }
        }
    }
}

struct LaunchLogoView_Previews: PreviewProvider {
    static var previews: some View {
        LaunchLogoView(isAnimating: .constant(true))
    }
}
