//
//  CardModel.swift
//  MemorymatchGame
//
//  Created by Tyler Sams on 3/8/26.
//

import SwiftUI

struct Card: Identifiable {
   let id = UUID()
   var isFaceUp: Bool = false
   var isMatched: Bool = false
   var content: String
   var position: CGFloat = 0
}
