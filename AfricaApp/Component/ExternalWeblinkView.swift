//
//  ExternalWeblinkView.swift
//  AfricaApp
//
//  Created by Anthony on 19/1/26.
//

import SwiftUI

struct ExternalWeblinkView: View {
  let animal: Animal
  
    var body: some View {
        GroupBox {
          HStack {
            Image(systemName: "globe")
            Text("Wikipedia")
            Spacer()

            Group {
              Link(animal.name, destination: (URL(string: animal.link) ?? URL(string: "https://wikipedia.org"))!)

              Image(systemName: "arrow.up.right.square")
            }
            .foregroundStyle(.accent)
          } //: HS
        } //: BOX
    }
}

#Preview(traits: .sizeThatFitsLayout) {
  let animals: [Animal] = Bundle.main.decode("animals.json")

  ExternalWeblinkView(animal: animals[0])
    .padding()
}
