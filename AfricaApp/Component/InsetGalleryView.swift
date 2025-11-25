//
//  InsetGalleryView.swift
//  AfricaApp
//
//  Created by Anthony on 26/11/25.
//

import SwiftUI

struct InsetGalleryView: View {
  let animal: Animal

    var body: some View {
      ScrollView(.horizontal) {
        HStack (alignment: .center, spacing: 15) {
          ForEach(animal.gallery, id: \.self) { item in
            Image(item)
              .resizable()
              .scaledToFit()
              .frame(height: 200)
            .clipShape(.rect(cornerRadius: 12))
          } //: HS
          }
      }
    }
}

#Preview {
  let animals: [Animal] = Bundle.main.decode("animals.json")

  InsetGalleryView(animal: animals[0])
}
