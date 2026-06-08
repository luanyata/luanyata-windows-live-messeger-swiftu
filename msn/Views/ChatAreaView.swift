//
//  ChatAreaView.swift
//  msn
//
//  Created by Luan Lima on 05/06/26.
//

import SwiftUI

struct ChatAreaView: View {
  @State private var viewModel: ChatViewModel
  @Binding var isRightPanelOpen: Bool

  init(contact: MSNContact, isRightPanelOpen: Binding<Bool>) {
    self._viewModel = State(initialValue: ChatViewModel(contact: contact))
    self._isRightPanelOpen = isRightPanelOpen
  }

  var body: some View {
    VStack(spacing: 0) {

      // CABEÇALHO DO CHAT (Com o novo botão de toggle do painel)
      HStack(spacing: 12) {
        if let contact = viewModel.activeContact {
          AvatarView(avatarName: contact.avatarName, status: contact.status, size: 36)

          VStack(alignment: .leading, spacing: 2) {
            Text(contact.name)
              .font(.system(size: 16, weight: .medium))
            Text(contact.status.rawValue)
              .font(.system(size: 11))
              .foregroundColor(.secondary)
          }
        } else {
          AvatarView(avatarName: nil, status: .available, size: 36)
          Text("Alex")
            .font(.system(size: 16, weight: .medium))
        }

        Spacer()

        HStack(spacing: 18) {
          Button(action: {}) {
            Image(systemName: "video.fill")
              .font(.system(size: 14))
              .foregroundColor(.secondary)
          }
          .buttonStyle(.plain)

          Button(action: {}) {
            Image(systemName: "phone.fill")
              .font(.system(size: 14))
              .foregroundColor(.secondary)
          }
          .buttonStyle(.plain)

          // 🌟 Ícone de estado para recolher/exibir a terceira coluna
          Button(action: {
            withAnimation(.easeInOut(duration: 0.2)) {
              isRightPanelOpen.toggle()
            }
          }) {
            Image(systemName: isRightPanelOpen ? "sidebar.right" : "sidebar.left")
              .font(.system(size: 14))
              .foregroundColor(isRightPanelOpen ? .blue : .secondary)
          }
          .buttonStyle(.plain)
        }
      }
      .padding(.horizontal, 20)
      .padding(.top, 24)
      .padding(.bottom, 14)
      .background(.ultraThinMaterial)

      Divider().opacity(0.1)

      // HISTÓRICO DE MENSAGENS
      ScrollViewReader { proxy in
        ScrollView {
          LazyVStack(spacing: 12) {
            ForEach(viewModel.messages) { message in
              ChatMessageRowView(
                message: message,
                contactName: viewModel.activeContact?.name ?? "Alex",
                contactAvatar: viewModel.activeContact?.avatarName,
                contactStatus: viewModel.activeContact?.status ?? .available
              )
              .id(message.id)
            }
          }
          .padding(.vertical, 16)
          .padding(.horizontal, 16)
        }
        .scrollContentBackground(.hidden)  // Remove o fundo cinzento nativo da ScrollView
      }
      // 🌟 O CORRETOR DE LUZ: Traz a vivacidade do teu mockup de volta
      .background(
        ZStack {
          // Esta camada branca suave "salva" o gradiente no modo escuro do Mac
          Color.msnBackgroundGradient

        }
        .ignoresSafeArea()
      )

      // INPUT INFERIOR
      ChatInputFieldView(viewModel: viewModel)
    }
  }
}

#Preview {
  let mockContact = MSNContact(
    name: "Luanb",
    email: "Luan@live.com",
    status: .available,
    subTitle: "Listening to Bohemian Rhapsody - Queen"
  )

  ChatAreaView(contact: mockContact, isRightPanelOpen: .constant(false))
    .frame(width: 700, height: 550)
    .onAppear {
      UserDefaults.standard.set(true, forKey: "preview_mode")
    }
}
