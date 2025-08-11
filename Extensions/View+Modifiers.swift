//
//  View+Modifiers.swift
//  Gradient
//
//  Created by Abdullah on 11.08.25.
//

import SwiftUI

extension View {
    func disableWithOpacity(_ status: Bool) -> some View {
        self.disabled(status).opacity(status ? 0.4 : 1.0)
    }
}
