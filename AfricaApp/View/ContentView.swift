  //
  //  ContentView.swift
  //  AfricaApp
  //
  //  Created by Anthony on 19/9/25.
  //

import SwiftUI

struct ContentView: View {
  let animals: [Animal] = Bundle.main.decode("animals.json") // for list iteration through json array
  let haptics = UIImpactFeedbackGenerator(style: .medium)

  @State private var isGridViewActive = false

    // for basic grid layout
    //  let gridLayout: [GridItem] = Array(repeating: GridItem(.flexible()), count: 2)

    // complex grid layout
  @State private var gridLayout: [GridItem] = [GridItem(.flexible())]
  @State private var gridColumn: Int = 1
  @State private var toolbarIcon: String = "square.grid.2x2"

  //MARK: - FUNCTIONS
  func gridSwitch() {
    gridLayout = Array(repeating: .init(.flexible()), count: gridLayout.count % 3 + 1)
    gridColumn = gridLayout.count

    switch gridColumn { // to change icon
    case 1: toolbarIcon = "square.grid.2x2"
    case 2: toolbarIcon = "square.grid.3x2"
    case 3: toolbarIcon = "rectangle.grid.1x2"
    default: toolbarIcon = "square.grid.2x2"
    }
  }


  var body: some View {
    NavigationStack {
      Group { // for toolbar to be shared by list and grid
        if !isGridViewActive{
          List {
            CoverImageView()
              .frame(height: 300)
              .listRowInsets(EdgeInsets(.zero))

            ForEach(animals) { animal in
              NavigationLink(destination: AnimalDetailView(animal: animal)) {
                AnimalListItemView(animal: animal)
              }
            }
          } //: LIST
        } else {
          ScrollView {
            LazyVGrid (
              columns: gridLayout,
              alignment: .center,
              spacing: 10) {
                ForEach(animals) { animal in
                  NavigationLink(destination: AnimalDetailView(animal: animal)) {
                    AnimalGridItemView(animal: animal)
                  } //: LINK
                }
              } //: GRID
              .padding()

          } //: SCROLL
        } //: CONDITION
      } //: GROUP
      .navigationTitle("Africa")
      .navigationBarTitleDisplayMode(.large)
      .toolbar {
        ToolbarItem(placement: .topBarTrailing) {
          HStack(spacing: 16) {
              // LIST
            Button {
              isGridViewActive = false
              haptics.impactOccurred()
            } label: {
              Image(systemName: "square.fill.text.grid.1x2")
                .font(.title2)
                .foregroundStyle(isGridViewActive ? .primary : Color.accent)
            }

              // GRID
            Button {
              isGridViewActive = true
              haptics.impactOccurred()
              gridSwitch() // layout changing function
            } label: {
              Image(systemName: toolbarIcon)
                .font(.title2)
                .foregroundStyle(isGridViewActive ? Color.accent : .primary)
            }
          }
        }
      } //: TOOLBAR
    } //: NAV
  }
}

#Preview {
  ContentView()
}
