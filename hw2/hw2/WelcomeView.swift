//
//  WelcomeView.swift
//  hw2
//
//  Created by Anika Madan on 3/1/25.
//

import Foundation
import SwiftUI

struct WelcomeView: View {
    @State var quiz = QuizViewModel()
    @State var path = NavigationPath()
    
    var body: some View {
        
        NavigationStack{
            VStack {
                Text("Welcome to Penn Trivia!")
                    .font(.largeTitle)
                    .onAppear{
                        quiz.resetQuiz()
                    }
                    .font(.custom("Staatliches-Regular", size: 32))
                    .foregroundStyle(.blue)
                    .bold()
                    .padding()
                Image("upenn")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .scaleEffect(0.8)
                Text("High Score: \(quiz.highscore)")
                    .padding()
                Button(action: quiz.resetQuiz){
                    NavigationLink("Start Game", destination: GameView(quiz: quiz))
                        .font(.title)
                        .buttonBorderShape(.capsule)
                        .buttonStyle(.borderedProminent)
                }
                
        
//                NavigationLink(destination: GameView(quiz: quiz)) {
//                    Button(action: quiz.resetQuiz ) {
//                        Text("Start Game")
//                    }
//                    .font(.title)
//                    .buttonBorderShape(.capsule)
//                    .buttonStyle(.borderedProminent)
//                }
                
                Spacer()
                InstructionsView()
            }
            .padding()
        }
        
    }
}

struct InstructionsView: View {
    @State var showInstructionsMenu = false
    var body: some View {
        Toggle("Show Instructions Menu", isOn: $showInstructionsMenu)
            .sheet(isPresented: $showInstructionsMenu){
                Spacer()
                Text("Press Sart Game to begin")
                    .padding()
                    .font(.title)
                Text("For each question, choose the answer you think is correct")
                    .multilineTextAlignment(.center)
                    .font(.title)
                Text("The game will keep track of how many questions you get right and your high score")
                    .padding()
                    .multilineTextAlignment(.center)
                    .font(.title)
                Spacer()
                Text("Back")
                    .foregroundStyle(.blue)
                    .font(.title)
                    .onTapGesture {
                        showInstructionsMenu = false
                    }
                        
            }
    }
}



#Preview {
    WelcomeView()
}
