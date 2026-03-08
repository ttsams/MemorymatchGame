//
//  CardView.swift
//  MemorymatchGame
//
//  Created by Tyler Sams on 3/8/26.
//
import SwiftUI

struct CardView: View {
    @ObservedObject var viewModel: ViewModel
    let card: Card
    
    @State private var dragAmount: CGSize = .zero
    @State private var rotation: Double = 0
    
    var body: some View {
        ZStack {
            
            CardFront
            CardBack
        }
        .rotation3DEffect(
            .degrees(card.isFaceUp ? 180 : 0),
            axis: (x: 0, y: 1, z: 0)
            )
        .offset(x: dragAmount.width, y: dragAmount.height)
        .rotationEffect(.degrees(rotation))
        .gesture(dragGesture)
        .onTapGesture(count: 2) {
            withAnimation {
                viewModel.selectCard(card)
            }
        }
        .opacity(card.isMatched ? 0.5 : 1)
        .animation(.easeInOut, value:card.isFaceUp)
    }
    
    private var CardFront: some View {
        RoundedRectangle(cornerRadius: 15)
            .fill(Color.white)
            .overlay(
                Text(card.content)
                    .font(.largeTitle)
            )
            .shadow(radius: 3)
            .opacity(card.isFaceUp ? 1 : 0)
    }
    
    private var CardBack: some View {
        RoundedRectangle(cornerRadius: 15)
            .fill(Color.blue)
            .overlay(
                StripedPattern()
            )
            .shadow(radius: 3)
            .opacity(card.isFaceUp ? 0 : 1)
    }
    
    struct StripedPattern: View {
        var body: some View {
            GeometryReader { geo in
                Path { path in
                    let spacing: CGFloat = 10
                    
                    for x in stride(from: 0,
                                    to: geo.size.width,
                                    by: spacing) {
                        path.move(to: CGPoint(x: x, y: 0))
                        path.addLine(to: CGPoint(x: x + geo.size.height, y: geo.size.height))
                    }
                }
                .stroke(Color.white.opacity(0.3),lineWidth: 2)
            }
        }
    }
    
    var dragGesture: some Gesture {
        DragGesture()
            .onChanged { value in
                dragAmount = value.translation
            }
            .onEnded { _ in
                withAnimation(.spring()) {
                    dragAmount = .zero
                }
            }
    }
}
