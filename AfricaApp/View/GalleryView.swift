  //
  //  GalleryView.swift
  //  AfricaApp
  //
  //  Created by Anthony on 19/9/25.
  //

import SwiftUI

struct GalleryView: View {
    //MARK: - PROPERTIES
  @State private var selectedAnimal: String = "lion"

  let animals: [Animal] = Bundle.main.decode("animals.json")
  let haptics = UIImpactFeedbackGenerator(style: .medium)

    // 1.SIMPLE GRID
    //  let gridLayout: [GridItem] = [
    //    GridItem(.flexible()),
    //    GridItem(.flexible()),
    //    GridItem(.flexible())
    //  ]

    // 2.EFICIENT GRID
    //  let gridLayout: [GridItem] = Array(repeating: GridItem(.flexible()), count: 3)

    // 3.DYNAMIC GRID
  @State private var gridLayout: [GridItem] = [GridItem(.flexible())]
  @State private var gridColumn: Double = 3.0

  func gridSwitch() {
    gridLayout = Array(repeating: .init(.flexible()), count: Int(gridColumn))
  }

    //MARK: - BODY
  var body: some View {
    ScrollView (.vertical) {
      VStack (alignment: .center, spacing: 30)  {
          //MARK: - IMAGE
        Image(selectedAnimal)
          .resizable()
          .scaledToFit()
          .clipShape(Circle())
          .overlay(
            Circle().stroke(.white, lineWidth: 8)
          )

          //MARK: - SLIDER
        Slider(value: $gridColumn, in: 2...4, step: 1)
          .padding(.horizontal, 16)
          .onChange(of: gridColumn) { _, _ in
            withAnimation {
              gridSwitch()
            }
          }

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
                .onTapGesture {
                  selectedAnimal = item.image
                  haptics.impactOccurred()
                }
            }
          } //: GRID
          .onAppear {
            gridSwitch()
          }
      } //: VS
      .padding(.horizontal, 10)
      .padding(.vertical, 50)
    } //: SCROLL
    .frame(maxWidth: .infinity, maxHeight: .infinity)
      //      .background(MotionAnimationView())
  }
}

#Preview {
  GalleryView()
}
