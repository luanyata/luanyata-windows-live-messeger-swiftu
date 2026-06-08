//
//  ChatBubbleView.swift
//  msn
//
//  Created by Luan Lima on 05/06/26.
//

import SwiftUI

struct ChatBubbleView<Content: View>: View {
  let isCurrentUser: Bool
  let content: Content

  init(isCurrentUser: Bool, @ViewBuilder content: () -> Content) {
    self.isCurrentUser = isCurrentUser
    self.content = content()
  }

  var body: some View {
    content
      .padding(.vertical, 8)
      .padding(.horizontal, 14)
      .background(isCurrentUser ? Color(nsColor: .systemGreen) : Color.white.opacity(0.85))
      .foregroundColor(isCurrentUser ? .white : .black)
      .clipShape(RoundedRectangle(cornerRadius: 14))
      .shadow(color: .black.opacity(0.05), radius: 1, x: 0, y: 1)
  }
}
