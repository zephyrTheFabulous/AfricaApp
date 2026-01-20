  //
  //  VideoModel.swift
  //  AfricaApp
  //
  //  Created by Anthony on 20/1/26.
  //

import Foundation

struct Video: Codable, Identifiable {
  let id: String
  let name: String
  let headline: String

  // Computed property to avoid string interpolation
  var thumbnail: String {
    "video-\(id)"
  }
}
