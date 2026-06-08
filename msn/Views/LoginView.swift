import SwiftUI

struct LoginView: View {
  @State private var viewModel = LoginViewModel()

  @State private var rotationDegrees: Double = 0.0

  // Callback para avisar o msnApp que o usuário conseguiu entrar
  var onLoginSuccess: () -> Void

  var body: some View {
    VStack(spacing: 0) {

      LogoAnimatedView(isLoading: viewModel.isLoading)
        .padding(.top, 40)
        .padding(.bottom, 30)

      // FORMULÁRIO DE ENTRADA (Átomos internos)
      VStack(spacing: 14) {
        VStack(alignment: .leading, spacing: 4) {
          Text("Sign-in address (E-mail):")
            .font(.system(size: 11, weight: .medium))
            .foregroundColor(.secondary)

          TextField("example@live.com", text: $viewModel.email)
            .textFieldStyle(.plain)
            .padding(.vertical, 6)
            .padding(.horizontal, 10)
            .background(Color(.controlBackgroundColor).opacity(0.6))
            .clipShape(RoundedRectangle(cornerRadius: 6))
            .disabled(viewModel.isLoading)
        }

        VStack(alignment: .leading, spacing: 4) {
          Text("Password:")
            .font(.system(size: 11, weight: .medium))
            .foregroundColor(.secondary)

          SecureField("", text: $viewModel.password)
            .textFieldStyle(.plain)
            .padding(.vertical, 6)
            .padding(.horizontal, 10)
            .background(Color(.controlBackgroundColor).opacity(0.6))
            .clipShape(RoundedRectangle(cornerRadius: 6))
            .disabled(viewModel.isLoading)
        }

        // CHECKBOXES DE CONFIGURAÇÃO (Layout Puro)
        VStack(alignment: .leading, spacing: 8) {
          Toggle("Remember my ID and password", isOn: $viewModel.rememberMe)
            .toggleStyle(.checkbox)
        }
        .font(.system(size: 11))
        .foregroundColor(.secondary)
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.top, 4)

        HStack {
          Text("Sign in as: ")
            .font(.system(size: 11, weight: .medium))
            .foregroundColor(.secondary)

          Picker("", selection: $viewModel.selectedStatus) {
            ForEach(MSNStatus.allCases, id: \.self) { status in
              Text(status.rawValue).tag(status)
            }
          }
          .pickerStyle(.menu)
          .frame(width: 120)
          .disabled(viewModel.isLoading)

          Spacer()
        }
        .padding(.vertical, 4)

        // MENSAGEM DE ERRO (Se houver)
        if let error = viewModel.errorMessage {
          Text(error)
            .font(.system(size: 11, weight: .medium))
            .foregroundColor(.red)
            .multilineTextAlignment(.center)
            .padding(.top, 4)
        }

        // BOTÃO ENTRAR
        Button(action: {
          viewModel.login(onSuccess: onLoginSuccess)
        }) {
          HStack {
            if viewModel.isLoading {
              ProgressView()
                .controlSize(.small)
                .padding(.trailing, 4)
              Text("Connecting...")
            } else {
              Text("Sign In")
            }
          }
          .font(.system(size: 13, weight: .medium))
          .foregroundColor(viewModel.isFormValid ? .white : .secondary)
          .frame(maxWidth: .infinity)
          .padding(.vertical, 6)
          .background(viewModel.isFormValid ? Color.msnBlue : Color(.controlColor).opacity(0.1))
          .clipShape(RoundedRectangle(cornerRadius: 18))
        }
        .buttonStyle(.plain)
        .disabled(!viewModel.isFormValid || viewModel.isLoading)
        .padding(.top, 14)
      }
      .padding(.horizontal, 45)

      Spacer()

    }
    // Aplica o mesmo fundo integrado do Design System para manter a identidade
    .background(
      Color.msnBackgroundGradient
        .ignoresSafeArea()
    )
    .frame(width: 380, height: 500)  // Janela clássica vertical de login do MSN
  }
}

// --- 🧪 PREVIEW ---
#Preview {
  LoginView(onLoginSuccess: {})
}
