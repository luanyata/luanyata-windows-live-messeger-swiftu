//
//  SidebarViewModel.swift
//  msn
//
//  Created by Luan Lima on 05/06/26.
//

import Foundation
import Observation

@Observable
class SidebarViewModel {
  var searchText: String = ""
  var selectedTab: String = "Chats"

  private var contactViewModel: ContactsViewModel

  var selectedContact: MSNContact?

  init(contactsViewModel: ContactsViewModel = ContactsViewModel()) {
    self.contactViewModel = contactsViewModel
  }

  var filteredFavorites: [MSNContact] {
    if searchText.isEmpty {
      return contactViewModel.favorites
    } else {
      return contactViewModel.favorites.filter {
        $0.name.localizedCaseInsensitiveContains(searchText)
      }
    }
  }

  var filteredFriends: [MSNContact] {
    if searchText.isEmpty {
      return contactViewModel.friends
    } else {
      return contactViewModel.friends.filter {
        $0.name.localizedCaseInsensitiveContains(searchText)
      }
    }
  }

  func selectContact(_ contact: MSNContact) {
    self.selectedContact = contact
    print("open conversation with \(contact.name)")
  }
}
