//
//  VideoListView.swift
//  AfricaApp
//
//  Created by Anthony on 19/9/25.
//

import SwiftUI

struct VideoListView: View {
  @State var videos: [Video] = Bundle.main.decode("videos.json") // add State to shuffle the list

    var body: some View {
      NavigationStack {
        List(videos) { item in
          VideoListItemView(video: item)
          .padding(.vertical, 8)
        } //: LIST
        .listStyle(.inset)
        .navigationTitle("Videos")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
          ToolbarItem(placement: .topBarTrailing) {
            Button {
              videos.shuffle()
            } label: {
              Image(systemName: "arrow.2.squarepath")
            }
          }
        }
      } //: NAV
    }
}

#Preview {
    VideoListView()
}
