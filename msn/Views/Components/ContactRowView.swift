//
//  ContactRowView.swift
//  msn
//
//  Created by Luan Lima on 05/06/26.
//

import SwiftUI

struct ContactRowView: View {
  let contact: MSNContact

  var body: some View {
    HStack(spacing: 12) {
      AvatarView(avatarName: contact.avatarName, status: contact.status, size: 42)

      VStack(alignment: .leading, spacing: 2) {
        Text(contact.name)
          .font(.body)
          .fontWeight(.medium)
          .foregroundColor(.primary)

        Text(contact.subTitle)
          .font(.subheadline)
          .foregroundColor(.secondary)
          .lineLimit(1)

        if let music = contact.isListeningTo, let service = contact.musicService {
          HStack(spacing: 4) {
            Image(systemName: service.iconName)
              .font(.system(size: 10))
            Text("Listening to \(music)")
              .lineLimit(1)
          }
          .font(.caption2)
          .foregroundColor(service.brandColor)
          .padding(.top, 2)
        }
      }
      Spacer()
    }
    .padding(.vertical, 6)
    .padding(.horizontal, 8)
    .contentShape(Rectangle())
  }
}

#Preview("Contato Disponível com Música") {
  let mockContact = MSNContact(
    name: "Marcelo",
    email: "marcelo@msn.com",
    status: .available,
    subTitle: "Listening to Bohemian Rhapsody - Queen",
    avatarName: nil,
    isListeningTo: "Bohemian Rhapsody - Queen",
    musicService: .appleMusic
  )
  ContactRowView(contact: mockContact)
    .frame(width: 250)
    .padding()
}

#Preview("Contato Ocupado") {
  let mockContact = MSNContact(
    name: "Sarah",
    email: "sarah@live.com",
    status: .busy,
    subTitle: "away",
    avatarName: nil,
    isListeningTo: nil,
    musicService: nil
  )
  ContactRowView(contact: mockContact)
    .frame(width: 250)
    .padding()
}
