//
//  MapAnnotationView.swift
//  AfricaApp
//
//  Created by Anthony on 1/2/26.
//

import SwiftUI

struct MapAnnotationView: View {
  var location: NationalParkLocation
  @State private var animation: Double = 0.0

    var body: some View {
      ZStack {
      Circle()
        .fill(.accent)
        .frame(width: 54)

        Circle()
          .stroke(Color.accent, lineWidth: 2)
          .frame(width: 52)
          .scaleEffect(1 + CGFloat(animation))
          .opacity(1 - animation)

        Image(location.image)
        .resizable()
        .scaledToFit()
        .frame(width: 48, height: 48, alignment: .center)
        .clipShape(Circle())
      }
      .onAppear { // animation trigger
        withAnimation(.easeOut(duration: 2).repeatForever(autoreverses: false)) {
          animation = 1
        }
      }

    }
}

#Preview {
  let locations: [NationalParkLocation] = Bundle.main.decode("locations.json")

  MapAnnotationView(location: locations[0])
}
