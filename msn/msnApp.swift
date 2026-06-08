//
//  msnApp.swift
//  msn
//
//  Created by Luan Lima on 05/06/26.
//

import SwiftUI

@main
struct msnApp: App {
  // Estado global de sessão da aplicação
  @State private var isLoggedIn: Bool = false

  var body: some Scene {
    WindowGroup {
      if isLoggedIn {
        // Se estiver logado, abre as 3 colunas integradas
        MainSplitView()
          .transition(.asymmetric(insertion: .opacity, removal: .identity))
      } else {
        // Caso contrário, segura o usuário na tela de login
        LoginView(onLoginSuccess: {
          SoundManager.shared.playSound(named: "msn_online")
          withAnimation(.easeInOut(duration: 0.3)) {
            isLoggedIn = true
          }
        })
        .transition(.opacity)
        .frame(minWidth: 380, maxWidth: 380, minHeight: 500, maxHeight: 500)
      }
    }
    .windowStyle(.hiddenTitleBar)
    .windowResizability(isLoggedIn ? .automatic : .contentSize)
  }
}
