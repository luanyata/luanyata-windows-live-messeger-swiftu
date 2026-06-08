import SwiftUI
import UniformTypeIdentifiers

struct ChatInputFieldView: View {
  @State private var messageText: String = ""
  @FocusState private var isFocused: Bool
  var viewModel: ChatViewModel

  var body: some View {
    VStack(alignment: .leading, spacing: 8) {

      Divider()
        .opacity(0.3)

      TextField("Type a message...", text: $messageText)
        .focused($isFocused)
        .textFieldStyle(.plain)
        .font(.system(size: 14))
        .padding(.horizontal, 16)
        .padding(.top, 8)
        .onSubmit {
          sendAction()
        }

      HStack {
        HStack(spacing: 16) {

          Button(action: {
            isFocused = true
            DispatchQueue.main.async {
              NSApp.orderFrontCharacterPalette(nil)
            }
          }) {
            Image(systemName: "face.smiling")
              .font(.system(size: 16))
              .foregroundColor(.secondary)
          }
          .buttonStyle(.plain)
          .help("Insert emoticon")

          Button(action: {
            selectMedia()
          }) {
            Image(systemName: "photo")
              .font(.system(size: 16))
              .foregroundColor(.secondary)
          }
          .buttonStyle(.plain)
          .help("Share photo or file")

          Button(action: {
            viewModel.sendNudge()
          }) {
            HStack(spacing: 4) {
              Image(systemName: "hand.wave")
                .font(.system(size: 15))
              Text("Nudge")
                .font(.system(size: 13))
            }
            .foregroundColor(.secondary)
          }
          .buttonStyle(.plain)
          .help("Call contact's attention")
        }
        .padding(.leading, 16)

        Spacer()

        Button(action: sendAction) {
          Text("Send")
            .font(.system(size: 13, weight: .regular))
            .padding(.vertical, 4)
            .padding(.horizontal, 16)
            .background(Color(.controlColor).opacity(0.1))
            .clipShape(Capsule())
        }
        .buttonStyle(.plain)
        .disabled(messageText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
        .padding(.trailing, 16)
      }
      .padding(.bottom, 12)
    }
    .background(.ultraThinMaterial)
  }

  private func sendAction() {
    let trimmed = messageText.trimmingCharacters(in: .whitespacesAndNewlines)
    if !trimmed.isEmpty {
      viewModel.sendMessage(text: trimmed)
      messageText = ""
    }
  }

  private func selectMedia() {
    let panel = NSOpenPanel()
    panel.allowsMultipleSelection = false
    panel.canChooseDirectories = false
    panel.canChooseFiles = true
    panel.allowedContentTypes = [.image]

    if panel.runModal() == .OK, let url = panel.url {
      viewModel.sendImage(path: url.path)
    }
  }
}

// --- 🧪 PREVIEW ---
#Preview {
  ChatInputFieldView(viewModel: ChatViewModel())
    .frame(width: 600)
}
