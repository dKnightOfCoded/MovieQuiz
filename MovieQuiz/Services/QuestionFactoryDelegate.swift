//
//  QuestionFactoryDelegate.swift
//  MovieQuiz
//
//  Created by S D on 30.10.2026.
//

import Foundation


protocol QuestionFactoryDelegate: AnyObject {
    func didReceiveNextQuestion(question: QuizQuestion?)    
}
