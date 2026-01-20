//
//  VideoPlayerHelper.swift
//  AfricaApp
//
//  Created by Anthony on 21/1/26.
//

import Foundation
import AVKit

// to play videos automatically
var videoPlayer: AVPlayer?

func playVideo(fileName: String, fileFormat: String) -> AVPlayer {
  if Bundle.main.url(forResource: fileName, withExtension: fileFormat) != nil {
    videoPlayer = AVPlayer(url: Bundle.main.url(forResource: fileName, withExtension: fileFormat)!)
    videoPlayer?.play()
  }
  return videoPlayer!
}
