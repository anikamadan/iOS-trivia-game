//
//  GameView.swift
//  hw2
//
//  Created by Anika Madan on 3/1/25.
//

// how to make high score on welcome page
// how to return to welcome screen once finished
// how to mantain high score when played again

import Foundation
import SwiftUI

struct GameView: View {
    @Bindable var quiz: QuizViewModel
    
    var body: some View {
        if(!quiz.quizFinished){
            VStack {
                Text(quiz.questions[quiz.currentQuestionIndex].text)
                    .font(.title)
                Spacer()
                Image(quiz.questions[quiz.currentQuestionIndex].imageName)
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                Spacer()
                AnswerView(buttonColor0: .blue, buttonColor1: .blue, buttonColor2: .blue, buttonColor3: .blue, quiz: quiz)
                Spacer()
                Text("Score: \(quiz.score)")
                    .padding()
                Button(action: quiz.resetQuiz){
                    Text("Restart Quiz")
                        .foregroundStyle(.red)
                }
            }
            .padding()
            .padding()
        }
        else{
            VStack{
                Text("Your score is: \(quiz.score)")
                    .font(.title)
                    .padding()
                Text("Your high score is: \(quiz.highscore)")
                    .padding()
            }
//            NavigationStack{
//                VStack{
//                    Text("Your score is: \(quiz.score)")
//                        .font(.title)
//                        .padding()
//                    Text("Your high score is: \(quiz.highscore)")
//                        .padding()
//                    NavigationLink("Restart Game", destination: WelcomeView())
//                        .font(.title)
//                        .buttonBorderShape(.capsule)
//                        .buttonStyle(.borderedProminent)
//                }
                .padding()
//            }
        }
    }
    
    
}

struct AnswerView: View {
    @State var buttonColor0: Color
    @State var buttonColor1: Color
    @State var buttonColor2: Color
    @State var buttonColor3: Color
    @Bindable var quiz: QuizViewModel
    
    var body: some View {
        VStack{
            Button(action: {
                if changeColor(answer: 0) {
                    buttonColor0 = .green
                } else {
                    buttonColor0 = .red
                }
                DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                    buttonColor0 = .blue
                    quiz.submitAnswer(answer: 0)
                    
                }
            }) {
                Text(quiz.questions[quiz.currentQuestionIndex].answers[0])
                    .padding()
                    .frame(maxWidth: .infinity)
                    .foregroundColor(.white)
                    .background(buttonColor0)
                    .cornerRadius(10)
            }
            Button(action: {
                if changeColor(answer: 1) {
                    buttonColor1 = .green
                } else {
                    buttonColor1 = .red
                }
                DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                    buttonColor1 = .blue
                    quiz.submitAnswer(answer: 1)
                }
            }) {
                Text(quiz.questions[quiz.currentQuestionIndex].answers[1])
                    .padding()
                    .frame(maxWidth: .infinity)
                    .foregroundColor(.white)
                    .background(buttonColor1)
                    .cornerRadius(10)
            }
            Button(action: {
                if changeColor(answer: 2) {
                    buttonColor2 = .green
                } else {
                    buttonColor2 = .red
                }
                DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                    buttonColor2 = .blue
                    quiz.submitAnswer(answer: 2)
                }
            }) {
                Text(quiz.questions[quiz.currentQuestionIndex].answers[2])
                    .padding()
                    .frame(maxWidth: .infinity)
                    .foregroundColor(.white)
                    .background(buttonColor2)
                    .cornerRadius(10)
            }
            Button(action: {
                if changeColor(answer: 3) {
                    buttonColor3 = .green
                } else {
                    buttonColor3 = .red
                }
                DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                    buttonColor3 = .blue
                    quiz.submitAnswer(answer: 3)
                }
            }) {
                Text(quiz.questions[quiz.currentQuestionIndex].answers[3])
                    .padding()
                    .frame(maxWidth: .infinity)
                    .foregroundColor(.white)
                    .background(buttonColor3)
                    .cornerRadius(10)
            }
        }
        
    }
    
    private func changeColor(answer: Int) -> Bool {
        if(answer==quiz.questions[quiz.currentQuestionIndex].correctAnswer){
            return true
        }
        return false
    }
}

