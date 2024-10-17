//
//  PhotosBuilder.swift
//  VoicepopTestTask
//
//  Created by Valery Garaev on 13.10.2024.
//

import Foundation

@MainActor
protocol PhotosBuilderProtocol {
    func build() throws -> PhotosViewController
}

final class PhotosBuilder: PhotosBuilderProtocol {
    func build() throws -> PhotosViewController {
        let viewModel = PhotosViewModel(networkClient: try NetworkClient())
        let view = PhotosView(viewModel: viewModel)
        let controller = PhotosViewController(rootView: view)

        return controller
    }
}
