//
//  AvatarView.swift
//  msn
//
//  Created by Luan Lima on 05/06/26.
//

import SwiftUI

struct AvatarView: View {
  let avatarName: String?
  let status: MSNStatus
  var size: CGFloat = 42

  var body: some View {
    ZStack(alignment: .bottomTrailing) {
      if let avatar = avatarName {
        Image(avatar)
          .resizable()
          .aspectRatio(contentMode: .fill)
          .frame(width: size, height: size)
          .clipShape(Circle())
      } else {
        Image(systemName: "person.crop.circle.fill")
          .resizable()
          .frame(width: size, height: size)
          .foregroundColor(.gray.opacity(0.6))
      }

      Circle()
        .fill(statusColor(status))
        .frame(width: size * 0.28, height: size * 0.28)
        .overlay(Circle().stroke(Color(nsColor: .windowBackgroundColor), lineWidth: size * 0.05))
        .offset(x: size * 0.05, y: size * 0.05)
    }

  }

  private func statusColor(_ status: MSNStatus) -> Color {
    switch status {
    case .available: return .green
    case .busy: return .red
    case .away: return .orange
    case .offline: return .gray
    }
  }
}

#Preview {
  HStack(spacing: 20) {
    AvatarView(avatarName: nil, status: .available, size: 42)
    AvatarView(avatarName: nil, status: .busy, size: 64)  // Perfil do topo
    AvatarView(avatarName: nil, status: .away, size: 32)  // Grid menor
  }
  .padding()
}
