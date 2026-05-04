//
//  TrainLandingView.swift
//  Model Train App
//
//  Created by Aaron Thomas on 5/3/26.
//

import SwiftUI

struct TrainLandingView: View {
    @State private var viewModel = TrainLandingViewModel()

    // Your color palette — tweak these to match your style
    private let accent  = Color(hex: "#6C63FF")
    private let cardBg  = Color(hex: "#1A1A2E")
    private let pageBg  = Color(hex: "#0D0D1A")

    var body: some View {
        ZStack(alignment: .bottom) {
            pageBg.ignoresSafeArea()

            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 0) {
                    // sections go here in Part B–E
                }
                .padding(.bottom, 100)
            }

            // tab bar goes here in Part F
        }
        .preferredColorScheme(.dark)
    }
}
