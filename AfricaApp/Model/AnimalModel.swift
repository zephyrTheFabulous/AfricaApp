  //
  //  AnimalModel.swift
  //  AfricaApp
  //
  //  Created by Anthony on 22/11/25.
  //

import Foundation

struct Animal: Codable, Identifiable {
  let id: String
  let name: String
  let headline: String
  let description: String
  let link: String
  let image: String
  let gallery: [String]
  let fact: [String]
}
