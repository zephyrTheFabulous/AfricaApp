  //
  //  ContentView.swift
  //  AfricaApp
  //
  //  Created by Anthony on 19/9/25.
  //

import SwiftUI

struct ContentView: View {
  let animals: [Animal] = Bundle.main.decode("animals.json") // for list iteration through json array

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
    } //: NAV
  }
}

#Preview {
  ContentView()
}
