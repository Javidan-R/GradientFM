import SwiftUI
import UIKit
internal import Combine

@MainActor
final class GradientViewModel: ObservableObject {
    @Published var generationLimit: Int = 5
    @Published var userPrompt: String = ""
    @Published var palettes: [Palette] = []
    @Published var isGenerating: Bool = false
    @Published var toastMessage: String? = nil
    @Published var backgroundGradient: LinearGradient = LinearGradient(
        colors: [Theme.background, Theme.primary],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )
    
    @Published var sharingPalette: Palette? = nil
    
    private let service: GradientGeneratorService = GradientGeneratorService()
    
    // MARK: - Generate Palettes
    func generatePalettes() {
        guard !userPrompt.isEmpty else { return }
        isGenerating = true
        
        // Dummy delay to simulate async
        DispatchQueue.global().asyncAfter(deadline: .now() + 1.0) {
            let generated = self.service.generatePalettes(limit: self.generationLimit, prompt: self.userPrompt)
            DispatchQueue.main.async {
                withAnimation(.spring()) {
                    self.palettes = generated
                }
                self.isGenerating = false
            }
        }
    }
    
    // MARK: - Select Palette (copy + background + toast + haptic)
    func selectPalette(_ palette: Palette) {
        // Haptic feedback
        let generator = UIImpactFeedbackGenerator(style: .medium)
        generator.impactOccurred()
        
        // Copy hex codes to clipboard
        UIPasteboard.general.string = palette.colors.joined(separator: ", ")
        
        // Toast message
        toastMessage = "Copied: \(palette.colors.joined(separator: ", "))"
        
        // Animate background gradient change
        withAnimation(.easeInOut(duration: 0.5)) {
            backgroundGradient = LinearGradient(gradient: Gradient(colors: palette.swiftUIColors),
                                                startPoint: .topLeading,
                                                endPoint: .bottomTrailing)
        }
        
        // Remove toast after 2 sec
        DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
            withAnimation {
                self.toastMessage = nil
            }
        }
    }
    
    // MARK: - Toggle favorite
    func toggleFavorite(_ palette: Palette) {
        if let index = palettes.firstIndex(where: { $0.id == palette.id }) {
            palettes[index].isFavorite.toggle()
        }
    }
    
    // MARK: - Delete palette
    func deletePalette(_ palette: Palette) {
        if let index = palettes.firstIndex(where: { $0.id == palette.id }) {
            withAnimation {
                palettes.remove(at: index)
            }
            toastMessage = "Deleted: \(palette.name)"
            DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                withAnimation {
                    self.toastMessage = nil
                }
            }
        }
    }
    
    // MARK: - Share palette
    func sharePalette(_ palette: Palette) {
        sharingPalette = palette
    }
    
    // MARK: - Stop generation (dummy)
    func stopGeneration() {
        isGenerating = false
        toastMessage = "Generation stopped"
        DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
            withAnimation {
                self.toastMessage = nil
            }
        }
    }
}
