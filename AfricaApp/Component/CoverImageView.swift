//
//  CoverImageView.swift
//  AfricaApp
//
//  Created by Anthony on 19/9/25.
//

import SwiftUI

struct CoverImageView: View {
    var body: some View {
      TabView {
        ForEach(0..<5) { item in
          Image(.coverLion)
            .resizable()
            .scaledToFit()
        }
      }
      .tabViewStyle(.page)
    }
}

#Preview(traits: .fixedLayout(width: 400, height: 300)) {
    CoverImageView()
}
