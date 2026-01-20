//
//  VideoListView.swift
//  AfricaApp
//
//  Created by Anthony on 19/9/25.
//

import SwiftUI

struct VideoListView: View {
  @State var videos: [Video] = Bundle.main.decode("videos.json") // add State to shuffle the list
  let hapticImpact = UIImpactFeedbackGenerator(style: .medium)

    var body: some View {
      NavigationStack {
        List(videos) { item in
          NavigationLink(destination: VideoPlayerView(videoSelected: item.id, videoTitle: item.name)) {
            VideoListItemView(video: item)
              .padding(.vertical, 8)
          }
        } //: LIST
        .listStyle(.inset)
        .navigationTitle("Videos")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
          ToolbarItem(placement: .topBarTrailing) {
            Button {
              videos.shuffle()
              hapticImpact.impactOccurred()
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
