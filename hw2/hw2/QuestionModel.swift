//
//  QuestionModel.swift
//  hw2
//
//  Created by Anika Madan on 3/1/25.
//

import Foundation

struct Question {
  var text: String // The question text
  var imageName: String // Name of the local image file associated with the question
  var answers: [String] // The possible answers
  var correctAnswer: Int // The correct answer
}
