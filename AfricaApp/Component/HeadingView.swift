//
//  HeadingView.swift
//  AfricaApp
//
//  Created by Anthony on 26/11/25.
//

import SwiftUI

// used in AnimalDetailView
struct HeadingView: View {
  var headingImage: String
  var headingText: String

    var body: some View {
      HStack {
        Image(systemName: headingImage)
          .foregroundStyle(.accent)
          .imageScale(.large)

        Text(headingText)
          .font(.title3)
          .fontWeight(.bold)
      }
      .padding(.vertical, 16)
    }
}

#Preview(traits: .sizeThatFitsLayout) {
  HeadingView(headingImage: "photo.on.rectangle.angled", headingText: "Wilderness in Pictures")
    .padding()
}
