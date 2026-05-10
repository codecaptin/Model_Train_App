//
//  PressableModifier.swift
//  Model Train App
//
//  Created by Aaron Thomas on 5/6/26.
//
// PressableModifier.swift

import SwiftUI

// MARK: - Pressable Button Style

struct PressableButtonStyle: ButtonStyle {
    var scaleAmount: CGFloat = 0.96

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaleEffect(configuration.isPressed ? scaleAmount : 1)
            .animation(.easeInOut(duration: 0.15), value: configuration.isPressed)
    }
}

// MARK: - Pressable Modifier (for non-Button views)

struct PressableModifier: ViewModifier {
    var scaleAmount: CGFloat = 0.96
    @State private var isPressed = false

    func body(content: Content) -> some View {
        content
            .scaleEffect(isPressed ? scaleAmount : 1)
            .animation(.easeInOut(duration: 0.15), value: isPressed)
            .onLongPressGesture(
                minimumDuration: 0,
                pressing: { isPressed = $0 },
                perform: {}
            )
    }
}

// MARK: - View Extensions

extension View {
    func pressable(scale: CGFloat = 0.96) -> some View {
        modifier(PressableModifier(scaleAmount: scale))
    }
}

extension ButtonStyle where Self == PressableButtonStyle {
    static var pressable: PressableButtonStyle { PressableButtonStyle() }
}
