//
//  AppTheme.swift
//  Model Train App
//
//  Created by Aaron Thomas on 5/5/26.
//

// AppTheme.swift
import SwiftUI

// MARK: - Spacing

enum Spacing {
    static let xxxs: CGFloat =  2
    static let xxs:  CGFloat =  4
    static let xs:   CGFloat =  8
    static let sm:   CGFloat = 12
    static let md:   CGFloat = 16
    static let lg:   CGFloat = 24
    static let xl:   CGFloat = 32
    static let xxl:  CGFloat = 48
    static let xxxl: CGFloat = 64
}

// MARK: - Corner Radius

enum Radius {
    static let sm:   CGFloat =  6
    static let md:   CGFloat = 10
    static let lg:   CGFloat = 14
    static let xl:   CGFloat = 20
    static let full: CGFloat = 999
}

// MARK: - Shadows

struct AppShadow {
    let color:  Color
    let radius: CGFloat
    let x:      CGFloat
    let y:      CGFloat
}

enum Shadows {
    static let card = AppShadow(
        color: Color.black.opacity(0.07),
        radius: 8, x: 0, y: 2
    )
    static let modal = AppShadow(
        color: Color.black.opacity(0.12),
        radius: 20, x: 0, y: 8
    )
}

// MARK: - Shadow View Modifier

extension View {
    func appShadow(_ shadow: AppShadow) -> some View {
        self.shadow(
            color:  shadow.color,
            radius: shadow.radius,
            x:      shadow.x,
            y:      shadow.y
        )
    }
}
