  //
  //  AnimalDetailView.swift
  //  AfricaApp
  //
  //  Created by Anthony on 26/11/25.
  //

import SwiftUI

struct AnimalDetailView: View {
  let animal: Animal

  var body: some View {
    ScrollView(.vertical) {
      VStack (alignment: .center, spacing: 20) {
        Text("Hello, World!")
        // HERO IMAGE
        Image(animal.image)
          .resizable()
          .scaledToFit()

        // TITLE

        // HEADLINE

        // GALLERY

        // FACTS

        // DESCRIPTION

        // MAP

        // LINK
      }
      .navigationTitle("Learn about \(animal.name)")
      .navigationBarTitleDisplayMode(.inline)
    }
  }
}

#Preview {
  let animals: [Animal] = Bundle.main.decode("animals.json")

  NavigationStack {
    AnimalDetailView(animal: animals[0])
  }
}
