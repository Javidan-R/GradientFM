//
//  GradientGeneratorService.swift
//  Gradient
//
//  Created by Abdullah on 11.08.25.
//

import SwiftUI

final class GradientGeneratorService {
    func generatePalettes(limit: Int, prompt: String) -> [Palette] {
        // Dummy random palette generator
        var palettes: [Palette] = []
        for i in 1...limit {
            let colors = (1...3).map { _ in
                String(format: "#%06X", Int.random(in: 0...0xFFFFFF))
            }
            palettes.append(Palette(name: "\(prompt) \(i)", colors: colors))
        }
        return palettes
    }
}
