//
//  LocationModel.swift
//  AfricaApp
//
//  Created by Anthony on 22/1/26.
//

import Foundation
import MapKit // need for var location

struct NationalParkLocation: Codable, Identifiable {
var id: String
var name: String
var image: String
var latitude: Double
var longitude: Double

  // comp.property comprising latitude and longitude in one property
  var location: CLLocationCoordinate2D {
    CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
  }
}
