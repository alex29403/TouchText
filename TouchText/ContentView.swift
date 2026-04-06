//
//  ContentView.swift
//  TouchText
//
//  Created by Alex on 28.03.26.
//

import SwiftUI

struct ContentView: View {
    @State private var animateIcon = false
    @FocusState private var textFieldFocused: Bool
    
    @ObservedObject var model: TouchBarTextModel
    
    var body: some View {
        VStack {
                Text("Welcome to")
                Text("TouchText")
                    .font(.system(size: 40, weight: .bold))
                Spacer()
                    .frame(height: 3)
                Image(systemName: "paintpalette")
                    .font(.system(size: 60))
                    .symbolRenderingMode(.multicolor)
                    .symbolEffect(.bounce, value:animateIcon)
                Spacer()
                    .frame(height: 14)
            VStack {
                HStack {
                    Text("Text:")
                    TextField("Hello World!", text: $model.text)
                        .focused($textFieldFocused)
                        .onSubmit {
                            textFieldFocused = false
                        }
                }
                HStack {
                    Text("Options:")
                    Spacer()
                    HStack {
                        Button {
                            model.bold.toggle()
                        } label: {
                            Text("B")
                                .font(.system(size: 12, weight: model.bold ? .bold : .regular))
                        }
                        ColorPicker("", selection: $model.color)
                            .labelsHidden()
                    }
                }
            }
            .frame(width: 260)
        }
        .frame(minWidth: 400, minHeight: 240, alignment: .center)
        
        .onAppear() {
            animateIcon.toggle()
        }
    }
}
