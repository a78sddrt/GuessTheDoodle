//
//  Misc.swift
//  GuessTheDoodle
//
//  Created by 王崇亘 on 2024/7/30.
//

import Foundation

let everydayObjects: [String] = [
    "Phone",
    "Keys",
    "Notebook",
    "Glasses",
    "Backpack",
    "Water Bottle",
    "Wallet",
    "Watch",
    "Pen",
    "Headphones"
]

enum PlayerAuthState: String {
    case authenticating = "Logging in..."
    case unauthenticated = "Please sign in."
    case authenticated = ""
    
    case error = "Some error occurs."
    case restricted = "You are not allowed to play."
}

struct PastGuess: Identifiable{
    let id = UUID()
    var message: String
    var correct: Bool
}

let maxTimeRemaining = 100
