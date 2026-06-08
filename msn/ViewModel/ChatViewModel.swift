//
//  ChatViewModel.swift
//  msn
//
//  Created by Luan Lima on 05/06/26.
//

import AppKit
import Foundation
import Observation

@Observable
class ChatViewModel {
  var messages: [MSNMessage] = []

  var activeContact: MSNContact?

  init(contact: MSNContact? = nil) {

    self.activeContact = contact
    loadMockMessages()
  }

  func sendMessage(text: String) {
    let newMessage = MSNMessage(text: text, isCurrentUser: true, timestamp: Date())

    messages.append(newMessage)

    DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
      self.simulateReply()
    }
  }

  func sendImage(path: String) {
    let newMessage = MSNMessage(text: "", isCurrentUser: true, timestamp: Date(), imagePath: path)

    messages.append(newMessage)

    DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
      self.simulateReply()
    }
  }

  func sendNudge() {
    let nudgeMessage = MSNMessage(
      text: "Você acabou de enviar um Chamar Atenção!",
      isCurrentUser: true,
      timestamp: Date(),
      isNudge: true
    )
    messages.append(nudgeMessage)
    triggerNudgeShake()

    // Simular resposta com outro Chamar Atenção após 2.5 segundos
    DispatchQueue.main.asyncAfter(deadline: .now() + 2.5) {
      let incomingNudge = MSNMessage(
        text: "\(self.activeContact?.name ?? "Marcelo") acabou de te enviar um Chamar Atenção!",
        isCurrentUser: false,
        timestamp: Date(),
        isNudge: true
      )
      self.messages.append(incomingNudge)
      self.triggerNudgeShake()
    }
  }

  private func triggerNudgeShake() {
    guard
      let window = NSApp.keyWindow ?? NSApp.windows.first(where: { $0.isKeyWindow })
        ?? NSApp.windows.first
    else { return }

    SoundManager.shared.playSound(named: "nudge")

    let originalFrame = window.frame
    let steps = 16
    let stepDuration = 0.04
    let intensity: CGFloat = 8.0

    for i in 0..<steps {
      let delay = Double(i) * stepDuration
      DispatchQueue.main.asyncAfter(deadline: .now() + delay) {
        if i == steps - 1 {
          window.setFrame(originalFrame, display: true, animate: false)
        } else {
          let angle = Double(i) * (Double.pi / 2.0)
          let offsetX = sin(angle) * intensity * (1.0 - CGFloat(i) / CGFloat(steps))
          let offsetY = cos(angle) * intensity * (1.0 - CGFloat(i) / CGFloat(steps))

          var newFrame = originalFrame
          newFrame.origin.x += offsetX
          newFrame.origin.y += offsetY
          window.setFrame(newFrame, display: true, animate: false)
        }
      }
    }
  }

  // Carga inicial de mensagens simuladas customizadas por contato
  private func loadMockMessages() {
    guard let contact = activeContact else {
      self.messages = [
        MSNMessage(
          text: "Olá! Tudo bem?", isCurrentUser: false,
          timestamp: Date().addingTimeInterval(-100))
      ]
      return
    }

    switch contact.name {
    case "Alex":
      self.messages = [
        MSNMessage(
          text: "E aí! Já viu o novo design do MSN?", isCurrentUser: false,
          timestamp: Date().addingTimeInterval(-300)),
        MSNMessage(
          text: "Ficou muito massa com as translucidezes do macOS!", isCurrentUser: false,
          timestamp: Date().addingTimeInterval(-200)),
        MSNMessage(
          text: "Sim! Tô curtindo bastante desenvolver isso.", isCurrentUser: true,
          timestamp: Date().addingTimeInterval(-100)),
      ]
    case "Marcelo":
      self.messages = [
        MSNMessage(
          text: "Emdeta e com ageravor! 😉", isCurrentUser: false,
          timestamp: Date().addingTimeInterval(-400)),
        MSNMessage(
          text: "", isCurrentUser: false, timestamp: Date().addingTimeInterval(-300),
          imageName: "Photo_Beach"),
        MSNMessage(
          text: "Tirada hoje cedo. O dia tá lindo!", isCurrentUser: false,
          timestamp: Date().addingTimeInterval(-200)),
        MSNMessage(
          text: "Que inveja! Eu aqui preso compilando no Mac.", isCurrentUser: true,
          timestamp: Date().addingTimeInterval(-100)),
      ]
    case "Sarah":
      self.messages = [
        MSNMessage(
          text: "Oi Luan! Você tem as anotações da aula de ontem?", isCurrentUser: false,
          timestamp: Date().addingTimeInterval(-300)),
        MSNMessage(
          text: "Tenho sim, te envio por e-mail ou por aqui.", isCurrentUser: true,
          timestamp: Date().addingTimeInterval(-200)),
        MSNMessage(
          text: "Pode ser por aqui mesmo se der!", isCurrentUser: false,
          timestamp: Date().addingTimeInterval(-100)),
      ]
    case "David":
      self.messages = [
        MSNMessage(
          text: "Cara, comprou o novo iPhone?", isCurrentUser: false,
          timestamp: Date().addingTimeInterval(-300)),
        MSNMessage(
          text: "Ainda não, tô pensando... muito caro.", isCurrentUser: true,
          timestamp: Date().addingTimeInterval(-200)),
        MSNMessage(
          text: "Vale a pena, a câmera tá bizarra de boa.", isCurrentUser: false,
          timestamp: Date().addingTimeInterval(-100)),
      ]
    case "Jessica":
      self.messages = [
        MSNMessage(
          text: "Alguém aí para ir no cinema hoje?", isCurrentUser: false,
          timestamp: Date().addingTimeInterval(-300)),
        MSNMessage(
          text: "Luan? Tá viva? Ou melhor, tá vivo?", isCurrentUser: false,
          timestamp: Date().addingTimeInterval(-200)),
        MSNMessage(
          text: "Opa, acabei de ver! O que vai passar?", isCurrentUser: true,
          timestamp: Date().addingTimeInterval(-100)),
      ]
    default:
      self.messages = [
        MSNMessage(
          text: "Olá! Como vão os códigos?", isCurrentUser: false,
          timestamp: Date().addingTimeInterval(-100))
      ]
    }
  }

  private func simulateReply() {
    let replyText: String
    switch activeContact?.name {
    case "Alex":
      replyText = "Vou te mandar os novos assets depois! 🦋"
    case "Marcelo":
      replyText = "Hahaha, faz parte! Compila logo isso aí e vamos jogar um Copas. 🃏"
    case "Sarah":
      replyText = "Obrigada! Salvou o dia. 😊"
    case "David":
      replyText = "Depois passa aqui pra ver de perto! 📱"
    case "Jessica":
      replyText = "Aquele novo filme de ficção científica, topa? 🍿"
    default:
      replyText = "Nossa, que massa! Curti muito a componentização. 🦋"
    }

    let reply = MSNMessage(
      text: replyText,
      isCurrentUser: false,
      timestamp: Date()
    )
    messages.append(reply)
    SoundManager.shared.playSound(named: "msn_sound")
  }
}
