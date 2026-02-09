//
//  QuestionFactoryDelegate.swift
//  MovieQuiz
//
//  Created by Николай  on 06.02.2026.
//

import Foundation

protocol QuestionFactoryDelegate: AnyObject {               
    func didReceiveNextQuestion(question: QuizQuestion?)
}
