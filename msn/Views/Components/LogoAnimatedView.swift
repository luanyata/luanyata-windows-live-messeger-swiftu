//
//  LogoAnumatedView.swift
//  msn
//
//  Created by Luan Lima on 06/06/26.
//

import SwiftUI

struct LogoAnimatedView: View {
  let isLoading: Bool

  @State private var rotationDegrees: Double = 0.0

  var body: some View {
    VStack(spacing: 12) {
      Image("logo")
        .resizable()
        .aspectRatio(contentMode: .fit)
        .frame(width: 90, height: 90)
        .shadow(color: .black.opacity(0.1), radius: 4, x: 0, y: 2)
        .rotation3DEffect(
          .degrees(rotationDegrees),
          axis: (x: 0.0, y: 1.0, z: 0.0))

      Text("Windows Live Messenger")
        .font(.system(size: 20, weight: .light, design: .rounded))
        .foregroundColor(.primary)
    }
    .onChange(of: isLoading) { _, loadingNow in
      if loadingNow {
        withAnimation(.linear(duration: 1.5).repeatForever(autoreverses: false)) {
          rotationDegrees = 360.0
        }
      } else {
        withAnimation(.easeOut(duration: 0.2)) {
          rotationDegrees = 0.0
        }
      }
    }
  }
}
