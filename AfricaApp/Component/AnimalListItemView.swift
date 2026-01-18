  //
  //  AnimalListItemView.swift
  //  AfricaApp
  //
  //  Created by Anthony on 22/11/25.
  //

import SwiftUI

struct AnimalListItemView: View {
  let animal: Animal

  var body: some View {
    HStack (alignment: .center, spacing: 16)  {
      Image(animal.image)
        .resizable()
        .scaledToFill()
        .frame(width: 90, height: 90)
        .clipShape(.rect(cornerRadius: 12))

      VStack (alignment: .leading, spacing: 8) {
        Text(animal.name)
          .font(.title2)
          .fontWeight(.heavy)
          .foregroundStyle(.accent)

        Text(animal.headline)
          .font(.footnote)
          .multilineTextAlignment(.leading)
          .lineLimit(2)
          .padding(.trailing, 8)
      }
    }
  }
}

#Preview(traits: .sizeThatFitsLayout) {
  let animals: [Animal] = Bundle.main.decode("animals.json")
    // just for preview

  AnimalListItemView(animal: animals[0])
  .padding()
}
