//
//  Model.swift
//  msn
//
//  Created by Luan Lima on 05/06/26.
//

import Foundation
import SwiftUI

enum MSNStatus: String, CaseIterable, Codable {
  case available = "Disponivel"
  case busy = "Ocupado"
  case away = "Ausente"
  case offline = "Invisivel"
}

enum MusicService: String, Codable {
  case appleMusic = "Apple Music"
  case spotify = "Spotify"

  var iconName: String {
    switch self {
    case .appleMusic: return "apple.logo"
    case .spotify: return "dot.radiowaves.left.and.right"
    }
  }

  var brandColor: Color {
    switch self {
    case .appleMusic: return .red
    case .spotify: return .green
    }
  }
}

struct MSNContact: Identifiable, Hashable {
  let id = UUID()
  let name: String
  let email: String
  var status: MSNStatus
  var subTitle: String
  var avatarName: String?
  var isListeningTo: String?
  var musicService: MusicService?
}

struct MSNMessage: Identifiable, Hashable {
  let id = UUID()
  let text: String
  let isCurrentUser: Bool
  let timestamp: Date
  var imageName: String?
  var imagePath: String?
  var isNudge: Bool?
}
