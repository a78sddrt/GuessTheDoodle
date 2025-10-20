//
//  MatchManager.swift
//  GuessTheDoodle
//
//  Created by 王崇亘 on 2024/7/30.
//

import Foundation

class MatchManager: ObservableObject{
    @Published var inGame = false
    @Published var isGameOver = false
    @Published var authenticationState = PlayerAuthState.authenticating
    
    @Published var currentlyDrawing = true
    @Published var drawPrompt = ""
    @Published var pastGuesses = [PastGuess]()
    
    @Published var score = 0
    @Published var remainingTime = maxTimeRemaining
}
