//
//  ContentView.swift
//  ThreeLightExtraCreditProject-HIGBEE
//
//  Created by Olive Higbee on 9/9/25.
//

import SwiftUI

struct ContentView: View {
    // Current color state
    @State private var lightColor: Color = .white
    @State private var isOn: Bool = true
    
    var body: some View {
        GeometryReader { geo in
            Rectangle()
                .fill(isOn ? lightColor : .black) // ON = current color, OFF = black
                .ignoresSafeArea()
                .contentShape(Rectangle()) // Makes whole screen tappable
                .onTapGesture { location in
                    // Get tap location
                    let height = geo.size.height
                    let y = location.y
                    
                    if y < height / 3 { // Top zone
                        toggleLight(.yellow, current: .yellow)
                    } else if y < 2 * height / 3 { // Middle zone
                        toggleLight(.white, current: .white)
                    } else { // Bottom zone
                        toggleLight(.green, current: .green)
                    }
                }
        }
    }
    
    private func toggleLight(_ color: Color, current: Color) {
        if lightColor == current {
            isOn.toggle() // Toggle ON/OFF if already that color
        } else {
            lightColor = color
            isOn = true // Turn ON with new color
        }
    }
}

#Preview {
    ContentView()
}
