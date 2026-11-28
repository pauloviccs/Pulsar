<div align="center">

  <img src="assets/pulsar-logo.png" width="180" alt="Pulsar Logo" style="border-radius: 36px; box-shadow: 0 20px 50px rgba(252, 119, 83, 0.3);" />

# Pulsar

### *A Nova Dimensão do Streaming de Música no Seu Desktop.*

  <p align="center">
    <strong>Ultra-leve. Sem anúncios. Estética Apple Liquid Glass forjada em Rust e Svelte 5.</strong>
  </p>

  <p align="center">
    <a href="https://github.com/pauloviccs/Pulsar/releases">
      <img src="https://img.shields.io/badge/Versão-v0.3.0-FC7753?style=for-the-badge&logo=windows&logoColor=white" alt="Versão v0.3.0" />
    </a>
    <img src="https://img.shields.io/badge/Pulsar%20Connect-Cast%20%7C%20UPnP%20%7C%20BT-66D7D1?style=for-the-badge&logo=airplayvideo&logoColor=09090D" alt="Pulsar Connect" />
    <img src="https://img.shields.io/badge/Spotify-Web%20API-1DB954?style=for-the-badge&logo=spotify&logoColor=white" alt="Spotify Web API" />
    <img src="https://img.shields.io/badge/YouTube-Music%20Engine-FF0000?style=for-the-badge&logo=youtubemusic&logoColor=white" alt="YouTube Music" />
    <img src="https://img.shields.io/badge/Tauri-v2%20Rust-66D7D1?style=for-the-badge&logo=tauri&logoColor=09090D" alt="Tauri v2" />
    <img src="https://img.shields.io/badge/UI-Svelte%205%20Runes-DBD56E?style=for-the-badge&logo=svelte&logoColor=09090D" alt="Svelte 5" />
    <img src="https://img.shields.io/badge/Design-Liquid%20Glass-141420?style=for-the-badge&logo=apple&logoColor=white" alt="Liquid Glass" />
  </p>

  <p align="center">
    <a href="#-por-que-o-pulsar">Por que o Pulsar?</a> •
    <a href="#-superpoderes-do-aplicativo">Recursos & Funções</a> •
    <a href="#-onde-baixar">Onde Baixar</a> •
    <a href="#-patch-notes-o-que-há-de-novo">Patch Notes</a> •
    <a href="#-roadmap-de-funcionalidades">Roadmap</a> •
    <a href="#-tecnologia-de-ponta">Tecnologia</a>
  </p>

</div>

---

## ⚡ Por que o Pulsar?

Se você ama música no computador, provavelmente já passou por isso:

* 😤 **Cansado de assinaturas mensais caras** apenas para ter o direito básico de não ouvir propagandas estridentes a cada duas faixas.
* 🐌 **Cansado de players inchados em Electron/Chromium** que sequestram mais de **1.5 GB da sua memória RAM** só para tocar um áudio em segundo plano enquanto você tenta jogar ou trabalhar.
* 🧊 **Cansado de interfaces genéricas, chatas e opacas** que parecem saídas de uma planilha do Excel de 2012.

> [!TIP]
> **O Pulsar resolve isso de uma vez por todas.**
> Forjado sobre a arquitetura ultrarrápida do **Rust (Tauri v2)** e a reatividade cirúrgica do **Svelte 5**, o Pulsar consome uma fração irrisória dos recursos do seu PC (~30MB em background), inicia instantaneamente e entrega uma experiência visual inspirada na mais alta engenharia de design de materiais da Apple (**visionOS & iOS Liquid Glass**).

---

## ✨ Superpoderes do Aplicativo

### 🟢 Importação Universal: Spotify, YouTube & YouTube Music

Migre sua biblioteca em segundos sem perder nenhuma das suas faixas favoritas:

* **Suporte Completo a Links:** Cole links diretos de faixas avulsas, álbuns e **playlists inteiras** do Spotify (`open.spotify.com`), YouTube padrão e YouTube Music (`music.youtube.com`).
* **Casamento Acústico Inteligente por Duração:** O motor em Rust se conecta à API oficial do Spotify para extrair os metadados ricos (capas em HD, multi-artistas, ISRC e duração exata em milissegundos). Em seguida, busca o áudio correspondente no YouTube via `yt-dlp` e calcula um índice de confiança acústica (`HIGH`, `MEDIUM`, `LOW`), garantindo a reprodução exata da versão correta da faixa sem anúncios.
* **Botões Rápidos Temáticos:** Identificação visual imediata tanto na barra lateral quanto no topo da tela inicial:
  * 🔴 **Botão Coral (`#FC7753`):** Importação rápida do YouTube & YouTube Music.
  * 🟢 **Botão Verde Oficial (`#1DB954`):** Importação rápida do Spotify.
* **Inline Setup Card de Credenciais:** Se você colar um link do Spotify sem credenciais cadastradas, o modal exibe um assistente amigável com link direto para o dashboard de desenvolvedores do Spotify, salvamento no banco local SQLite e retentativa automática com um clique.

---

### 📡 Pulsar Connect: Transmissão Sem Fio Multi-Dispositivo & Universal

Leve sua música para qualquer cômodo da sua casa ou escritório com uma central de transmissão unificada inspirada no ecossistema Apple AirPlay:

