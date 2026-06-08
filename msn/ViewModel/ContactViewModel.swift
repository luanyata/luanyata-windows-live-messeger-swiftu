//
//  ContactViewModel.swift
//  msn
//
//  Created by Luan Lima on 05/06/26.
//

import Foundation
import Observation

@Observable
class ContactsViewModel {
  // Lista global de contatos mocados para alimentar nossa UI
  var favorites: [MSNContact] = []
  var friends: [MSNContact] = []

  init() {
    loadMockData()
  }

  private func loadMockData() {
    self.favorites = [
      MSNContact(
        name: "Alex",
        email: "alex@msn.com",
        status: .available,
        subTitle: "Online e roteando... 💻",
        avatarName: nil,
        isListeningTo: "Wannabe - Spice Girls",
        musicService: .spotify
      ),
      MSNContact(
        name: "Marcelo",
        email: "marcelo@live.com",
        status: .available,
        subTitle: "Codando em SwiftUI total",
        avatarName: nil,
        isListeningTo: "Bohemian Rhapsody - Queen",
        musicService: .appleMusic
      ),
      MSNContact(
        name: "Sarah",
        email: "sarah@hotmail.com",
        status: .away,
        subTitle: "Volto logo!",
        avatarName: nil,
        isListeningTo: nil,
        musicService: nil
      ),
    ]

    self.friends = [
      MSNContact(
        name: "David",
        email: "david@msn.com",
        status: .offline,
        subTitle: "offline da vida",
        avatarName: nil,
        isListeningTo: nil,
        musicService: nil
      ),
      MSNContact(
        name: "Jessica",
        email: "jess@live.com",
        status: .available,
        subTitle: "✨ Vivendo ✨",
        avatarName: nil,
        isListeningTo: nil,
        musicService: nil
      ),
    ]
  }
}
