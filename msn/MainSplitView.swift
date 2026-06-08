//
//  MainSplitView.swift
//  msn
//
//  Created by Luan Lima on 05/06/26.
//

import SwiftUI

struct MainSplitView: View {
  @State private var sidebarViewModel = SidebarViewModel()
  @State private var isActivityViewPresented: Bool = false

  var body: some View {
    HStack(spacing: 0) {
      SidebarView(viewModel: sidebarViewModel)
        .frame(width: 280)  // Tamanho fixo e elegante para o mensageiro
        .background(Color.white.opacity(0.25))

      Divider()
        .opacity(0.15)

      if let selectedContact = sidebarViewModel.selectedContact {
        ChatAreaView(contact: selectedContact, isRightPanelOpen: $isActivityViewPresented)
          .id(selectedContact.id)
      } else {
        // Tela vazia com fundo integrado
        VStack(spacing: 20) {
          Text("Select a contact to start chatting")
            .font(.system(size: 18))
            .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
      }

      if isActivityViewPresented {
        Divider()
          .opacity(0.1)

        VStack {
          Text("Activity & Winks")
            .font(.headline)
            .foregroundColor(.secondary)
        }
        .frame(width: 240)

        .background(.ultraThinMaterial)

      }
    }

    .background(
      ZStack {
        Color.msnBackgroundGradient

        Image("logo")
          .resizable()
          .aspectRatio(contentMode: .fit)
          .frame(width: 320, height: 320)
          .opacity(0.08)
      }
      .ignoresSafeArea()
    )
    .frame(minWidth: 900, minHeight: 600)
  }
}

#Preview {
  MainSplitView()
}