* 📺 **Smart TVs & Receptores DLNA/UPnP Universais (LG WebOS, Samsung Tizen, Sony Bravia, Roku, Fire TV):**
  * Transmissão direta sem cabos através da rede Wi-Fi local escaneando múltiplos alvos SSDP (`MediaRenderer:1/2`, `AVTransport:1`, `RenderingControl:1`, `upnp:rootdevice`, `dial:1`, `ssdp:all`).
  * **Controle de Volume com Debounce Inteligente (220ms):** Arraste o slider de volume livremente a 60fps sem sobrecarregar o microservidor HTTP da TV; a comunicação SOAP é consolidada e imune a travamentos.
  * **Auto-Recovery do Proxy de Streaming:** Se a CDN do YouTube retornar HTTP 403 Forbidden ao abrir o clipe de vídeo, o backend em Rust re-resolve instantaneamente um link direto novo sem que a TV interrompa a música.
  * **Transição Suave de Fila & Retry Anti-Erro 701:** A troca de músicas é serializada assincronamente com retentativa preventiva caso o receptor da TV ainda esteja em estado de transição.
  * **Relógio Mestre Defensivo (Local Master Clock):** Mesmo que a Smart TV demore para retornar a telemetria ou tenha oscilações de rede, a timeline do Pulsar continua fluida e o app avança para a próxima faixa com precisão.
* 📻 **Google Home & Nest Mini (Protocolo Google Cast Nativo):**
  * Descoberta automática de caixas inteligentes na LAN via socket mDNS (`UDP 224.0.0.251:5353`) escaneando serviços `_googlecast._tcp.local`.
  * Streaming direto de altíssima fidelidade com handshake seguro TLS na porta 8009, integração com a API Eureka (porta 8008) e Default Media Receiver.
* 🔊 **Descoberta Universal Bluetooth & Speakers (Drivers Nativos Windows):**
  * Detecção baseada diretamente em hardware via propriedades do barramento PnP (`PKEY_Device_EnumeratorName`: `BTHENUM` e `BTHHFENUM`) e varredura do Registro do Windows (`BTHPORT`).
  * Compatibilidade universal com fones e caixas de som de qualquer fabricante: **Haylou, Hi-Lo, Pro, JBL, Edifier, Sony, fones TWS genéricos** e periféricos de áudio sem fio.
  * Silêncio absoluto de sistema: o painel nativo do Windows abre sem nenhuma janela de prompt/conhost piscando (`CREATE_NO_WINDOW = 0x08000000`).
* 🩺 **Console de Diagnóstico & Logs Integrado:**
  * Ícone dedicado de Terminal no cabeçalho do Pulsar Connect para inspecionar em tempo real o histórico persistente de conexão (`pulsar.log`), filtrar por severidade e copiar diagnósticos com um clique.
* 🪟 **Modal Apple Liquid Glass em 4 Categorias:**
  1. 💻 **Este Computador** (Alto-falantes padrão do Windows)
  2. 🔊 **Fones & Speakers Bluetooth** (Detecção universal por hardware)
  3. 📻 **Google Home & Nest** (Caixas inteligentes Google Cast)
  4. 📺 **Smart TVs & Receptores DLNA** (Televisores e receivers de sala)

---

### 🔄 Sistema de Atualização Automática Elegante (OTA Apple-Like)

Mantenha seu Pulsar sempre na última versão sem dor de cabeça:

* **Detecção Silenciosa e Segura:** O app verifica releases através de um manifesto descentralizado `latest.json`, aceitando links diretos de qualquer servidor de distribuição rápida (Dropbox Mirror oficial ativo).
* **Modal de Atualização Seamless:** Interface translúcida com animações fluidas, exibindo as novidades da versão formatadas, cálculo dinâmico de progresso e barra de download elegante.
* **Instalação com Um Clique:** Conclua o download do executável oficial e atualize seu software sem precisar abrir páginas da web ou substituir arquivos manualmente.

---

### 🪟 Mini Player Flutuante Apple Liquid Glass (visionOS Experience)

Precisa de foco total no seu trabalho ou jogo sem abrir mão da sua trilha sonora?

* **Translucidez Dinâmica Multicamada:** Superfície de vidro escuro com desfoque profundo (`backdrop-blur-3xl`) que absorve as cores do seu wallpaper e da capa da música.
* **Luz Especular Superior:** Reflexo de luz físico na borda chanfrada superior, reproduzindo a sensação tátil de uma lente de vidro real.
* **Ambient Capa Glow:** A arte do álbum projeta uma aura luminosa e difusa por trás do vidro em tempo real.
* **Grip Tátil iOS & Movimentação 100% Livre:** Arraste o mini player para qualquer canto da sua área de trabalho com fluidez nativa e sem travamentos no DWM do Windows.
* **Alternância Áudio/Vídeo Compacta:** Alterne entre a capa da faixa e o clipe oficial em miniatura com um único clique.

---

### 🎛️ Controles Nativos na Barra de Tarefas do Windows

Você não precisa parar o que está fazendo nem minimizar sua tela cheia para trocar de música:

* Ao passar o mouse sobre o ícone do Pulsar na barra de tarefas do Windows, surge uma **miniatura interativa** (estilo Spotify).
* Controle instantâneo com botões nativos: **[Favoritar]**, **[Faixa Anterior]**, **[Play/Pause]** e **[Próxima Faixa]**, desenhados com ícones nítidos em alta definição via API Win32 `ITaskbarList3`.

---

### 🎵 Last.fm Scrobbler Integrado e Inteligente

