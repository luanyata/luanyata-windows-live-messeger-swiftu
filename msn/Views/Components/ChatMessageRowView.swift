//
//  ChatMessageRowView.swift
//  msn
//
//  Created by Luan Lima on 05/06/26.
//

import SwiftUI

struct ChatMessageRowView: View {
  let message: MSNMessage
  let contactName: String
  let contactAvatar: String?
  let contactStatus: MSNStatus

  var body: some View {
    if message.isNudge == true {
      HStack {
        Spacer()
        HStack(spacing: 8) {
          Image(systemName: "hand.wave.fill")
            .font(.system(size: 14))
            .foregroundColor(.orange)
          Text(message.text)
            .font(.system(size: 13, weight: .semibold))
            .foregroundColor(.orange)
        }
        .padding(.vertical, 8)
        .padding(.horizontal, 16)
        .background(Color.orange.opacity(0.12))
        .cornerRadius(8)
        .overlay(
          RoundedRectangle(cornerRadius: 8)
            .stroke(Color.orange.opacity(0.3), lineWidth: 1)
        )
        Spacer()
      }
      .padding(.vertical, 6)
    } else {
      HStack(alignment: .bottom, spacing: 8) {
        if !message.isCurrentUser {
          AvatarView(avatarName: contactAvatar, status: contactStatus, size: 32)
        } else {
          Spacer()
        }

        // Ajustamos o spacing interno da VStack para o texto não colar no balão
        VStack(alignment: message.isCurrentUser ? .trailing : .leading, spacing: 4) {

          // 🌟 EXCLUSIVO DO AMIGO: Exibe o nome do remetente flutuando acima da mensagem
          if !message.isCurrentUser {
            Text(contactName)
              .font(.system(size: 11, weight: .regular))
              .foregroundColor(.secondary.opacity(0.8))
              .padding(.leading, 4)
          }

          if let imagePath = message.imagePath, let nsImage = NSImage(contentsOfFile: imagePath) {
            Image(nsImage: nsImage)
              .resizable()
              .aspectRatio(contentMode: .fill)
              .frame(width: 180, height: 180)
              .clipShape(RoundedRectangle(cornerRadius: 16))
              .shadow(radius: 2)
          } else if let imageName = message.imageName {
            Image(imageName)
              .resizable()
              .aspectRatio(contentMode: .fill)
              .frame(width: 180, height: 180)
              .clipShape(RoundedRectangle(cornerRadius: 16))
              .shadow(radius: 2)
          } else {
            ChatBubbleView(isCurrentUser: message.isCurrentUser) {
              Text(message.text)
            }
          }
        }

        if message.isCurrentUser {
          AvatarView(avatarName: nil, status: .available, size: 32)
        } else {
          Spacer()
        }

      }
      .padding(.horizontal, 4)
      .padding(.vertical, 4)
    }
  }
}

// --- Previews continuam os mesmos ---
#Preview("Mensagem do Amigo (Texto)") {
  ChatMessageRowView(
    message: MSNMessage(
      text: "That looks amazing! Still busy with work, but this is cool.", isCurrentUser: false,
      timestamp: Date()),
    contactName: "Alex",
    contactAvatar: nil,
    contactStatus: .available
  )
  .frame(width: 400)
}

#Preview("Mensagem do Usuário (Texto)") {
  ChatMessageRowView(
    message: MSNMessage(
      text: "Valeu Marcelo! SwiftUI é sensacional.", isCurrentUser: true, timestamp: Date()),
    contactName: "Alex",
    contactAvatar: nil,
    contactStatus: .available
  )
  .frame(width: 400)
}

#Preview("Mensagem com Imagem") {
  ChatMessageRowView(
    message: MSNMessage(
      text: "", isCurrentUser: false, timestamp: Date(), imageName: "Photo_Beach"),
    contactName: "Alex",
    contactAvatar: nil,
    contactStatus: .available
  )
  .frame(width: 400)
}
