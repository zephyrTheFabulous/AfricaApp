//
//  GalleryView.swift
//  AfricaApp
//
//  Created by Anthony on 19/9/25.
//

import SwiftUI

struct GalleryView: View {
    var body: some View {

      ScrollView (.vertical) {
          Text("Gallery")
        } //: SCROLL
      .frame(maxWidth: .infinity, maxHeight: .infinity)
      .background(MotionAnimationView())
    }
}

#Preview {
    GalleryView()
}
