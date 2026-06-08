import SwiftUI

struct SidebarView: View {
  // 🌟 Toda a gerência de estado agora pertence a este cérebro isolado
  @Bindable var viewModel = SidebarViewModel()

  var body: some View {
    HStack(spacing: 0) {

      // 1. BARRA DE ABAS VERTICAL (EXTREMA ESQUERDA)
      VStack(spacing: 20) {
        Image("logo")
          .resizable()
          .aspectRatio(contentMode: .fit)
          .frame(width: 42, height: 42)
          .foregroundColor(.orange)
          .padding(.top, 16)

        VStack(spacing: 16) {
          SidebarTabButton(icon: "message.fill", title: "Chats", currentTab: $viewModel.selectedTab)
          SidebarTabButton(
            icon: "person.2.fill", title: "Contacts", currentTab: $viewModel.selectedTab)
          SidebarTabButton(
            icon: "person.3.fill", title: "Groups", currentTab: $viewModel.selectedTab)
          SidebarTabButton(
            icon: "gamecontroller.fill", title: "Games", currentTab: $viewModel.selectedTab)
        }
        Spacer()
      }
      .frame(width: 60)
      .background(Color(.windowBackgroundColor).opacity(0.3))

      Divider().opacity(0.15)

      // 2. PAINEL DE CONTATOS (CENTRO DA SIDEBAR)
      VStack(alignment: .leading, spacing: 0) {

        // MEU PERFIL (HEADER)
        HStack(spacing: 12) {
          AvatarView(avatarName: nil, status: .available, size: 44)

          VStack(alignment: .leading, spacing: 2) {
            Text("Luan")
              .font(.system(size: 15, weight: .semibold))

            HStack(spacing: 4) {
              Circle()
                .fill(Color.green)
                .frame(width: 6, height: 6)
              Text("Available")
                .font(.system(size: 11))
                .foregroundColor(.secondary)
            }
            Text("Codando o futuro... 🚀")
              .font(.system(size: 11))
              .foregroundColor(.secondary)
              .lineLimit(1)
          }
          Spacer()
        }
        .padding(.horizontal, 16)
        .padding(.top, 24)
        .padding(.bottom, 12)

        // CAMPO DE BUSCA REATIVO
        HStack {
          Image(systemName: "magnifyingglass")
            .foregroundColor(.secondary)
            .font(.system(size: 13))
          // 🌟 Vinculado direto na string da ViewModel
          TextField("Search", text: $viewModel.searchText)
            .textFieldStyle(.plain)
            .font(.system(size: 13))
        }
        .padding(.vertical, 6)
        .padding(.horizontal, 10)
        .background(Color(.controlBackgroundColor).opacity(0.4))
        .clipShape(RoundedRectangle(cornerRadius: 8))
        .padding(.horizontal, 16)
        .padding(.bottom, 16)

        // LISTA ROLÁVEL FILTRADA
        ScrollView {
          VStack(alignment: .leading, spacing: 14) {

            // SEÇÃO: FAVORITES
            if !viewModel.filteredFavorites.isEmpty {
              VStack(alignment: .leading, spacing: 4) {
                Text("Favorites")
                  .font(.system(size: 11, weight: .bold))
                  .foregroundColor(.secondary)
                  .padding(.leading, 8)

                ForEach(viewModel.filteredFavorites) { contact in
                  ContactRowView(contact: contact)
                    .background(
                      viewModel.selectedContact?.id == contact.id
                        ? Color(.controlColor).opacity(0.15) : Color.clear
                    )
                    .clipShape(RoundedRectangle(cornerRadius: 6))
                    .onTapGesture {
                      viewModel.selectContact(contact)
                    }
                }
              }
            }

            // SEÇÃO: FRIENDS
            if !viewModel.filteredFriends.isEmpty {
              VStack(alignment: .leading, spacing: 4) {
                Text("Friends")
                  .font(.system(size: 11, weight: .bold))
                  .foregroundColor(.secondary)
                  .padding(.leading, 8)

                ForEach(viewModel.filteredFriends) { contact in
                  ContactRowView(contact: contact)
                    .background(
                      viewModel.selectedContact?.id == contact.id
                        ? Color(.controlColor).opacity(0.15) : Color.clear
                    )
                    .clipShape(RoundedRectangle(cornerRadius: 6))
                    .onTapGesture {
                      viewModel.selectContact(contact)
                    }
                }
              }
            }
          }
          .padding(.horizontal, 8)
        }
      }
      .frame(minWidth: 220, maxWidth: .infinity)
    }
    .background(.thinMaterial)
  }
}

// 🧱 Sub-componente auxiliar privado para os botões da aba vertical
private struct SidebarTabButton: View {
  let icon: String
  let title: String
  @Binding var currentTab: String

  var body: some View {
    Button(action: { currentTab = title }) {
      VStack(spacing: 4) {
        Image(systemName: icon)
          .font(.system(size: 18))
        Text(title)
          .font(.system(size: 9, weight: .medium))
      }
      .frame(width: 52, height: 48)
      .foregroundColor(currentTab == title ? .primary : .secondary.opacity(0.7))
      .background(currentTab == title ? Color(.controlColor).opacity(0.1) : Color.clear)
      .clipShape(RoundedRectangle(cornerRadius: 8))
    }
    .buttonStyle(.plain)
  }
}

// --- 🧪 PREVIEW ---
#Preview {
  SidebarView()
    .frame(width: 320, height: 550)
}
