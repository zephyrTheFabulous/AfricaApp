//
//  AnimalGridItemView.swift
//  AfricaApp
//
//  Created by Anthony on 4/2/26.
//

import SwiftUI

struct AnimalGridItemView: View {
  let animal: Animal

    var body: some View {
      Image(animal.image)
        .resizable()
        .scaledToFit()
      .clipShape(.rect(cornerRadius: 12))
    }
}

#Preview {
  let animals: [Animal] = Bundle.main.decode("animals.json")

  AnimalGridItemView(animal: animals[0])
}
