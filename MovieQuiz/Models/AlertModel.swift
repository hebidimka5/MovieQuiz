//
//  AlertModel.swift
//  MovieQuiz
//
//  Created by Николай  on 07.02.2026.
//

import Foundation

struct AlertModel {
    var title: String
    var message: String
    var buttonText: String
    var completion: () -> Void
}