* Conecte sua conta do **Last.fm** nativamente em segundos com fluxo OAuth no navegador padrão via `@tauri-apps/plugin-opener`.
* O motor do Pulsar rastreia sua reprodução em tempo real com **Now Playing dinâmico** e efetua o **Scrobble automático** ao atingir 50% ou 4 minutos da faixa.
* Algoritmo inteligente de extração com fallback em cascata que identifica artistas e títulos mesmo em faixas raras sem metadados convencionais.
* Chaves e tokens isolados com segurança em variáveis de ambiente `.env`.

---

### 📺 Formatos do Player, Telas Ultrawide & Motor Drift Lock A/V

* **Formatos Flexíveis de Tela (`VideoFormatDropdown.svelte`):** Menu suspenso Apple Liquid Glass para alternar entre formatos Widescreen 16:9 (1080p, 2K QHD, 4K UHD), 16:10 Full HD+ (1920×1200), 19.5:9 Alongado, 21:9 Cinema Ultrawide e 32:9 Super Ultrawide.
* **Presets de Escala por Display:** Otimizado para Laptops (~576px), Monitores 21.5"-24" (~768px), 27"-32" (~1024px), Ultrawide 34"-49" (~1200px) e grandes TVs de 32" a 98"+ (`88vw`).
* **Enquadramento `contain` vs `cover`:** Escolha entre visualização integral sem cortes ou preenchimento imersivo sem bordas pretas laterais.
* **Drift Lock A/V Contínuo:** Handshake inicial `'listening'` e sincronização instantânea com `$currentTime`. Correção contínua em tempo real caso a defasagem ultrapasse 300ms, impedindo reprodução fantasma com áudio pausado.
* **Arquitetura Audio-First:** Modo Vídeo estritamente desativado por padrão na inicialização do player para economizar banda e CPU, operando com consumo levíssimo de RAM (~30MB em segundo plano).
* **HUD Global de Escape & Tecla Esc:** Pílula flutuante Liquid Glass (`z-[100]`) com atalho global `Escape` no teclado e botão de cabeçalho para saída instantânea da tela cheia.
* **Glass Layering Protocol:** Stacking context z-index estrito que evita sobreposição do vídeo sobre a gaveta de fila (`QueueDrawer` em `z-[70]`), controles e cabeçalhos.

---

### 👥 Pulsar Social, Notificações em Tempo Real & Sincronização

A música fica muito melhor compartilhada:

* 🔔 **Central de Notificações em Tempo Real (`NotificationCenter.svelte`):** Ícone de sino com badge numérico reativo em gradiente coral/dourado ao lado do perfil. Alertas instantâneos de novos seguidores, playlists favoritadas pela comunidade, mensagens diretas e convites de amizade.
* 🤝 **Follow Social & Amizades Pendentes:** Seguir outro usuário dispara notificação e adiciona automaticamente um pedido pendente de amizade, unificando a rede social com aprovação fluida.
* 🗂️ **Gestão Avançada de Playlists na Sidebar:** Playlists novas e seguidas posicionadas no topo, suporte completo a **Fixar Playlist** (`is_pinned`) e **Drag & Drop** com persistência no SQLite e Supabase.
* ☁️ **Sincronização de Playlists Seguidas:** Suas playlists seguidas aparecem na biblioteca, sidebar e perfil com autoria real preservada via Foreign Key com `profiles`.
* ⚡ **Pre-Buffer Cache:** Pré-carregamento contínuo da próxima faixa 20 segundos antes do término da música atual, garantindo transição instantânea sem lacunas de áudio.
* 🚀 **Inicialização Nativa com o Windows (Autostart):** O Pulsar inicia suavemente junto com o sistema através da chave de Registro do Windows (`HKCU\Software\Microsoft\Windows\CurrentVersion\Run`), gerenciada diretamente em Rust.
* 🏷️ **Perfis com TAG Única:** Crie seu perfil e receba uma tag alfanumérica exclusiva (ex: `@seu_nome#7X9A`).
* 💬 **Direct Chat Estilo iMessage:** Converse instantaneamente e compartilhe músicas que seus amigos podem dar Play direto da conversa.
* 👤 **Modo Convidado Offline & Clean Slate:** Contas novas iniciam 100% limpas sem dados mock, com Empty State amigável e opção de uso totalmente local sem necessidade de login.
* 🏛️ **Assinatura Institucional:** Identidade visual e logos em SVG de alta fidelidade da **Lumia** e **VICCS** na tela de abertura respirável (SplashScreen em duas etapas) e no rodapé das configurações.

---

### 📱 Blindagem Total para Monitores Pivotados e Telas Verticais

* Usa um segundo monitor na vertical (9:16) para programar, codar ou ler chats?
* O Pulsar conta com uma malha de layout responsiva onde **nenhum modal vaza**, nenhum botão de confirmação fica escondido e as capas se ajustam harmonicamente à altura da sua janela.

---

### 🏝️ Dynamic Island Desktop Nativa (`DynamicIslandView.svelte`)

* **Pílula Flutuante Apple-Style:** Quando em modo mini-player de áudio, o Pulsar se transforma em uma Dynamic Island compacta com barra de progresso na base e reflexos Liquid Glass.
* **Movimentação Livre & Controles de Janela:** Arraste livremente entre monitores (`drag_window`), acesse o menu de contexto ou recolha direto para a barra de tarefas ou bandeja do sistema (System Tray), com alternância instantânea para o `MiniPlayerView.svelte` em modo vídeo.

---

## 🚀 Onde Baixar?

Você não precisa compilar nem lidar com código para aproveitar o Pulsar.

