//
//  Palette.swift
//  Gradient
//
//  Created by Abdullah on 11.08.25.
//

import SwiftUI
struct Palette: Identifiable, Equatable {
    var id: UUID = UUID()
    var name: String
    var colors: [String]
    var isFavorite: Bool = false

    var swiftUIColors: [Color] {
        colors.compactMap { Color(hex: $0) }
    }
}
