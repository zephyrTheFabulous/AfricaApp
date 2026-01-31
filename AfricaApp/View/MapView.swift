  //
  //  MapView.swift
  //  AfricaApp
  //
  //  Created by Anthony on 19/9/25.
  //

import SwiftUI
import MapKit

struct MapView: View {
    //deprecated code
  @State private var regionDeprecated: MKCoordinateRegion = {
    var mapCoordinates = CLLocationCoordinate2D(latitude: 6.600286, longitude: 16.4377599) // coordinates
    var mapZoomLevel = MKCoordinateSpan(latitudeDelta: 70.0, longitudeDelta: 70.0) // zoom level
    var mapRegion = MKCoordinateRegion(center: mapCoordinates, span: mapZoomLevel) // combination of coordinates and zoom

    return mapRegion
  }()

    // Updated code. Same as in InsetMapView basically
  @State private var region: MapCameraPosition = {
    var mapCoordinates = CLLocationCoordinate2D(latitude: 6.600286, longitude: 16.4377599) // coordinates
    var mapZoomLevel = MKCoordinateSpan(latitudeDelta: 70.0, longitudeDelta: 70.0) // zoom level
    var mapRegion = MKCoordinateRegion(center: mapCoordinates, span: mapZoomLevel) // combination of coordinates and zoom

    return MapCameraPosition.region(mapRegion)
  }()

  let locations: [NationalParkLocation] = Bundle.main.decode("locations.json")

    //MARK: - BODY
  var body: some View {
      // 1.Basic Map with no annotations
      //      Map(coordinateRegion: $regionDeprecated) // deprecated, but still works

      //      Map(position: $region) // updated code

      // 2.Advanced Map with annotations. Deprecated code.
//    Map(coordinateRegion: $regionDeprecated, annotationItems: locations, annotationContent: { item in

        // (A) PIN: OLD STYLE (always static)
        //                          MapPin(coordinate: item.location, tint: .accent)

        // (B) MARKER: NEW STYLE (always static)
        //        MapMarker(coordinate: item.location, tint: .accent)

        //  (C) CUSTOM BASIC ANNOTATIONS (could be interactive)
//      MapAnnotation(coordinate: item.location) {
//        Image("logo")
//          .resizable()
//          .scaledToFit()
//          .frame(width: 32, height: 32)
//      } //: ANNOTATION

//    }) //: MAP

      // 2.Advanced Map with annotations. Updated code
            Map(position: $region) {
              ForEach(locations) { item in
                Annotation(item.name, coordinate: item.location) {
                  Image("logo")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 32, height: 32)
                }
              }
            }



  } //: BODY
}

#Preview {
  MapView()
}
