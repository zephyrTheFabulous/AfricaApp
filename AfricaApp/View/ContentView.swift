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


  var body: some View {
    NavigationStack {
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
            } label: {
              Image(systemName: "square.grid.2x2")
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
