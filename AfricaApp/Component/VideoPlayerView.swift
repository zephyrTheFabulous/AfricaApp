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
      VideoPlayer(player: playVideo(fileName: videoSelected, fileFormat: "mp4"))
    }
}

#Preview {
  let videos: [Video] = Bundle.main.decode("videos.json")

  VideoPlayerView(videoSelected: "lion", videoTitle: "Lion")
}
