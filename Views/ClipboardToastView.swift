//
//  ClipboardToastView.swift
//  Gradient
//
//  Created by Abdullah on 11.08.25.
//

import SwiftUI

struct ClipboardToastView: View {
    let message: String
    
    var body: some View {
        Text(message)
            .padding()
            .background(Color.black.opacity(0.7))
            .foregroundColor(.white)
            .cornerRadius(10)
            .transition(.move(edge: .top).combined(with: .opacity))
            .zIndex(1)
    }
}
