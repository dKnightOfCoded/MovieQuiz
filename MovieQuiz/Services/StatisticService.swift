//
//  StatisticService.swift
//  MovieQuiz
//
//  Created by S D on 17.11.2026.
//

import Foundation


final class StatisticService: StatisticServiceProtocol {
    
    private let storage: UserDefaults = .standard
    
    private enum Keys: String {
        case gamesCount          // Для счётчика сыгранных игр
        case bestGameCorrect     // Для количества правильных ответов в лучшей игре
        case bestGameTotal       // Для общего количества вопросов в лучшей игре
        case bestGameDate        // Для даты лучшей игры
        case totalCorrectAnswers // Для общего количества правильных ответов за все игры
        case totalQuestionsAsked // Для общего количества вопросов, заданных за все игры
    }
    
    // Keys.bestGameDate.rawValue
    
    private var totalCorrectAnswers: Int {
        get {
            // Добавьте чтение значения из UserDefaults
            storage.integer(forKey: Keys.totalCorrectAnswers.rawValue)
        }
        set {
            // Добавьте запись значения newValue в UserDefaults
            storage.set(newValue, forKey: Keys.totalCorrectAnswers.rawValue)
        }
    }
    
    
    
    private var totalQuestionsAsked: Int {
        get {
            // Добавьте чтение значения из UserDefaults
            storage.integer(forKey: Keys.totalQuestionsAsked.rawValue)
        }
        set {
            // Добавьте запись значения newValue в UserDefaults
            storage.set(newValue, forKey: Keys.totalQuestionsAsked.rawValue)
        }
    }
    
    
    
    
    var gamesCount: Int {
        get {
            // Добавьте чтение значения из UserDefaults
            storage.integer(forKey: Keys.gamesCount.rawValue)
        }
        set {
            // Добавьте запись значения newValue в UserDefaults
            storage.set(newValue, forKey: Keys.gamesCount.rawValue)
        }
    }
    
    var bestGame: GameResult {
        get {
            // Добавьте чтение значений полей GameResult(correct, total и date) из UserDefaults,
            // затем создайте GameResult от полученных значений
            let correct = storage.integer(forKey: Keys.bestGameCorrect.rawValue)
            let total = storage.integer(forKey: Keys.bestGameTotal.rawValue)
            let date = storage.object(forKey: Keys.bestGameDate.rawValue) as? Date ?? Date()
            return GameResult(correct: correct, total: total, date: date)
            
        }
        set {
            // Добавьте запись значений каждого поля из newValue в UserDefaults
            storage.set(newValue.correct, forKey: Keys.bestGameCorrect.rawValue)
            storage.set(newValue.total, forKey: Keys.bestGameTotal.rawValue)
            storage.set(newValue.date, forKey: Keys.bestGameDate.rawValue)

        }
    }
    
    var totalAccuracy: Double {
        // отношение общего числа правильных ответов
        // ко всем заданным вопросам за все игры
        
        guard totalQuestionsAsked != 0 else {return 0}
        
        return Double(totalCorrectAnswers/totalQuestionsAsked * 100)
        
    }
    
    
    
    
    func store(correct count: Int, total amount: Int) {
//        UserDefaults.standard.set(amount, forKey: "totalAmount")
//        UserDefaults.standard.set(count, forKey: "correctCount")
        totalQuestionsAsked += amount
        totalCorrectAnswers += count
        gamesCount += 1
        
        if count > bestGame.correct {
            storage.set(count, forKey: Keys.bestGameCorrect.rawValue)
            storage.set(Data(), forKey: Keys.bestGameDate.rawValue)
        }
        
        
        
    }
    
     
}
