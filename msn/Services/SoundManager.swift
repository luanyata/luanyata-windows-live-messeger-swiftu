import AVFoundation
import Foundation

class SoundManager {
  static let shared = SoundManager()
  private var player: AVAudioPlayer?

  func playSound(named name: String) {
    // 1. Tenta carregar do Bundle da aplicação
    if let url = Bundle.main.url(forResource: name, withExtension: "mp3") {
      do {
        player = try AVAudioPlayer(contentsOf: url)
        player?.prepareToPlay()
        player?.play()
        return
      } catch {
        print("Erro ao reproduzir som do bundle \(name): \(error)")
      }
    }

    // 2. Tenta carregar do subdiretório Sounds no Bundle
    if let url = Bundle.main.url(forResource: name, withExtension: "mp3", subdirectory: "Sounds") {
      do {
        player = try AVAudioPlayer(contentsOf: url)
        player?.prepareToPlay()
        player?.play()
        return
      } catch {
        print("Erro ao reproduzir som do subdiretório do bundle \(name): \(error)")
      }
    }

    // 3. Fallback para o caminho local do workspace em desenvolvimento (baseado no caminho do arquivo fonte)
    let sourceURL = URL(fileURLWithPath: #filePath)
    let fallbackURL =
      sourceURL
      .deletingLastPathComponent()  // Remove "SoundManager.swift"
      .deletingLastPathComponent()  // Remove "Services"
      .appendingPathComponent("Sounds")
      .appendingPathComponent("\(name).mp3")

    if FileManager.default.fileExists(atPath: fallbackURL.path) {
      do {
        player = try AVAudioPlayer(contentsOf: fallbackURL)
        player?.prepareToPlay()
        player?.play()
      } catch {
        print("Erro ao reproduzir som local do fallback \(name): \(error)")
      }
    } else {
      print("Arquivo de som não encontrado para o nome: \(name)")
    }
  }
}
