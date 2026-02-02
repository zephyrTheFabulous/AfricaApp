//
//  GalleryView.swift
//  AfricaApp
//
//  Created by Anthony on 19/9/25.
//

import SwiftUI

struct GalleryView: View {
  //MARK: - PROPERTIES
  let animals: [Animal] = Bundle.main.decode("animals.json")

  // SIMPLE GRID
  let gridLayout: [GridItem] = [
    GridItem(.flexible()),
    GridItem(.flexible()),
    GridItem(.flexible())
  ]

  //MARK: - BODY
    var body: some View {
      ScrollView (.vertical) {
        //MARK: - GRID
        LazyVGrid(
          columns: gridLayout,
          alignment: .center,
          spacing: 10) {
            ForEach(animals) { item in
              Image(item.image)
                .resizable()
                .scaledToFit()
              .clipShape(Circle())
              .overlay(
                Circle().stroke(.white, lineWidth: 1)
              )
            }

          }
        } //: SCROLL
      .frame(maxWidth: .infinity, maxHeight: .infinity)
//      .background(MotionAnimationView())
    }
}

#Preview {
    GalleryView()
}