> [!IMPORTANT]
> **Toda nova versão oficial do instalador (.exe) é publicada diretamente na aba de [Releases do GitHub](https://github.com/pauloviccs/Pulsar/releases).**
>

---

## 📝 Patch Notes: O Que Há de Novo

### 🌟 Versão Atual: `v0.3.0` *(Reconexão Supabase Live, Dynamic Island Transparente, Paginação Completa & Alinhamento OTA)*

* 🔌 **Reconexão Completa ao Supabase Ativo & Integridade da Biblioteca:**
  * **Troca de Projeto & Limpeza Automática:** Cliente frontend (`supabase.ts`, `.env`) e backend Rust (`audio_engine/mod.rs`) reconectados ao projeto ativo `imhktwwrbmtbokrjmvwz`, descartando URLs antigas e limpando cache de sessão inválido em `authStore.ts`.
  * **Paginação Completa (>1.000 Faixas) & Reparo de Playlists:** `syncEngine.ts` e `libraryStore.ts` agora paginam automaticamente bibliotecas e playlists grandes e reidratam playlists que apresentavam `0` faixas locais com flag de migração `pulsar_sync_v3_*`.
  * **Correção Social & Em Alta na Comunidade:** `socialStore.ts` e `authStore.ts` passaram a consultar as colunas reais de perfil (`presence`, `listening_track_title`, `listening_artist`), enquanto as RPCs `get_community_trending_playlists` e `get_user_sync_state` foram endurecidas via `20261128_fix_sync_rpc_and_egress.sql`.
* 🏝️ **Dynamic Island em Janela Dedicada e Fundo Transparente (`?island=1`):**
  * **Zero Bordas Escuras ao Redor da Pílula:** A Dynamic Island agora roda em sua própria janela Tauri transparente sem sombra retangular do sistema (`transparent(true)`, `shadow(false)`, `Color(0,0,0,0)`) e CSS `html.island-transparent`, mantendo a cápsula em formato `rounded-full` com menu de contexto compacto.
  * **Ponte IPC Bidirecional:** Sincronização em tempo real do estado de reprodução entre a janela principal oculta e a janela flutuante (`update_island_state`, `get_island_state`, `island_control`).
* 🔄 **Alinhamento de Versão & OTA Sem Cache Antigo (`v0.3.0`):**
  * Todos os manifestos (`package.json`, `Cargo.toml`, `tauri.conf.json`, `updateStore.ts`) alinhados em `0.3.0`, e `updater.rs` configurado com cabeçalhos `no-cache` para evitar falsos avisos de atualização redundantes.

---

### `v0.2.9` *(Arquitetura Local-First, Recuperação de Senha Segura, Dynamic Island & Otimização de Egress Estilo Spotify)*

* 🔑 **Sistema Completo de Recuperação de Senha (Nativo & In-App):**
  * **Fim do redirecionamento para porta morta (`localhost:3000`):** Infraestrutura do Supabase reconfigurada para roteamento direto ao servidor Axum do Pulsar (`http://localhost:41235/reset-password`).
  * **Página de Redefinição Web Apple Liquid Glass:** Servida nativamente pelo backend Rust embarcado, com validação de tokens hash, verificação de sessão e integração direta com `supabase.auth.updateUser()`.
  * **Fluxo Híbrido In-App no `AuthModal.svelte`:** Caso prefira não usar o navegador, o usuário pode digitar o e-mail e inserir o código de 6 dígitos recebido por e-mail diretamente no aplicativo para definir a nova senha.
  * **Tratamento Defensivo de Erros:** Suporte a rate limit de segurança (HTTP 429) e mensagens amigáveis para links expirados.
* 🏝️ **Dynamic Island Desktop Nativa (Drag & Drop, Minimizar e Bandeja do Sistema):**
  * **Movimentação 100% Livre:** O usuário pode clicar e arrastar a Dynamic Island para qualquer posição da tela ou monitor com movimentação física nativa via API Tauri (`start_dragging()`).
  * **Controles Rápidos de Janela:** Botões dedicados para minimizar para a barra de tarefas ou fechar diretamente para a área de notificação do Windows (System Tray).
* ⚡ **Redução de 99.998% de Egress no Supabase (Arquitetura Local-First Estilo Spotify):**
  * **Check-Before-Fetch:** O app agora consulta uma RPC ultraleve (`get_user_sync_state`) de ~180 bytes para verificar se houve mudanças na nuvem. Se nada mudou, **zero bytes de biblioteca são transferidos**, mantendo o cache SQLite local 100% preservado.
  * **Delta Sync Incremental:** Quando faixas são adicionadas, apenas os deltas (`updated_at > last_sync`) são baixados, dispensando o antigo download maciço de milhares de faixas.
  * **Sincronização Granular de Playlists:** Faixas de playlists só são baixadas para a playlist cujo carimbo `updated_at` sofreu modificação real.
* 🛡️ **Blindagem Anti-Storm & Single-Flight Locks:**
  * Bloqueio estrito de corridas de boot concorrente no `authStore` e `syncEngine` (`activeHydrationPromise`).
  * Cooldown de 25s entre ciclos e intervalo de auto-sync expandido para 30 minutos.
* 🛑 **Circuit Breaker Automático para Quotas & Erros 402:**
  * Ao detectar cota de nuvem esgotada ou instabilidade de rede, o aplicativo suspende chamadas ao Supabase por 15 minutos e opera de forma suave e transparente em modo **100% Offline** utilizando o banco SQLite nativo.
* 🎵 **Estabilidade do Player & Consistência de Estado:**
  * **Curtir Faixas Reativo:** Sincronização imediata do botão de favorito entre modais, gavetas de fila e telas sem perda de estado visual.
  * **Shuffle Fluido:** Correção de travamentos e paradas involuntárias na fila de reprodução aleatória.
  * **Vídeo & Legendas:** Prevenção de alternância indevida entre vídeo e capa, com sincronização precisa de legendas adaptadas às dimensões do player.
* 🚀 **Eliminação de Megalodons Base64 & Timeout 57014:**
  * Projeção explícita de colunas no carregamento de amigos e perfis, dispensando o tráfego em massa de avatares de até 850 KB e sanando de forma definitiva o timeout de banco no módulo social.
* 🔓 **Acesso Local Resiliente no Modo Convidado & Offline:**
  * Usuários deslogados ou operando offline agora visualizam normalmente todas as playlists gravadas localmente no SQLite, erradicando a tela vazia em caso de indisponibilidade de rede.
* 🛠️ **Correção de Chave Estrangeira SQLite (`FOREIGN KEY constraint failed`):**
  * Inserção defensiva com `duration_seconds: 0` na tabela de faixas locais, eliminando a falha de constraint ao alternar favoritos.

---

### `v0.2.8` *(Player de Vídeo Ultrawide, Drift Lock A/V, Glass Layering Protocol & Clean Slate Onboarding)*

* 🖥️ **Formatos e Presets de Display do Player de Vídeo (`VideoFormatDropdown.svelte`):**
  * **Menu em Liquid Glass VisionOS:** Menus suspensos com abas para Tamanho/Display, Proporção e Qualidade.
  * **Resoluções e Proporções Suportadas:** 16:9 Widescreen (1080p, 2K QHD, 4K UHD), 16:10 Full HD+ (1920×1200), 19.5:9 Ultra-Alongado, 21:9 Cinema Ultrawide (3440×1440) e 32:9 Super Ultrawide (5120×1440).
  * **Presets Físicos de Escala:** Calibrados para Laptops (~576px), Monitores 21.5"-24" (~768px), Monitores 27"-32" (~1024px), Ultrawide 34"-49" (~1200px) e TVs 32" até 98"+ (`88vw`).
  * **Modos de Enquadramento:** Alternância entre `contain` (original sem perdas) e `cover` (zoom imersivo sem letterboxing).
  * **Tela Cheia Nativa:** Comando Rust IPC de hardware `toggle_window_fullscreen` sem bordas do Windows.
  * **100% Livre de Emojis:** Interface limpa utilizando exclusivamente ícones vetoriais SVG Lucide.
* 🎧 **Modo Vídeo Desligado por Padrão (Arquitetura Audio-First):**
  * O player inicia estritamente com o Modo Vídeo desligado (`isVideoVisible = false`), operando com pegada ultraleve de ~30MB RAM em segundo plano e sem desperdício de dados.
  * Ativação sob demanda pelo usuário sem hidratação residual forçada pela nuvem.
* 🔒 **Motor de Sincronização Contínua A/V & Drift Lock (`NowPlayingView.svelte`):**
  * Handshake `'listening'` no carregamento do iframe com sincronização imediata com `$currentTime`.
  * Monitoramento de defasagem em tempo real: correção automática se a diferença entre áudio e vídeo passar de 300ms (com throttle de 1.2s para evitar repetições visuais).
  * Heartbeat a cada 1s garantindo bloqueio integral de reprodução de vídeo quando o áudio estiver pausado.
* 🧭 **HUD Global de Saída de Tela Cheia & Tecla Esc (`+layout.svelte`):**
  * Pílula flutuante central no topo da janela em Liquid Glass (`z-[100]`) com atalho global de teclado `Escape` e botão de cabeçalho dedicado.
* 🛡️ **Resolução Definitiva de Stacking Context (Glass Layering Protocol):**
  * Reestruturação completa de z-index: cabeçalho em `z-40 relative`, menu em `z-[60]` com backdrop de proteção `z-[55]`, e gaveta `QueueDrawer` elevada para `z-[70]` ancorada em `bottom-0`.
  * Travamento de altura vertical de viewport (`max-h-[36vh]` a `max-h-[52vh]`) com `overflow-hidden`, impedindo sobreposição dos controles.
* 🗂️ **Gestão Avançada de Playlists na Barra Lateral e Biblioteca:**
  * Playlists novas e seguidas posicionadas automaticamente no topo da lista.
  * Suporte a **Fixar Playlist** (`is_pinned`) e **Drag & Drop** com persistência no SQLite e Supabase.
  * Hidratação em nuvem de playlists seguidas com dados reais do autor original (`profiles`).
* ⚡ **Pre-Buffer Cache & Transição Suave entre Faixas:**
  * Pré-carregamento contínuo da próxima faixa da fila a 20s do término da atual, eliminando pausas e silêncios entre músicas.
* 🧼 **Clean Slate Onboarding & Desacoplamento de Perfis:**
  * Contas novas iniciam 100% limpas sem playlists mock pré-injetadas (`INITIAL_PLAYLISTS = []`) e com Empty State acolhedor em Liquid Glass.
  * Navegação entre perfis desacoplada, eliminando retenção indevida de dados em cache ao voltar para "Meu Perfil".
* 💫 **Redesign Minimalista do Modal de SYNC:**
  * Remoção do texto redundante "SYNC", mantendo anel caústico minimalista.

---

### `v0.2.7` *(Evolução Social, Central de Notificações, SplashScreen Respirável & Autostart Windows)*

* 🔔 **Central de Notificações em Tempo Real (`NotificationCenter.svelte`):**
  * Sino no topo com badge gradiente coral/dourado reativo, popover Apple Liquid Glass e suporte a alertas de novos seguidores, playlists favoritadas, mensagens diretas e convites de amizade.
* 🤝 **Social Follow & Solicitação de Amizade Mútua:**
  * Seguir um usuário agora dispara notificação em tempo real e insere um convite pendente na lista de amizades automaticamente.
* 🚀 **Inicialização com o Sistema Operacional (Windows Registry Autostart):**
  * Configuração nativa em Rust para inicialização automática com o Windows através de `HKCU\Software\Microsoft\Windows\CurrentVersion\Run`.
* ⚡ **Fix Crítico de Overlap e Paginação na "Sua Biblioteca":**
  * Renderização progressiva em fatias de 60 faixas em `TrackList.svelte`, eliminando sobreposição de camadas de GPU no WebView2 ao lidar com milhares de músicas.
* 🌊 **Nova SplashScreen Respirável em 2 Etapas:**
  * Animação suave com Fase 1 (Pulsar) e Fase 2 (Assinatura oficial "Created by Lumia & VICCS").
* 🔐 **Segurança e Isolamento de Dados:**
  * Isolamento de chaves Last.fm em `.env` e segregação estrita multi-contas no SQLite e Supabase.

---

### `v0.2.6` *(Central Home Dashboard & Sidebar Retrátil Liquid Glass)*

* 🏠 **Nova Central Home Dashboard (Página Inicial):**
  * **Hero Banner Monumental:** Capa em alta definição com iluminação difusa reativa, badge dinâmica (*PLAYLIST EM ALTA / DESTAQUE*) e botão primário de ação rápida **"Ouvir Agora"** com 1 clique + suporte ao modo aleatório (*Shuffle*).
  * **Pílulas de Filtro Instantâneas:** Sub-header ágil com `Tudo`, `Música` e `Comunidade`, adaptando o feed sem recarregar a tela.
  * **Grid Rápido 2x4 (Quick Access):** 8 cartões retangulares no topo (com o cartão exclusivo *"Músicas Curtidas"* em gradiente violeta/ciano e suas playlists mais ouvidas) com botão de Play circular verde-esmeralda/ciano flutuante no hover.
  * **Trilhos Horizontais de Descoberta:** Seções em carrossel para *"Mais Ouvidas por Você"* e *"Em Alta na Comunidade"* (com dados de criadores e plays do Supabase).
* 🗂️ **Sidebar Retrátil Liquid Glass (Fim da Rigidez da Barra Lateral):**
  * **Botão `[|]` de Alternância:** Alterne com 1 clique entre o **Modo Expandido (260px)** e o **Modo Compacto (72px)**.
  * **Modo Compacto:** Transforma a barra lateral em uma elegante coluna vertical com as **mini-capas quadradas** das suas playlists com tooltips flutuantes (inspirado no Spotify), liberando quase 200 pixels para o dashboard respirar em qualquer monitor.
  * **Novo Atalho "Início":** Navegue instantaneamente para a Central Home a partir de qualquer visualização.
* ☁️ **Sincronização em Nuvem Supabase Completa (Multi-Dispositivo):**
  * Sincronização em tempo real de playlists, faixas salvas na biblioteca, favoritos, histórico recente e configurações de áudio/player via `syncEngine.ts`.
  * Novas métricas públicas de `play_count` e `likes_count` com a RPC `get_community_trending_playlists`.
* 🔄 **Correção da Checagem de Versão Dinâmica:**
  * O motor Rust agora consulta a versão real do executável em runtime via comando `get_app_version`, eliminando o bug que travava o aplicativo em `v0.2.2` e disparava toasts indevidos.

---

### `v0.2.5` *(Estabilidade Total de Smart TVs & Descoberta Universal)*

* 📺 **Blindagem & Estabilização de Conexões com Smart TVs (LG WebOS, Samsung, Sony Bravia):**
  * **Debounce de Volume (220ms):** Arrastar o controle deslizante de volume na barra do player agora amortece requisições em trânsito, acabando com a sobrecarga de chamadas SOAP que derrubava receptores de Smart TVs.
  * **Fim do Spam de Volume no Player:** Removido o envio contínuo a cada segundo de telemetria de volume, deixando o canal de streaming leve e desimpedido.
  * **Auto-Recovery Inteligente do Proxy Local:** Ao alternar para o modo vídeo, o proxy local em Rust detecta e recupera instantaneamente qualquer erro HTTP 403 Forbidden da CDN do YouTube, re-resolvendo o link direto em background sem que a Smart TV pare de tocar.
  * **Transição Serializada de Fila & Retry Anti-Erro 701:** A troca rápida de músicas agora aguarda a conclusão da faixa anterior e aplica retentativa automática com backoff e stop preventivo caso a TV acuse transição de estado pendente.
  * **Isolamento de Falhas no AudioRouter:** Alertas transitórios de transporte não acionam mais o fallback abrupto para o computador; a música continua tocando firme na TV.
* 📡 **Descoberta Universal de Redes Wi-Fi & Receptores DLNA:**
  * Varredura SSDP ampliada com broadcast multi-alvo cobrindo `MediaRenderer:1/2`, `AVTransport:1`, `RenderingControl:1`, `rootdevice`, `dial:1` e `ssdp:all`, integrando Smart TVs Samsung Tizen, Sony, LG, Roku, Fire TV e caixas de som Wi-Fi.
* 🎧 **Detecção Universal de Bluetooth via Drivers Win32:**
  * Reconhecimento aprofundado por hardware via barramento PnP (`PKEY_Device_EnumeratorName`: `BTHENUM` e `BTHHFENUM`) e chaves do Registro do Windows (`BTHPORT`).
  * Suporte total a fones e caixas de som de todas as marcas: **Haylou, Hi-Lo, Pro, JBL, Edifier, Sony, fones TWS genéricos** e periféricos Bluetooth.

---

### `v0.2.4` *(Silenciamento de Janelas de Terminal & Console de Logs)*

* 🩺 **Console de Logs & Diagnóstico Integrado:** Módulo Rust dedicado (`logger.rs`) com persistência em disco (`%APPDATA%/com.pulsar.app/logs/pulsar.log`), buffer circular e modal visual (`LogsModal.svelte`) com busca em tempo real, filtros de severidade e atalho para abrir o arquivo no Explorer.
* 🪟 **Eliminação Completa de Janelas Pretas:** Chamadas de sistema para o painel de pareamento do Windows foram blindadas com a flag Win32 `CREATE_NO_WINDOW = 0x08000000`.
* 🔊 **Filtro WASAPI de Alta Fidelidade:** Exibição exclusiva de dispositivos em estado ativo (`DEVICE_STATE_ACTIVE`) e higienização de nomes duplicados Hands-Free/Stereo.

---

### `v0.2.3` *(Correções de Transporte & Reconexão)*

* ⏯️ **Ajustes de Transporte UPnP:** Refinamento no comando play/pause com mecanismo de fallback seek-based e sincronização dos botões da miniatura da barra de tarefas.

---

### `v0.2.2` *(Pulsar Connect: LG TV, Google Home & JBL Bluetooth)*

* 📡 **Controle Total de Smart TVs (LG WebOS & Samsung Tizen):**
  * **Relógio Mestre Defensivo (Local Master Clock):** Timeline resiliente que avança perfeitamente mesmo com latência da TV.
  * **Avanço Automático de Músicas na TV:** O app detecta o fim exato da música e despacha a próxima da fila automaticamente.
  * **Transições Limpas Anti-Erro 701:** Parada preventiva assíncrona (`stop` com 120ms de estabilização) antes de `SetAVTransportURI`.
  * **Smart Pause com Retomada por Seek:** Fallback automático caso a TV rejeite pausa em fluxos HTTP contínuos.
* 📻 **Integração Google Home & Nest (Google Cast Nativo):**
  * Descoberta rápida via socket mDNS (`UDP 224.0.0.251:5353`) escaneando `_googlecast._tcp.local`.
  * Streaming direto com handshake seguro TLS na porta 8009, Default Media Receiver e controle de volume.
* 🔊 **Speakers JBL, Fones & Bluetooth (Windows CoreAudio API):**
  * Enumeração COM em Rust (`IMMDeviceEnumerator`), permitindo identificar caixas de som da JBL (Flip, Charge, Boombox, Go) e fones Bluetooth pareados com nomes reais.
* 🪟 **Modal Apple Liquid Glass em 4 Categorias:**
  * Categorização inteligente: Computador, Speakers JBL/Bluetooth, Google Home/Nest e Smart TVs DLNA.
* 📦 **Novo Instalador Windows Release v0.2.2:**
  * Executável NSIS otimizado de alta performance: `Pulsar_0.2.2_x64-setup.exe` (21.3 MB).

---

### `v0.2.1` *(Estabilização de Áudio & Adapters)*

* 🛠️ **Refatoração do AudioRouter:**
  * Estruturação da arquitetura de múltiplos targets de áudio com interface `AudioOutputTarget`.
  * Suporte a scanner extensível e transições suaves entre saídas locais e remotas.

---

### `v0.2.0` *(Sistema de Auto-Update Integrado & OTA)*

* 🔄 **Atualizador Automático Elegante:**
  * Notificações seamless de novas versões disponíveis através de `latest.json`.
  * Modal visual no padrão Apple com visualização de patch notes, velocidade de transferência e barra de progresso.
  * Suporte a links diretos de qualquer servidor de distribuição rápida sem restrição ao GitHub.

---

### `v0.1.2` *(Multi-Platform Import & Acoustic Matching)*

* 🟢 **Importação Universal Spotify & YouTube Music:**
  * Suporte a links de faixas, playlists e álbuns do Spotify (`open.spotify.com`) e YouTube Music (`music.youtube.com`).
  * Motor Rust com integração oficial à Spotify Web API (Client Credentials Flow com cache inteligente de token).
  * Algoritmo de correspondência acústica por duração (casamento de metadados do Spotify com extração de áudio via `yt-dlp`).
* 🎨 **Botões Rápidos com Cores Temáticas Dedicadas:**
  * Botão **Coral** para YouTube e botão **Verde Oficial** para Spotify na Sidebar e no Header superior, proporcionando acesso rápido contextual.
* ⚙️ **Gerenciador de Credenciais Spotify Web API:**
  * Configuração nas preferências (`Configurações > Integrações`) e *Inline Setup Card* no próprio modal de importação com retentativa automática.
* 📋 **Ergonomia & Correção de Input:**
  * Botão de colar desacoplado em cápsula flex lateral externa, eliminando cortes de texto em URLs longas.

---

### `v0.1.1` *(Liquid Glass & Taskbar Revolution)*

* 🪟 **Novo Mini Player Apple Liquid Glass:** Redesign total visionOS, destravamento no DWM e ambient glow adaptativo.
* 🎛️ **Controles na Barra de Tarefas do Windows (Taskbar Preview):** Miniatura com 4 botões nativos via Win32 `ITaskbarList3`.
* 🎵 **Correção Definitiva do Last.fm:** Sincronização em tempo real das stores com o motor de áudio e fallback inteligente de artista.
* 📐 **Blindagem Contra Quebras Verticais:** Modais com teto de altura rígido (`max-h-[88vh]`) e cabeçalho elástico.

---

## 🗺️ Roadmap de Funcionalidades

| Recurso / Funcionalidade | Status | Categoria |
| --- | :---: | --- |
| **Streaming & Busca Instantânea sem Anúncios** | ✅ Pronto | Áudio & Core |
| **Importação Rápida Spotify, YouTube & YT Music** | ✅ Pronto | Biblioteca & Importação |
| **Casamento Acústico por Duração & Metadados** | ✅ Pronto | Engine de Áudio |
| **Mini Player Flutuante Apple Liquid Glass** | ✅ Pronto | Interface & Desktop |
| **Controles na Barra de Tarefas do Windows (Taskbar)** | ✅ Pronto | Integração Windows |
| **Scrobble Automático no Last.fm & Now Playing** | ✅ Pronto | Serviços Conectados |
| **Formatos do Player: Ultrawide, Super Ultrawide & TVs** | ✅ Pronto | Vídeo & Display |
| **Motor de Sincronização Contínua A/V & Drift Lock** | ✅ Pronto | Engine de Áudio |
| **HUD de Escape em Tela Cheia & Tecla Esc** | ✅ Pronto | Interface & Desktop |
| **Central de Notificações em Tempo Real (Sino com Badge)** | ✅ Pronto | Social & Presença |
| **Perfis Sociais com Tags (#) e Status em Tempo Real** | ✅ Pronto | Social & Presença |
| **Gestão de Playlists (Pin no Topo, Drag & Drop e Sincronização)** | ✅ Pronto | Biblioteca & Playlists |
| **Pre-Buffer Cache & Transição Suave entre Faixas** | ✅ Pronto | Engine de Áudio |
| **Inicialização Nativa com o Windows (Autostart HKCU)** | ✅ Pronto | Integração Windows |
| **Estúdio de Recorte 1:1 de Capas de Playlist** | ✅ Pronto | Personalização |
| **Suporte Nativo a Monitores Verticais / Telas Retrato** | ✅ Pronto | UI / Responsividade |
| **Pulsar Connect: Smart TVs & DLNA (Volume Debounced & Auto-Recovery)** | ✅ Pronto | Conectividade & Áudio |
| **Pulsar Connect: Google Home & Nest (Google Cast V2)** | ✅ Pronto | Conectividade & Áudio |
| **Pulsar Connect: Descoberta Universal Bluetooth & Wi-Fi (Win32 PnP)** | ✅ Pronto | Conectividade & Áudio |
| **Console de Diagnóstico & Logs Integrado (Disco & UI)** | ✅ Pronto | Sistema & Diagnóstico |
| **Sistema de Atualizações Automáticas (OTA Apple-Like)** | ✅ Pronto | Sistema & Lifecycle |
| **Equalizador Paramétrico de 10 Bandas com Presets** | ⏳ Em Breve | Qualidade de Som |
| **Letras Sincronizadas em Tempo Real (Estilo Karaokê)** | ⏳ Em Breve | Experiência Visual |
| **Cache Inteligente para Modo 100% Offline** | ⏳ Planejado | Performance |
| **Discord Rich Presence Dinâmico e Detalhado** | ⏳ Planejado | Integrações |
| **Seletor de Temas Personalizados Liquid Glass (OLED, Frost, Neon)** | ⏳ Planejado | Customização |

---

## 🛠️ Tecnologia de Ponta

O Pulsar foi projetado para quem valoriza arquitetura limpa e performance pura:

* **Engine Desktop:** [Tauri v2](https://tauri.app/) (Rust 2021) — binário compilado nativo, seguro e incrivelmente leve.
* **Pulsar Connect:** Protocolo Google Cast V2 com TLS via mDNS (`224.0.0.251:5353`), SOAP UPnP/DLNA AVTransport v1.0 com retentativa defensiva, proxy local Axum com Auto-Recovery anti-403 e drivers Win32 PnP (`BTHENUM`/`BTHHFENUM`) combinados à Windows CoreAudio API (`IMMDeviceEnumerator`).
* **Camada de Interface:** [Svelte 5](https://svelte.dev/) com Runas reativas (`$state`, `$derived`, `$effect`).
* **Design & Estilo:** [Tailwind CSS v4](https://tailwindcss.com/) com paleta calibrada Liquid Glass.
* **APIs de Dados:** [Spotify Web API](https://developer.spotify.com/documentation/web-api) (Client Credentials) e extração de streaming via [yt-dlp](https://github.com/yt-dlp/yt-dlp).
* **Nuvem & Sincronização:** [Supabase](https://supabase.com/) com canais WebSockets para presença e mensagens em tempo real.
* **Sistema de Atualização:** Resolução de releases via `latest.json` com download direto e verificação assíncrona.
* **Ícones:** [Lucide Icons](https://lucide.dev/) com estilo linear moderno.

---

<div align="center">
  <sub>Criado com paixão por música e código. Distribuído sob a Licença MIT.</sub>
  <br/>
  <sub>© 2026 Pulsar Team • <a href="https://github.com/pauloviccs/Pulsar">github.com/pauloviccs/Pulsar</a></sub>
</div>
