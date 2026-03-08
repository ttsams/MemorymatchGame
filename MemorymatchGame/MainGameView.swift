//
//  MainGameView.swift
//  MemorymatchGame
//
//  Created by Tyler Sams on 3/8/26.
//

import SwiftUI

struct MainGameView: View {
   @StateObject var viewModel = ViewModel()
   
   var body: some View {
       GeometryReader { geo in
           let isLandscape = geo.size.width > geo.size.height
           
           ZStack {
               Color.blue.opacity(0.2)
                   .ignoresSafeArea()
               
               if isLandscape {
                   HStack {
                       cardGrid(size: geo.size)
                       
                       ControlPanel(viewModel: viewModel)
                           .frame(width:200)
                   }
               } else {
                   VStack {
                       cardGrid(size: geo.size)
                       
                       ControlPanel(viewModel: viewModel)
                   }
               }
           }
       }
   }
   
   func cardGrid(size: CGSize) -> some View {
       let columns = [
           GridItem(.adaptive(minimum: size.width > size.height ? 100 : 80 ))
       ]
       
       return LazyVGrid(columns: columns) {
           ForEach(viewModel.cards) {card in
               
               CardView(viewModel: viewModel, card: card)
                   .aspectRatio(2/3, contentMode: .fit)
                   .padding(4)
           }
       }
       .padding()
   }
}

#Preview() {
    MainGameView()
}
