//
//  MotionAnimation.swift
//  AfricaApp
//
//  Created by Anthony on 2/2/26.
//

import SwiftUI

struct MotionAnimation: View {
  //MARK: - PROPERTIES
  @State private var randomCircle = Int.random(in: 12...60)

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
  // 4. RANDOM SPEED
  // 5. RANDOM DELAY

    var body: some View {
        GeometryReader { geo in
          ZStack {
            ForEach(0...randomCircle, id: \.self) { item in
              Circle()
                .foregroundStyle(.gray)
                .opacity(0.15)
                .frame(width: randomSize(), height: randomSize(), alignment: .center)
                .position(
                  x: randomCoordinate(max: geo.size.width),
                  y: randomCoordinate(max: geo.size.height)
                )
            } //: LOOP

            Text("Width: \(Int(geo.size.width)) Height: \(Int(geo.size.height))")
          } //: ZS
        } //: GEO
    }
}

#Preview {
    MotionAnimation()
}
