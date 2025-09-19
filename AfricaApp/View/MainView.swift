//
//  MainView.swift
//  AfricaApp
//
//  Created by Anthony on 19/9/25.
//

import SwiftUI

struct MainView: View {
    var body: some View {
      TabView {
        Tab {
          ContentView()
        } label: {
          Label("Browse", systemImage: "square.grid.2x2")
        }
        Tab {
          VideoListView()
        } label: {
          Label("Watch", systemImage: "play.rectangle")
        }
        Tab {
          MapView()
        } label: {
          Label("Locations", systemImage: "map")
        }
        Tab {
          GalleryView()
        } label: {
          Label("Gallery", systemImage: "photo")
        }

      }
    }
}

#Preview {
    MainView()
}
