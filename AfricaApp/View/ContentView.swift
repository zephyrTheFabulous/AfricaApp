//
//  ContentView.swift
//  AfricaApp
//
//  Created by Anthony on 19/9/25.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
      NavigationStack {
        List {
          CoverImageView()
            .frame(height: 300)
            .listRowInsets(EdgeInsets(.zero))
        } //: LIST
      .navigationTitle("Africa")
      .navigationBarTitleDisplayMode(.large)
      } //: NAV
    }
}

#Preview {
    ContentView()
}
