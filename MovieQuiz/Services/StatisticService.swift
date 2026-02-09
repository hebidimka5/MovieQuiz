//
//  StatisticService.swift
//  MovieQuiz
//
//  Created by Николай  on 09.02.2026.
//

import Foundation

final class StatisticService {
    private let storage: UserDefaults = .standard

        var gamesCount: Int {
            get {
                storage.integer(forKey: Keys.gamesCount.rawValue)
            }
            set {
                storage.set(newValue, forKey: Keys.gamesCount.rawValue)
            }
        }
    private enum Keys: String {
        case gamesCount
        case bestGameCorrect
        case bestGameTotal
        case bestGameDate
        case totalCorrectAnswers
    }
    private var totalCorrectAnswers: Int {
            get {
                storage.integer(forKey: Keys.totalCorrectAnswers.rawValue)
            }
            set {
                storage.set(newValue, forKey: Keys.totalCorrectAnswers.rawValue)
            }
        }
}

extension StatisticService: StatisticServiceProtocol {
    var gameCount: Int {
        get {
            gamesCount
        }
        set {
            gamesCount = newValue
        }
    }
    
    var bestGame: GameResult {
        get {
            let correct = storage.integer(forKey: Keys.bestGameCorrect.rawValue)
            let total = storage.integer(forKey: Keys.bestGameTotal.rawValue)
            let date = storage.object(forKey: Keys.bestGameDate.rawValue) as? Date ?? Date()

            return GameResult(correct: correct, total: total, date: date)
        }
        
        set {
            storage.set(newValue.correct, forKey: Keys.bestGameCorrect.rawValue)
            storage.set(newValue.total, forKey: Keys.bestGameTotal.rawValue)
            storage.set(newValue.date, forKey: Keys.bestGameDate.rawValue)
        }
    }
    
    var totalAccuracy: Double {
        let totalQuestionsAsked = gamesCount * 10 // всегда по 10 вопросов в игре
        guard totalQuestionsAsked > 0 else { return 0 } // чтобы не делить на ноль
        return (Double(totalCorrectAnswers) / Double(totalQuestionsAsked)) * 100
    }
    
    func store(correct count: Int, total amount: Int) {
        totalCorrectAnswers += count

        gamesCount += 1

        let currentGame = GameResult(
                   correct: count,
                   total: amount,
                   date: Date()
               )

               
        if currentGame.correct > bestGame.correct {
                   bestGame = currentGame
        }
    }
    
    
}
