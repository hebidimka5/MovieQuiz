//
//  StatisticServiceProtocol.swift
//  MovieQuiz
//
//  Created by Николай  on 09.02.2026.
//

import Foundation

protocol StatisticServiceProtocol {
    var gameCount: Int { get }
    var bestGame: GameResult { get }
    var totalAccuracy: Double { get }
    
    func store(correct count: Int, total amount: Int) 
}
