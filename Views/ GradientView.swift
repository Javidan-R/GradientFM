import SwiftUI

struct GradientView: View {
    @StateObject private var viewModel = GradientViewModel()
    
    var body: some View {
        ZStack {
            viewModel.backgroundGradient
                .ignoresSafeArea()
            
            VStack(spacing: 20) {
                Text("Gradient Generator")
                    .font(.largeTitle.bold())
                    .foregroundColor(Theme.text)
                    .shadow(color: .black.opacity(0.7), radius: 5)
                
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 15) {
                        ForEach(viewModel.palettes) { palette in
                            PaletteCircleView(
                                palette: palette,
                                onTap: { viewModel.selectPalette(palette) },
                                onFavoriteToggle: { viewModel.toggleFavorite(palette) }
                            )
                            .contextMenu {
                                Button {
                                    viewModel.sharePalette(palette)
                                } label: {
                                    Label("Share Palette", systemImage: "square.and.arrow.up")
                                }
                                Button(role: .destructive) {
                                    viewModel.deletePalette(palette)
                                } label: {
                                    Label("Delete Palette", systemImage: "trash")
                                }
                            }
                        }
                    }
                    .padding(.horizontal)
                }
                .frame(height: 140)
                .refreshable {
                    viewModel.generatePalettes()
                }
                
                TextField("Enter gradient prompt", text: $viewModel.userPrompt)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .padding(.horizontal)
                    .disableWithOpacity(viewModel.isGenerating)
                
                Stepper("Number of Palettes: \(viewModel.generationLimit)", value: $viewModel.generationLimit, in: 1...20)
                    .padding(.horizontal)
                
                Button {
                    if viewModel.isGenerating {
                        viewModel.stopGeneration()
                    } else {
                        viewModel.generatePalettes()
                    }
                } label: {
                    Text(viewModel.isGenerating ? "Stop" : "Generate")
                        .fontWeight(.bold)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Theme.primary)
                        .foregroundColor(Theme.text)
                        .cornerRadius(12)
                        .padding(.horizontal)
                }
                .disableWithOpacity(viewModel.userPrompt.isEmpty)
            }
            
            if let toast = viewModel.toastMessage {
                VStack {
                    ClipboardToastView(message: toast)
                        .padding()
                    Spacer()
                }
                .transition(.move(edge: .top).combined(with: .opacity))
                .zIndex(10)
            }
        }
        .sheet(item: $viewModel.sharingPalette) { palette in
            ActivityView(activityItems: [palette.colors.joined(separator: ", ")])
        }
        .onAppear {
            if viewModel.palettes.isEmpty {
                viewModel.generatePalettes()
            }
        }
    }
}
