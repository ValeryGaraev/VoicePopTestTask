//
//  NetworkClient.swift
//  VoicepopTestTask
//
//  Created by Valery Garaev on 13.10.2024.
//

import Foundation
import OpenAPIURLSession

typealias Photos = Components.Schemas.Photos

final class NetworkClient: Sendable {
    private let client: any APIProtocol

    init() throws {
        client = Client(
            serverURL: try Servers.server1(),
            transport: URLSessionTransport(),
            middlewares: [ApiKeyMiddleware()]
        )
    }

    func fetchPhotos(query: String, perPage: Int = 10) async throws -> Photos {
        switch try await client.getPhotos(query: .init(q: query, per_page: perPage)) {
            case .ok(let response):
                guard let photos = try response.body.json.hits else { throw NetworkError.invalidResponse }

                return photos
            case .badRequest:
                throw NetworkError.badRequest
            case .undocumented:
                throw NetworkError.unknown
        }
    }
}
