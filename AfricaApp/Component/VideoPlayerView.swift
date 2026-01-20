//
//  VideoPlayer.swift
//  AfricaApp
//
//  Created by Anthony on 21/1/26.
//

import SwiftUI
import AVKit

struct VideoPlayerView: View {
    var body: some View {
      VideoPlayer(player: AVPlayer(url: Bundle.main.url(forResource: "cheetah", withExtension: "mp4")!))
    }
}

#Preview {
    VideoPlayerView()
}
