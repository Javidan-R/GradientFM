//
//  PaletteCircleView.swift
//  Gradient
//
//  Created by Abdullah on 11.08.25.
//

import SwiftUI
struct PaletteCircleView: View {
    let palette: Palette
    let onTap: () -> Void
    let onFavoriteToggle: () -> Void
    
    var body: some View {
        VStack(spacing: 6) {
            ZStack(alignment: .topTrailing) {
                LinearGradient(colors: palette.swiftUIColors, startPoint: .top, endPoint: .bottom)
                    .clipShape(Circle())
                    .frame(width: 100, height: 100)
                    .shadow(radius: 5)
                    .onTapGesture {
                        onTap()
                    }
                Button(action: {
                    onFavoriteToggle()
                }) {
                    Image(systemName: palette.isFavorite ? "heart.fill" : "heart")
                        .foregroundColor(palette.isFavorite ? .red : .white)
                        .padding(8)
                        .background(Color.black.opacity(0.5))
                        .clipShape(Circle())
                        .scaleEffect(palette.isFavorite ? 1.2 : 1)
                        .animation(.spring(), value: palette.isFavorite)
                }
                .buttonStyle(.plain)
                .padding(5)
            }
            Text(palette.name)
                .font(.caption)
                .foregroundColor(.white)
        }
    }
}
