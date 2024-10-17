//
//  PhotosViewModel.swift
//  VoicepopTestTask
//
//  Created by Valery Garaev on 13.10.2024.
//

import Combine
import Foundation

@MainActor
final class PhotosViewModel: ObservableObject {
    @Published private(set) var normalPhotos: Photos = []
    @Published private(set) var graffitiPhotos: Photos = []

    private let networkClient: NetworkClient

    init(networkClient: NetworkClient) {
        self.networkClient = networkClient
    }

    func fetchPhotos(query: String) async throws {
        async let normalPhotosTask = networkClient.fetchPhotos(query: query)
        async let graffitiPhotosTask = networkClient.fetchPhotos(query: query + " graffiti")

        let (normalPhotosResult, graffitiPhotosResult) = try await (normalPhotosTask, graffitiPhotosTask)

        self.normalPhotos = normalPhotosResult
        self.graffitiPhotos = graffitiPhotosResult
    }
}

extension PhotosViewModel {
    typealias Photo = Components.Schemas.PhotosPayload
    
    var pairedPhotos: [(normal: Photo, graffiti: Photo)] {
        zip(normalPhotos, graffitiPhotos).map { (normal: $0, graffiti: $1) }
    }
}
