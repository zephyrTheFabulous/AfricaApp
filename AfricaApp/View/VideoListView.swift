//
//  VideoListView.swift
//  AfricaApp
//
//  Created by Anthony on 19/9/25.
//

import SwiftUI

struct VideoListView: View {
  var videos: [Video] = Bundle.main.decode("videos.json")

    var body: some View {
      NavigationStack {
        List(videos) { item in
          VideoListItemView(video: item)
        } //: LIST
      } //: NAV
    }
}

#Preview {
    VideoListView()
}
