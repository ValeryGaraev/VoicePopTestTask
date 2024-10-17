//
//  NetworkError.swift
//  VoicepopTestTask
//
//  Created by Valery Garaev on 13.10.2024.
//

import Foundation

enum NetworkError: Error {
    case badRequest
    case invalidResponse
    case unknown
}
