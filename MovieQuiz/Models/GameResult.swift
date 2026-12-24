//
//  GameResult.swift
//  MovieQuiz
//
//  Created by S D on 19.11.2026.
//

import Foundation

struct GameResult {
    let correct: Int
    let total: Int
    let date: Date

    // метод сравнения по количеству верных ответов
    func isBetterThan(_ another: GameResult) -> Bool {
        correct > another.correct
    }
    
}
