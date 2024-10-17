//
//  PhotosView.swift
//  VoicepopTestTask
//
//  Created by Valery Garaev on 13.10.2024.
//

import SwiftUI
import Kingfisher

struct PhotosView: View {
    @ObservedObject var viewModel: PhotosViewModel

    var body: some View {
        ScrollView {
            LazyVStack {
                ForEach(viewModel.pairedPhotos, id: \.normal.hashValue) { pair in
                    HStack(spacing: Constants.spacing) {
                        photoAndTagsView((urlString: pair.normal.webformatURL, tags: pair.normal.tags))
                        photoAndTagsView((urlString: pair.graffiti.webformatURL, tags: pair.graffiti.tags))
                    }
                }
            }
        }
        .padding(.horizontal, Constants.horizontalPadding)
        .onFirstAppear {
            Task {
                try await viewModel.fetchPhotos(query: "random image")
            }
        }
    }

    @ViewBuilder
    private func photoAndTagsView(_ data: (urlString: String?, tags: String?)) -> some View {
        VStack {
            asyncPhotoView(data.urlString)

            if let tags = data.tags {
                Text(tags)
            }
        }
    }

    @ViewBuilder
    private func asyncPhotoView(_ urlString: String?) -> some View {
        if
            let urlString,
            let url = URL(string: urlString)
        {
            KFImage(url)
                .placeholder({
                    ProgressView()
                        .frame(width: Constants.imageWidth)
                })
                .cacheMemoryOnly()
                .fade(duration: 0.25)
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: Constants.imageWidth)
        }
    }
}

private extension PhotosView {
    @MainActor
    enum Constants {
        static let spacing: CGFloat = 8
        static let horizontalPadding: CGFloat = 8
        static let imageWidth: CGFloat = UIScreen.main.bounds.width / 2 - horizontalPadding * 2 - spacing
    }
}
