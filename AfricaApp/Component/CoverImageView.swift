//
//  CoverImageView.swift
//  AfricaApp
//
//  Created by Anthony on 19/9/25.
//

import SwiftUI

struct CoverImageView: View {
  // property containing decoded json
  let coverImages: [CoverImage] = Bundle.main.decode("covers.json")

    var body: some View {
      TabView {
        ForEach(coverImages) { item in
          Image(item.name)
            .resizable()
            .scaledToFill()
        }
      }
      .tabViewStyle(.page)
    }
}

#Preview(traits: .fixedLayout(width: 400, height: 300)) {
    CoverImageView()
}
