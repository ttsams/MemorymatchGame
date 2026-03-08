//
//  ViewModel.swift
//  MemorymatchGame
//
//  Created by Tyler Sams on 3/8/26.
//

import SwiftUI
import Combine

class ViewModel: ObservableObject {
    @Published var cards: [Card] = []
    @Published var score = 0
    @Published var moves = 0
    @Published var gameOver = false
    
    private var firstSelectedCardIndex: Int?
    
    init() {
        startNewGame()
    }
    func startNewGame() {
        let emojis = ["🦦","🫡","🙂‍↔️","🫠","🥲","🥹","🤨","🫥"]
        
        var deck: [Card] = []
        
        for emoji in emojis {
            deck.append(Card(content: emoji))
            deck.append(Card(content: emoji))
        }
        
        cards = deck.shuffled()
        
        score = 0
        moves = 0
        gameOver = false
        firstSelectedCardIndex = nil
    }
    
    func shuffleCards() {
        cards.shuffle()
    }
    
    func selectCard(_ Card: Card) {
        guard let index = cards.firstIndex(where: {$0.id == Card.id}),!cards[index].isFaceUp, !cards[index].isMatched else {
            return}
        
        cards[index].isFaceUp = true
        
        if let firstIndex = firstSelectedCardIndex {
            moves += 1
            if cards[firstIndex].content == cards[index].content {
                cards[firstIndex].isMatched = true
                cards[index].isMatched = true
                score += 2
                
                if cards.allSatisfy({$0.isMatched}) {
                    gameOver = true
                }
            } else {
                if score > 0{
                    score -= 1
                }
                DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                    self.cards[firstIndex].isFaceUp = false
                    self.cards[index].isFaceUp = false
                }
        }
            firstSelectedCardIndex = nil
        } else {
            for i in cards.indices {
                if !cards[i].isMatched {
                    cards[i].isFaceUp = false
                }
            }
            cards[index].isFaceUp = true
            firstSelectedCardIndex = index
        }
    }
}
