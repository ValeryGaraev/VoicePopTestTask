//
//  ApiKeyMiddleware.swift
//  VoicepopTestTask
//
//  Created by Valery Garaev on 13.10.2024.
//

import Foundation
import OpenAPIRuntime
import HTTPTypes

struct ApiKeyMiddleware: ClientMiddleware {
    func intercept(
        _ request: HTTPTypes.HTTPRequest,
        body: OpenAPIRuntime.HTTPBody?,
        baseURL: URL,
        operationID: String,
        next: @Sendable (
            HTTPTypes.HTTPRequest,
            OpenAPIRuntime.HTTPBody?,
            URL
        ) async throws -> (HTTPTypes.HTTPResponse, OpenAPIRuntime.HTTPBody?)
    ) async throws -> (HTTPTypes.HTTPResponse, OpenAPIRuntime.HTTPBody?) {
        var request = request
        request.path?.append("&key=38738026-cb365c92113f40af7a864c24a")

        return try await next(request, body, baseURL)
    }
}
