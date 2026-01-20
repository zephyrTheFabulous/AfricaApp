//
//  VideoListItem.swift
//  AfricaApp
//
//  Created by Anthony on 20/1/26.
//

import SwiftUI

struct VideoListItemView: View {
  let video: Video

    var body: some View {
      HStack(alignment: .center, spacing: 10)  {
        ZStack {
          Image(video.thumbnail)
            .resizable()
            .scaledToFit()
            .frame(height: 80)
            .clipShape(.rect(cornerRadius: 9))

          Image(systemName: "play.circle")
            .resizable()
            .scaledToFit()
            .frame(height: 32)
            .shadow(radius: 4)
        } //: ZS

        VStack(alignment: .leading, spacing: 10) {
          Text(video.name)
            .font(.title2)
            .fontWeight(.heavy)
            .foregroundStyle(.accent)
          Text(video.headline)
            .font(.footnote)
            .multilineTextAlignment(.leading)
            .lineLimit(2)
        }//: VS
      } //: HS
    }
}

#Preview {
  let videos: [Video] = Bundle.main.decode("videos.json")

  VideoListItemView(video: videos[0])
}
