# 🦋 ModernMSN (Windows Live Modern)

Lembra de quando o mundo parava no final da tarde, a internet discada finalmente conectava e o som do bonequinho do MSN girando trazia aquela sensação deliciosa de estar perto de todo mundo? 🦋

O **ModernMSN** é uma homenagem carinhosa a essa era dourada das conversas virtuais. Trata-se de um cliente desktop conceitual para macOS que resgata toda a nostalgia do clássico **Windows Live Messenger**, envelopando-o com a elegância moderna, as transparências e o minimalismo do macOS de 2026. Desenvolvido nativamente em **SwiftUI** e **Swift 6**, ele une o que há de mais recente na engenharia da Apple (padrão **MVVM** estrito e macros `@Observable`) com a mágica do bate-papo que marcou uma geração.

---

## 📸 Janelas para o Passado (Capturas de Tela)

### 🔑 A Clássica Tela de Login
Os bonequinhos azul e verde girando em 3D, a eterna caixinha de "Lembrar minha senha" e a escolha do status inicial de conectividade. Tudo redesenhado com fundos translúcidos e efeitos jateados modernos.

![Tela de Login do ModernMSN](login.png)

### 💬 O Painel de Conversas
Uma interface integrada em 3 colunas (Split View) que organiza sua vida virtual. A barra lateral traz a lista de amigos com seus sub-status coloridos e notas musicais; o centro é a janela de chat imersiva com degradês suaves e emoticons; a direita guarda a gaveta de atividades, winks e arquivos.

![Interface Principal do ModernMSN](print.png)

---

## ✨ A Magia Implementada (Funcionalidades)

