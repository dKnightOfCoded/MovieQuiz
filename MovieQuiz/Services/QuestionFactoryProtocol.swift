//
//  QuestionFactoryProtocol.swift
//  MovieQuiz
//
//  Created by S D on 25.10.2026.
//

import Foundation


protocol QuestionFactoryProtocol {
    func requestNextQuestion() -> QuizQuestion?
}
