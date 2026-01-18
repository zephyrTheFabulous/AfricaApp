  //
  //  InsetMapView.swift
  //  AfricaApp
  //
  //  Created by Anthony on 2/12/25.
  //

import SwiftUI
import MapKit

struct InsetMapView: View {
  @State private var cameraPosition = MapCameraPosition.region(
    MKCoordinateRegion(
      center: CLLocationCoordinate2D(
        latitude: 6.600286,
        longitude: 16.4377599
      ),
      span: MKCoordinateSpan( // zoom level
        latitudeDelta: 60.0,
        longitudeDelta: 60.0)
    )
  )

  var body: some View {
    Map(position: $cameraPosition)
      .overlay(alignment: .topTrailing) {
        NavigationLink(destination: MapView()) {
          HStack {
            Image(systemName: "mappin.circle")
              .foregroundStyle(.white)
              .imageScale(.large)
            Text("Locations")
              .foregroundStyle(.accent)
              .fontWeight(.bold)
          } //: HS
          .padding(.vertical, 10)
          .padding(.horizontal, 14)
          .background(
            Color.black
              .opacity(0.4)
              .clipShape(.rect(cornerRadius: 8))
          )
        } //: NAV
        .padding(12)
      } //: OVERLAY
      .frame(height: 256)
      .clipShape(.rect(cornerRadius: 12))
  }
}

#Preview {
  InsetMapView()
}