* **A Rotação dos Bonequinhos [Login Autêntico]:**
  * Janela vertical clássica (380x500) com campos de e-mail, senha, opção de salvar credenciais e a escolha crucial do seu status inicial (nada de entrar disponível se você quer fugir de alguém!).
  * Animação em 3D com rotação de 360° em loop na [LogoAnimatedView](file:///Users/yata/Documents/projects/YataDev/msn/msn/Views/Components/LogoAnimatedView.swift), recriando a doce espera da conexão.
  * Conexão simulada de 2.0s para dar tempo de curtir a animação, com validações reativas inteligentes para o formulário.
* **Layout Nostálgico em 3 Colunas (Split View):**
  * **Esquerda:** A lista com seus melhores amigos, favoritos e contatos organizados, pesquisáveis e com status dinâmicos.
  * **Centro:** O feed de chat imersivo decorado com as cores clássicas do MSN, suporte a mensagens, envio de imagens e cabeçalho do contato ativo.
  * **Direita:** A gaveta lateral de atividades (Activity & Winks) e arquivos compartilhados, projetada para abrir e fechar a qualquer momento.
* **Visual Premium e Minimalista:**
  * O icônico [AvatarView](file:///Users/yata/Documents/projects/YataDev/msn/msn/Views/Components/AvatarView.swift) que envolve a foto do amigo com o anel de status colorido de presença (verde para disponível, vermelho para ocupado, laranja para ausente e cinza para offline).
* **"O que estou ouvindo agora" [Integração Musical]:**
  * O clássico sub-status de música com o ícone de nota musical verde `🎵`, integrado nativamente para exibir o que seus amigos estão ouvindo diretamente no Apple Music ou Spotify.
* **O Lendário "Chamar Atenção" (Nudge):**
  * Aquela sacudida física na janela! Ao clicar no botão, a janela do macOS treme de verdade usando animação física de fase, acompanhada do clássico som `nudge.mp3` e alertas no histórico de chat.
* **Sons que Ficaram na Memória:**
  * Os efeitos sonoros originais que marcaram época: o barulho de login quando alguém entra (`msn_online.mp3`), a notificação nostálgica de mensagem recebida (`msn_sound.mp3`), e a vibração do nudge, gerenciados centralizadamente pelo [SoundManager](file:///Users/yata/Documents/projects/YataDev/msn/msn/Services/SoundManager.swift).
* **Design e Comportamento Nativo do macOS:**
  * Janela limpa sem barra de título (`.windowStyle(.hiddenTitleBar)`) que se adapta inteligentemente: travada em 380x500 na tela de login e livre para redimensionar no chat.

---

## 🛠️ Sob o Capô (Tecnologias)

* **Linguagem:** Swift 6 (Garantiando concorrência rígida e tipos estáveis)
* **Framework Visual:** SwiftUI (Efeitos modernos de *Vibrancy* e customização nativa de janelas do macOS)
* **Gerenciamento de Estado:** Macro `@Observable` nativo (Swift 5.9+)
* **Design System:** Extensões de cores customizadas e gradientes específicos do MSN
* **Padrão de Arquitetura:** MVVM (Model-View-ViewModel)

---

## 📂 O Mapa da Nostalgia (Estrutura do Projeto)

A organização sob o capô do Xcode, dividida de forma limpa, modular e orientada a responsabilidades:

```text
📂 msn
├── 📂 Assets.xcassets      # Recursos visuais (como logo, imagens de chat, etc.)
├── 📂 DesignSystem         # Cores e estilos do projeto (Color.swift)
├── 📂 Models               # Estruturas de dados e Enums (Model.swift)
├── 📂 Services             # Infraestrutura e rede (SoundManager.swift)
├── 📂 Sounds               # Efeitos sonoros nostálgicos (.mp3)
├── 📂 ViewModel            # ViewModels da aplicação (ChatViewModel, ContactViewModel, SidebarViewModel, LoginViewModel)
├── 📂 Views                # Componentes visuais
│   ├── 📂 Components       # Átomos reutilizáveis (AvatarView, ChatBubbleView, ChatInputFieldView, ChatMessageRowView, ContactRowView, LogoAnimatedView)
│   ├── ChatAreaView.swift  # Painel de chat ativo e interativo
│   ├── SidebarView.swift   # Painel lateral esquerdo com abas e contatos
│   └── LoginView.swift     # Tela clássica vertical de login do MSN
├── MainSplitView.swift     # Layout principal de 3 colunas e gerenciamento do fundo degradê
└── msnApp.swift            # Ponto de entrada do app (estilo da janela, gestão de sessão e telas)
```

---

## 📐 Por Trás dos Bastidores (Arquitetura e Componentes)

Toda essa nostalgia é sustentada por engenharia Swift de ponta:

### 🎨 Cores da Infância (`DesignSystem/`)
* [Color.swift](file:///Users/yata/Documents/projects/YataDev/msn/msn/DesignSystem/Color.swift): Resgata o degradê clássico azul-esverdeado (`msnBackgroundGradient`), o azul puro da marca (`msnBlue`) e o brilho em gel (`msnBlueGloss`) que definiram a estética do MSN.

### 🔊 Som na Caixa (`Services/` e `Sounds/`)
* [SoundManager.swift](file:///Users/yata/Documents/projects/YataDev/msn/msn/Services/SoundManager.swift): O motor que traz o MSN à vida! Reproduz os efeitos sonoros originais em formato MP3. Conta com fallbacks inteligentes para carregar os arquivos tanto no Bundle final quanto no workspace local de desenvolvimento.

### 🧩 Pequenos Detalhes (`Views/Components/`)
* [AvatarView](file:///Users/yata/Documents/projects/YataDev/msn/msn/Views/Components/AvatarView.swift): Desenha o avatar do usuário com o anel de status reativo que muda de cor conforme a presença do amigo.
* [ContactRowView](file:///Users/yata/Documents/projects/YataDev/msn/msn/Views/Components/ContactRowView.swift): Monta a linha do contato na lista, exibindo seu apelido (às vezes cheio de caracteres especiais!), frase de sub-status e o icônico badge musical 🎵.
* [ChatBubbleView](file:///Users/yata/Documents/projects/YataDev/msn/msn/Views/Components/ChatBubbleView.swift): Os balões de conversa redesenhados com sombras suaves — verde translúcido para as suas mensagens e branco para os seus amigos.
* [ChatMessageRowView](file:///Users/yata/Documents/projects/YataDev/msn/msn/Views/Components/ChatMessageRowView.swift): Organiza a linha da mensagem no feed, colocando o nome do remetente destacado acima do texto, como no aplicativo original.
* [ChatInputFieldView](file:///Users/yata/Documents/projects/YataDev/msn/msn/Views/Components/ChatInputFieldView.swift): O painel inferior onde a mágica acontece. Tem o input de texto, suporte a anexos rápidos de imagens e, claro, o botão vermelho do Chamar Atenção.
* [LogoAnimatedView](file:///Users/yata/Documents/projects/YataDev/msn/msn/Views/Components/LogoAnimatedView.swift): Componente 3D que faz os eternos bonequinhos azul e verde girarem enquanto simulam a conexão.

### 🖼️ As Telas (`Views/` e Raiz)
* [LoginView](file:///Users/yata/Documents/projects/YataDev/msn/msn/Views/LoginView.swift): A clássica janela vertical de login com e-mail, senha, seleção de status (Disponível, Ocupado, Ausente, Invisível) e feedback visual de progresso.
* [ChatAreaView](file:///Users/yata/Documents/projects/YataDev/msn/msn/Views/ChatAreaView.swift): O coração das conversas. Cabeçalho com o nome do contato, status musical, feed de mensagens com rolagem inteligente e degradê suave de fundo.
* [SidebarView](file:///Users/yata/Documents/projects/YataDev/msn/msn/Views/SidebarView.swift): A barra lateral esquerda com abas de navegação vertical (Conversas, Contatos, Grupos), barra de busca rápida de amigos e o cabeçalho do seu próprio perfil.
* [MainSplitView](file:///Users/yata/Documents/projects/YataDev/msn/msn/MainSplitView.swift): A visualização em 3 colunas que une a barra lateral, o chat ativo e a aba de winks, sob um fundo translúcido com uma marca d'água sutil da borboleta.
* [msnApp](file:///Users/yata/Documents/projects/YataDev/msn/msn/msnApp.swift): O ponto de partida. Coordena a transição suave de tela (do Login para o Chat) ao som de `msn_online.mp3` e redimensiona a janela.

### 🗂️ Estruturas de Dados (`Models/`)
* [Model.swift](file:///Users/yata/Documents/projects/YataDev/msn/msn/Models/Model.swift): Guarda as enums de status ([MSNStatus](file:///Users/yata/Documents/projects/YataDev/msn/msn/Models/Model.swift#L14-L19)) e serviços musicais ([MusicService](file:///Users/yata/Documents/projects/YataDev/msn/msn/Models/Model.swift#L21-L38)), além dos modelos de contato ([MSNContact](file:///Users/yata/Documents/projects/YataDev/msn/msn/Models/Model.swift#L40-L49)) e mensagens ([MSNMessage](file:///Users/yata/Documents/projects/YataDev/msn/msn/Models/Model.swift#L52-L58)).

### 🧠 Lógica e Comportamento (`ViewModels/`)
* [LoginViewModel](file:///Users/yata/Documents/projects/YataDev/msn/msn/ViewModel/LoginViewModel.swift): Valida o formulário de login e simula a conexão de 2 segundos.
* [SidebarViewModel](file:///Users/yata/Documents/projects/YataDev/msn/msn/ViewModel/SidebarViewModel.swift): Cuida da navegação entre as abas e do filtro de busca da lista de amigos.
* [ContactsViewModel](file:///Users/yata/Documents/projects/YataDev/msn/msn/ViewModel/ContactViewModel.swift): Organiza a lista de contatos reativa separada por "Favoritos" e "Outros Contatos".
* [ChatViewModel](file:///Users/yata/Documents/projects/YataDev/msn/msn/ViewModel/ChatViewModel.swift): Coordena o envio de mensagens, o tremor físico da janela ao chamar atenção e responde automaticamente simulando um amigo do outro lado.

---

## 🧪 Visualizando o Passado no Presente (#Preview)

Cada pedaço da nossa interface tem dados de teste injetados para que você possa ver a mágica acontecendo direto no Canvas do Xcode sem precisar rodar todo o app:

* **[LoginView.swift](file:///Users/yata/Documents/projects/YataDev/msn/msn/Views/LoginView.swift)**: Permite inspecionar a interface clássica do formulário de login e validar a reatividade das regras de submissão do botão de conexão.
* **[AvatarView.swift](file:///Users/yata/Documents/projects/YataDev/msn/msn/Views/Components/AvatarView.swift)**: Permite visualizar instantaneamente diferentes dimensões de avatar e todas as variações de cores de status de presença.
* **[ContactRowView.swift](file:///Users/yata/Documents/projects/YataDev/msn/msn/Views/Components/ContactRowView.swift)**: Valida a quebra de texto e o comportamento de badge dinâmico ao exibir a música ativa de um contato.
* **[ChatBubbleView.swift](file:///Users/yata/Documents/projects/YataDev/msn/msn/Views/Components/ChatBubbleView.swift)**: Renderiza isoladamente os balões de texto conforme a origem da mensagem.
* **[ChatMessageRowView.swift](file:///Users/yata/Documents/projects/YataDev/msn/msn/Views/Components/ChatMessageRowView.swift)**: Testa o layout completo da conversa no feed, tanto para mensagens textuais quanto para envio de mídias/imagens.
* **[ChatInputFieldView.swift](file:///Users/yata/Documents/projects/YataDev/msn/msn/Views/Components/ChatInputFieldView.swift)**: Apresenta a barra de digitação estilizada com botões interativos e validação de estado (botão desabilitado para textos vazios).
* **[ChatAreaView.swift](file:///Users/yata/Documents/projects/YataDev/msn/msn/Views/ChatAreaView.swift)**: Apresenta o painel de conversa unificado com gradiente de fundo, suporte a rolagem automática e cabeçalho dinâmico do contato ativo.
* **[SidebarView.swift](file:///Users/yata/Documents/projects/YataDev/msn/msn/Views/SidebarView.swift)**: Valida a barra de abas vertical e a listagem inteligente de contatos favoritados e amigos.
* **[MainSplitView.swift](file:///Users/yata/Documents/projects/YataDev/msn/msn/MainSplitView.swift)**: Apresenta a visualização integrada em três colunas com o fundo gradiente e a marca d'água da borboleta sutil do MSN.
