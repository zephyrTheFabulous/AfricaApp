//
//  VideoPlayer.swift
//  AfricaApp
//
//  Created by Anthony on 21/1/26.
//

import SwiftUI
import AVKit

struct VideoPlayerView: View {
  var videoSelected: String
  var videoTitle: String

    var body: some View {
      // was
//      VideoPlayer(player: AVPlayer(url: Bundle.main.url(forResource: "cheetah", withExtension: "mp4")!))

      // become(now autoplays)
      VStack {
        VideoPlayer(player: playVideo(fileName: videoSelected, fileFormat: "mp4")) {
//          Text(videoTitle)
        }
        .overlay (alignment: .topLeading)  {
          Image("logo")
            .resizable()
            .scaledToFit()
            .frame(width: 32, height: 32)
          .padding(.top, 6)
          .padding(.horizontal, 8)
        }
      }//:VS
      .tint(.accent)
      .navigationTitle(videoTitle)
      .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
  let videos: [Video] = Bundle.main.decode("videos.json")

  NavigationStack {
    VideoPlayerView(videoSelected: "lion", videoTitle: "Lion")
  }
}
