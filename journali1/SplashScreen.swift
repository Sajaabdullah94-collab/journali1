//
//  SplashScreen.swift
//  journali1
//
//  Created by saja on 05/05/1447 AH.
//
import SwiftUI
struct SplashScreenView: View {
    private let splashScreenDuration: TimeInterval = 2
    @State private var  isSplashScreenFinished: Bool = false
    
    var body: some View {
        ZStack {
            // Background color
            Color.background
                .ignoresSafeArea()
            VStack(spacing: 16) {
                Image("splashpage1")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 100, height: 100)
                    .foregroundStyle(.orange, .purple)
                    .shadow(radius: 10)
                
                // App name
                Text("Journali")
                    .font(.system(size: 40, weight: .bold))
                    .foregroundColor(.white)
                
                // Subtitle
                Text("Your thoughts, your story")
                    .font(.system(size: 18, weight: .medium))
                    .foregroundColor(.white)
            }
            .multilineTextAlignment(.center)
            .padding()
        }
        
        .onAppear {
            DispatchQueue.main.asyncAfter(deadline: .now() + 3){
                self.isSplashScreenFinished = true
            }
        }
        .fullScreenCover(isPresented: $isSplashScreenFinished) {
            ContentView()
            
        }
    }
}
#Preview {
    SplashScreenView()
}
