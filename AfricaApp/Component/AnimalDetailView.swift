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
        Text(animal.name.uppercased())
          .font(.largeTitle)
          .fontWeight(.heavy)
          .multilineTextAlignment(.center)
          .padding(.vertical, 8)
          .foregroundStyle(.primary)
          .background(
            Color.accentColor
              .frame(height: 6)
              .offset(y: 24)
          )

        // HEADLINE
        Text(animal.headline)
          .font(.headline)
          .multilineTextAlignment(.leading)
          .foregroundStyle(.accent)
          .padding(.horizontal, 16)

        // GALLERY
        Group {
          HeadingView(headingImage: "photo.on.rectangle.angled", headingText: "Wilderness in Pictures")

          InsetGalleryView(animal: animal)
        }
        .padding(.horizontal, 16)

        // FACTS
        Group {
          HeadingView(headingImage: "questionmark.circle", headingText: "Did you know?")
          InsetFactView(animal: animal)
        }
        .padding(.horizontal, 16)

        // DESCRIPTION
        Group {
          HeadingView(headingImage: "info.circle", headingText: "All about \(animal.name)")
          Text(animal.description)
            .multilineTextAlignment(.leading)
            .layoutPriority(1)
        }
        .padding(.horizontal, 16)

        // MAP
        Group {
          HeadingView(headingImage: "map", headingText: "National Parks")
          InsetMapView()
        }
        .padding(.horizontal, 16)

        // LINK
        Group {
          HeadingView(headingImage: "books.vertical", headingText: "Learn More")

          ExternalWeblinkView(animal: animal)
        }
        .padding(.horizontal, 16)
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
