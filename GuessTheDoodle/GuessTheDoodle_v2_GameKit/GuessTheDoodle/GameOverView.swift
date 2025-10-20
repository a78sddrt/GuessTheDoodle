//
//  GameOverView.swift
//  GuessTheDoodle
//
//  Created by 王崇亘 on 2024/7/30.
//

import SwiftUI

struct GameOverView: View {
    @ObservedObject var matchManager: MatchManager
    
    var body: some View {
        VStack{
            Spacer()
            
            Image("gameOver")
                .resizable()
                .scaledToFit()
                .padding(.horizontal,70)
                .padding(.vertical)
            
            Text("Score: \(matchManager.score)")
                .font(.title)
                .bold()
                .foregroundColor(Color("primaryYellow"))
            
            
            Spacer()
            
            Button{
                // TODO: Go back to menu
            } label: {
                Text("Menu")
                    .foregroundColor(Color("menuBtn"))
                    .brightness(-0.4)
                    .font(.largeTitle)
                    .bold()
                    .foregroundColor(.white)
            }
            .padding(.vertical, 20)
            .padding(.horizontal, 100)
            .background(
                Capsule(style: .circular)
                    .fill(Color("menuBtn"))
            )
            
            Spacer()
        }
        .background(
            Image("gameOverBg")
                .resizable()
                .scaledToFill()
                .scaleEffect(1.1)
        )
        .ignoresSafeArea()
    }
}

#Preview {
    GameOverView(matchManager: MatchManager())
}
