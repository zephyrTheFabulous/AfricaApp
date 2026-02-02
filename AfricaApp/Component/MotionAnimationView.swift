//
//  MotionAnimation.swift
//  AfricaApp
//
//  Created by Anthony on 2/2/26.
//

import SwiftUI

struct MotionAnimationView: View {
  //MARK: - PROPERTIES
  @State private var randomCircle = Int.random(in: 12...60)
  @State private var isAnimating = false

  //MARK: - FUNCTIONS
  // 1. RANDOM COORDINATE
  func randomCoordinate(max: CGFloat) -> CGFloat {
    return CGFloat.random(in: 0...max) // max needed so circle doesn't go beyond the border of the screen
  }

  // 2. RANDOM SIZE
  func randomSize() -> CGFloat {
    CGFloat.random(in: 10...300)
  }
  // 3. RANDOM SCALE
  func randomScale() -> CGFloat {
    CGFloat.random(in: 0.1...2.0)
  }
  // 4. RANDOM SPEED
  func randomSpeed() -> Double {
    Double.random(in: 0.025...1.0)
  }
  // 5. RANDOM DELAY
  func randomDelay() -> Double {
    Double.random(in: 0...2)
  }

    var body: some View {
        GeometryReader { geo in
          ZStack {
            ForEach(0...randomCircle, id: \.self) { item in
              Circle()
                .foregroundStyle(.gray)
                .opacity(0.15)
                .frame(width: randomSize(), height: randomSize(), alignment: .center)
                .scaleEffect(isAnimating ? randomScale() : 1)
                .position(
                  x: randomCoordinate(max: geo.size.width),
                  y: randomCoordinate(max: geo.size.height)
                )
                .onAppear {
                  withAnimation(.interpolatingSpring(stiffness: 0.5, damping: 0.5)
                    .repeatForever()
                    .speed(randomSpeed())
                    .delay(randomDelay())) {
                      isAnimating = true
                  }
                }
            } //: LOOP
//            Text("Width: \(Int(geo.size.width)) Height: \(Int(geo.size.height))")
          } //: ZS
          .drawingGroup()
        } //: GEO
    }
}

#Preview {
    MotionAnimationView()
}
