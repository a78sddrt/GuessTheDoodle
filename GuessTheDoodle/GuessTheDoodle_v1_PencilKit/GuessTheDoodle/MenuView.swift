//
//  MenuView.swift
//  GuessTheDoodle
//
//  Created by 王崇亘 on 2024/7/30.
//

import SwiftUI

struct MenuView: View {
    @ObservedObject var matchmanager: MatchManager
    
    var body: some View {
        VStack{
            Spacer()
            
            Image("logo")
                .resizable()
                .scaledToFit()
                .padding(30)
            
            Spacer()
            
            Button{
                // TODO: Start the matchmaking menu
            } label: {
                Text("START")
                    .font(.largeTitle)
                    .bold()
                    .foregroundColor(.white)
            }
            .padding(.vertical, 20)
            .padding(.horizontal, 100)
            .disabled(matchmanager.authenticationState != .authenticated || matchmanager.inGame)
            .background(
                Capsule(style: .circular)
                    .fill(matchmanager.authenticationState != .authenticated || matchmanager.inGame ? .gray : Color("playBtn"))
            )
            
            Text(matchmanager.authenticationState.rawValue)
                .font(.headline.weight(.semibold))
                .foregroundColor(Color("primaryYellow"))
                .padding()
            
            Spacer()
        }
        .background(
            Image("menuBg")
                .resizable()
                .scaledToFill()
                .scaleEffect(1.1)
        )
        .ignoresSafeArea()
    }
}

#Preview {
    MenuView(matchmanager: MatchManager())
}
