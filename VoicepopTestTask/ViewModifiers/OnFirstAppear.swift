//
//  OnFirstAppear.swift
//  VoicepopTestTask
//
//  Created by Valery Garaev on 13.10.2024.
//

import SwiftUI

private struct OnFirstAppear: ViewModifier {
    private let action: () -> Void

    @State
    private var hasAppeared = false

    init(action: @escaping () -> Void) {
        self.action = action
    }

    func body(content: Content) -> some View {
        content.onAppear {
            guard !hasAppeared else { return }

            hasAppeared = true
            action()
        }
    }
}

extension View {
    func onFirstAppear(_ action: @escaping () -> Void) -> some View {
        modifier(OnFirstAppear(action: action))
    }
}
