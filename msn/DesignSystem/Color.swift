import SwiftUI

extension Color {
  // Azul Puro extraído direto da logo saturada
  static let msnBlue = Color(red: 0.10, green: 0.52, blue: 0.88)
  // Azul claro vítreo para criar o efeito gel
  static let msnBlueGloss = Color(red: 0.52, green: 0.82, blue: 0.98)

  // Verde Puro e vivo do bonequinho de trás
  static let msnGreen = Color(red: 0.32, green: 0.72, blue: 0.08)

  static let msnBackgroundGradient = LinearGradient(
    colors: [
      Color.msnBlue.opacity(0.45),
      Color.msnBlueGloss.opacity(0.35),
      Color.msnGreen.opacity(0.28),
    ],
    startPoint: .topLeading,
    endPoint: .bottomTrailing
  )
}
