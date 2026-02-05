//
//  QuizViewModel.swift
//  hw2
//
//  Created by Anika Madan on 3/1/25.
//

import Foundation
import SwiftUI

@Observable
class QuizViewModel {
    // MARK: - Properties
    var questions: [Question] = [] // Array to store questions
    var currentQuestionIndex: Int = 0 // Index of the current question
    var selectedAnswer: Int? = nil // The user's selected answer
    var score: Int = 0 // The user's score
    var highscore: Int = 0 // The user's highscore
    var quizFinished: Bool = false // Flag to determine if the quiz has finished
    
    
    // MARK: - Initialization
    init() {
        loadQuestions() // Call to load questions into the array
    }
    
    // MARK: - Methods
    
    /// Initializes questions array with data.
    func loadQuestions() {
        // Hard-coded questions with local images
        self.questions = [
            // Add questions here. Example:
            Question(text: "How many health code violations has Hill Dining Hall received?",
                     imageName: "hill",
                     answers: ["0", "16", "21", "34"],
                     correctAnswer: 1),
            Question(text: "How much does the most expensive salad at Pret cost?",
                     imageName: "pret",
                     answers: ["$12", "$15", "$18", "$21"],
                     correctAnswer: 2),
            Question(text: "On average, what percent of students are admitted ED",
                     imageName: "ed",
                     answers: ["50%", "30%", "80%", "15%"],
                     correctAnswer: 0),
            Question(text: "Why was the business frat Delta Sigma Pi suspended in 2024?",
                     imageName: "frat",
                     answers: ["Hazing, alcohol and/or drug violations", "Harboring a pet alligator", "Public nudity at a frat event", "Mocking kidnapped Israelis"],
                     correctAnswer: 3),
            Question(text: "In 2024, how many students participated in Penn Marriage Pact?",
                     imageName: "pmp",
                     answers: ["1,000", "3,500", "5,000", "10,000"],
                     correctAnswer: 2)
        ]
    }
    /// Processes the selected answer, updates the score and advances to the next question.
    func submitAnswer(answer: Int) {
        // Functionality to be implemented: check the selected answer, update score, move to next question or finish quiz.
        let question = questions[currentQuestionIndex]
        selectedAnswer = answer
        if (selectedAnswer ?? -1 == question.correctAnswer){
            score = score+1
        }
        
        if(currentQuestionIndex == 4){
            quizFinished = true
            if (score>highscore){
                highscore = score
            }
        }
        else{
            currentQuestionIndex = currentQuestionIndex + 1
        }
    }
    
    /// Resets the quiz to its initial state for a new game.
    func resetQuiz() {
        // Functionality to be implemented: reset current question index, score, and quiz finished status; reload questions.
        score = 0
        currentQuestionIndex = 0
        loadQuestions()
        quizFinished = false
    }
    
}
