//
//  ChoosenData.swift
//  TouchText
//
//  Created by Alex on 28.03.26.
//

import SwiftUI
import Combine

class TouchBarTextModel: ObservableObject {
    @Published var text: String = "Display your own text!"
    @Published var color: Color = Color.white
    @Published var bold: Bool = false
}
