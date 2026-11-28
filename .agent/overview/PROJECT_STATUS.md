# Project Overview

## Project Name
Pulsar (`VICCS_Pulsar` / `VICCS_Lumia/VICCS_Pulsar`)

## Description
Pulsar é um player desktop de streaming de áudio e vídeo para Windows 10 e 11, projetado sob arquitetura híbrida *Local-First* e linguagem visual espacial em **Ilhas Flutuantes (Floating Islands HUD)** com estética **Apple Liquid Glass**. O aplicativo indexa e reproduz áudio e vídeo a partir de links do YouTube, YouTube Music e Spotify (faixas avulsas, álbuns e playlists completas), sem anúncios e com consumo reduzido de recursos em segundo plano.

Localização do workspace: `g:\GitHub\Vibecoding\VICCS_Git\VICCS_Lumia\VICCS_Pulsar`.

Estado atual de versão e distribuição:
- Manifestos de pacote (`package.json`, `src-tauri/Cargo.toml`, `src-tauri/tauri.conf.json`), fallback em `src/lib/stores/updateStore.ts` e manifesto OTA (`latest.json`): **`0.3.0`** (*"Pulsar v0.3.0 - Mini-player Dynamic Island Era!"*).
- Destaques recentes consolidados no código (`v0.3.0`):
  1. **Reconexão ao Supabase Ativo (`imhktwwrbmtbokrjmvwz`):** `.env`, `src/lib/api/supabase.ts` e `src-tauri/src/audio_engine/mod.rs` atualizados para o projeto Supabase vivo, ignorando URLs residuais do projeto antigo (`qbkilavbwtkqtdsmqaxk`), além de limpeza automática de perfil em cache (`pulsar_cached_profile`) quando não há sessão ativa em `authStore.ts`.
  2. **Hardening de RPCs & Correções Sociais/Sync (`20261128_fix_sync_rpc_and_egress.sql`):** RPCs `get_community_trending_playlists` e `get_user_sync_state` convertidas para `SECURITY INVOKER` com `search_path = public` e checagem `auth.uid() = p_user_id`; `socialStore.ts` e `authStore.ts` corrigidos para ler as colunas reais do banco (`presence`, `listening_track_title`, `listening_artist`); `syncEngine.ts` e `libraryStore.ts` atualizados com paginação acima de 1000 faixas, reparo de playlists sem faixas locais e flag de migração `pulsar_sync_v3_*`.
  3. **Dynamic Island em Janela Popup Dedicada e Transparente:** `src-tauri/src/commands/mod.rs` cria/exibe janela isolada `"dynamic-island"` (`WebviewUrl::App("?island=1".into())`, `transparent(true)`, `decorations(false)`, `shadow(false)`, `always_on_top(true)`), combinada com `html.island-transparent` (`src/app.html` + `src/app.css`), props `isPopupWindow` em `DynamicIslandView.svelte` e ponte de estado IPC (`update_island_state`, `get_island_state`, `island_control`) em `src/routes/+page.svelte` e `src-tauri/src/lib.rs`.
  4. **Atualizador OTA Sem Cache Stale & Alinhamento `0.3.0`:** `src-tauri/src/updater.rs` envia cabeçalhos `Cache-Control: no-cache, no-store, must-revalidate` e `Pragma: no-cache`; todos os manifestos e `updateStore.ts` alinham a versão instalada em `0.3.0`.
  5. **Recuperação de Senha Nativa e Híbrida (Axum + In-App OTP):** Servidor Axum embarcado (`http://localhost:41235/reset-password` servindo `reset_password.html`) + fluxo in-app com código OTP de 6 dígitos no `AuthModal.svelte`.
  6. **Pulsar Connect & Áudio Multi-Dispositivo / Vídeo Ultrawide:** Descoberta e transmissão para Smart TVs UPnP/DLNA, Google Home/Nest (mDNS + Cast TLS 8009), Bluetooth/WASAPI via CoreAudio (`IMMDeviceEnumerator`) e presets ultrawide com Drift Lock A/V.

## Tech Stack
- **Languages:** Rust (edition 2021), TypeScript (`~6.0.3`), Svelte 5 (`^5.56.3`, Runes: `$state`, `$derived`, `$effect`), SQL (SQLite 3 WAL & PostgreSQL Supabase)
- **Frameworks:** Tauri v2 (`@tauri-apps/api ^2`, `@tauri-apps/cli ^2`, `tauri-plugin-single-instance`, `tauri-plugin-opener`), SvelteKit 2 (`@sveltejs/kit ^2.65.1` em modo SPA com `@sveltejs/adapter-static ^3.0.10`), Tailwind CSS v4 (`tailwindcss ^4.3.3`, `@tailwindcss/vite ^4.3.3`)
- **Backend Rust Crates:** `axum 0.8.9`, `tokio 1.53.1`, `reqwest 0.13.5`, `rusqlite 0.40.2` (`bundled`), `tower-http 0.7.1`, `tokio-native-tls 0.3.1`, `native-tls 0.2.18`, `uuid 1.26.1`, `chrono 0.4`, `windows 0.58` (Win32 Shell, CoreAudio, PropertiesSystem, Gdi), `winreg 0.55`
- **Frontend Tools & Libraries:** Vite (`^8.0.16`), `svelte-check` (`^4.6.0`), `@supabase/supabase-js` (`^2.116.0`), `@lucide/svelte` (`^1.43.0`) / `lucide-svelte` (`^1.0.1`), `yt-dlp` (sidecar Windows x86_64 em `src-tauri/bin/`)
- **Services:** SQLite Local-First (`%LOCALAPPDATA%/com.pulsar.app/pulsar.db`) + Spotify Web API (Client Credentials Flow) + YouTube / YouTube Music (`yt-dlp` + proxy HTTP Range 206 na porta `41235`) + Supabase (`imhktwwrbmtbokrjmvwz` — Auth, PostgreSQL, RLS, Realtime WSS, RPCs) + Last.fm API 2.0 Audioscrobbler
- **Distribution:** Artefatos `0.3.0` compilados em `src-tauri/target/release/`: `tauri-app.exe`, `bundle/nsis/Pulsar_0.3.0_x64-setup.exe` e `bundle/msi/Pulsar_0.3.0_x64_en-US.msi`

## Folder Structure
- ```text
VICCS_Pulsar/ (g:\GitHub\Vibecoding\VICCS_Git\VICCS_Lumia\VICCS_Pulsar)
├── .agent/ (Cortex: contexto, memória e diretrizes)
│   ├── assets/ (Arquivos .ai, PNGs, SVGs e vídeos de referência)
│   ├── context/ (14 documentos técnicos: arquitetura, stack, schema, Spotify, YouTube, egress, áudio e frontend)
│   ├── fixes/ (Registros visuais de correções, ex: egress.171026.0.2.8)
│   ├── guidelines/ (code_style.md, i18n.md, ui_ux.md e coverarts/)
│   ├── implementation-plans/ (plano_implementacao_egress_local_first.md, pulsar_v027_implementation_plan.md, pulsar_v028_implementation_plan.md)
│   ├── logs/ (Logs de auditoria e depuração de runtime: 0 a 14)
│   ├── memory/ (active_task.md, changelog.md, todos.md)
│   ├── overview/ (PROJECT_STATUS.md)
│   ├── references/ (Pulsar.pur)
│   ├── releases/ (RELEASE_v0.2.6.md a RELEASE_v0.2.9.md)
│   ├── visual-rework/ (LIQUID_GLASS_SPEC.md, VisualRework_References.md e packs LiquidGlass/)
│   └── CHANGELOG_v0.2.9.md
├── assets/ (Assets públicos de marca para GitHub)
├── build/ (Output estático SPA gerado pelo Vite/SvelteKit)
├── docs/audio/ (CURRENT_STATE.md, INTEGRATIONS_RESEARCH.md, OUTPUT_ABSTRACTION.md)
├── scripts/ (Scripts utilitários de build/ícones)
├── src/
│   ├── lib/
│   │   ├── api/
│   │   │   ├── supabase.ts (Cliente Supabase e helper getSupabase)
│   │   │   └── tauri.ts (Wrappers IPC safeInvoke / safeListen)
│   │   ├── audio/
│   │   │   ├── AudioRouter.ts (Gerenciador e chaveador de saídas de áudio)
│   │   │   ├── types.ts (Interfaces AudioOutputTarget e DeviceInfo)
│   │   │   ├── discovery/ (castScanner.ts, systemAudioScanner.ts, upnpScanner.ts)
│   │   │   └── targets/ (BluetoothOutputTarget.ts, CastOutputTarget.ts, LocalOutputTarget.ts, UpnpOutputTarget.ts)
│   │   ├── components/ (30 componentes Svelte 5)
│   │   │   ├── AuthModal.svelte
│   │   │   ├── BottomPlayerBar.svelte
│   │   │   ├── DeletePlaylistModal.svelte
│   │   │   ├── DirectChatModal.svelte
│   │   │   ├── DynamicIslandView.svelte
│   │   │   ├── EditPlaylistModal.svelte
│   │   │   ├── EditProfileModal.svelte
│   │   │   ├── GlobalAudioEngine.svelte
│   │   │   ├── HeroSlider.svelte
│   │   │   ├── HomeDashboard.svelte
│   │   │   ├── LinkInputModal.svelte
│   │   │   ├── LogsModal.svelte
│   │   │   ├── MiniPlayerView.svelte
│   │   │   ├── NewPlaylistModal.svelte
│   │   │   ├── NotificationCenter.svelte
│   │   │   ├── NowPlayingView.svelte
│   │   │   ├── PlaylistGrid.svelte
│   │   │   ├── PulsarCaptcha.svelte
│   │   │   ├── PulsarConnectModal.svelte
│   │   │   ├── QueueDrawer.svelte
│   │   │   ├── SettingsView.svelte
│   │   │   ├── Sidebar.svelte
│   │   │   ├── SocialDrawer.svelte
│   │   │   ├── SplashScreen.svelte
│   │   │   ├── TopProfileButton.svelte
│   │   │   ├── TrackList.svelte
│   │   │   ├── UpdateModal.svelte
│   │   │   ├── UpdateToast.svelte
│   │   │   ├── UserProfileView.svelte
│   │   │   └── VideoFormatDropdown.svelte
│   │   ├── i18n/ (index.ts, types.ts e locales/: pt-BR, en, es, zh-CN, ja, ko)
│   │   ├── services/ (lastfm.ts, logger.ts, syncEngine.ts)
│   │   ├── stores/ (authStore.ts, libraryStore.ts, notificationStore.ts, playerStore.ts, socialStore.ts, updateStore.ts)
│   │   ├── utils/ (soundEffects.ts)
│   │   └── types.ts
│   ├── routes/ (+layout.svelte, +layout.ts, +page.svelte)
│   ├── app.css
│   └── app.html
├── src-tauri/
│   ├── bin/ (Sidecar yt-dlp para Windows x86_64)
│   ├── capabilities/ (Permissões Tauri v2)
│   ├── icons/ (Ícones Win32, tray e instaladores)
│   ├── src/
│   │   ├── audio_devices.rs (Enumeração COM CoreAudio IMMDeviceEnumerator)
│   │   ├── audio_engine/mod.rs (Servidor Axum :41235, HTTP Range 206, auto-recovery e /reset-password)
│   │   ├── cast/mod.rs (Google Cast v2 mDNS UDP 5353 e TLS 8009)
│   │   ├── commands/mod.rs (Comandos IPC Tauri: biblioteca, player, janela, cast, UPnP, autostart, logs)
│   │   ├── db/mod.rs (SQLite WAL: tracks, playlists, playlist_tracks, favorites, playback_state, settings)
│   │   ├── link_resolver/mod.rs (Detecção e resolução de links YouTube/Spotify)
│   │   ├── logger.rs (Persistência de logs em disco)
│   │   ├── main.rs (Entrypoint GUI Windows)
│   │   ├── lib.rs (Setup Tauri, system tray, single-instance, autostart e registro de handlers)
│   │   ├── reset_password.html (Página web Liquid Glass para recuperação de senha)
│   │   ├── spotify/mod.rs (Cliente Spotify Web API)
│   │   ├── taskbar.rs (Miniatura Win32 ITaskbarList3)
│   │   ├── updater.rs (Download e execução de atualizador OTA)
│   │   ├── upnp/mod.rs (SSDP discovery e controle SOAP AVTransport)
│   │   └── youtube/mod.rs (Extração via yt-dlp)
│   ├── target/release/ (tauri-app.exe, bundle/nsis/, bundle/msi/)
│   ├── Cargo.toml
│   └── tauri.conf.json
├── static/ (Ícones, SVGs do Pulsar e logos criados por Lumia/VICCS)
├── supabase/
│   ├── backup/ (Scripts .cjs, SQL e dumps JSON de backup)
│   ├── logs/0/supabase.log
│   ├── migrations/
│   │   ├── 20261017_delta_sync.sql (Trigger updated_at, índices e RPC get_user_sync_state)
│   │   └── 20261128_fix_sync_rpc_and_egress.sql (Hardening RPCs sync/trending e search_path)
│   └── schema.sql (Schema principal + RLS + RPCs get_community_trending_playlists e increment_playlist_play)
├── .env.example
├── latest.json
├── package.json
├── README.md
├── svelte.config.js
├── tsconfig.json
└── vite.config.js
```

## Key Files
- `src-tauri/src/lib.rs` & `src-tauri/src/commands/mod.rs`: Registro dos comandos IPC Tauri v2, estado compartilhado da Dynamic Island (`IslandSharedState`), criação/controle da janela transparente `"dynamic-island"`, System Tray (`Ocultar Dynamic Island ao Minimizar`), single-instance e autostart Windows.
- `src-tauri/capabilities/default.json`: Permissões ACL Tauri v2 abrangendo `"main"` e `"dynamic-island"` (`core:window:allow-hide`, `allow-show`, `allow-minimize`, `allow-start-dragging`, etc.).
- `src-tauri/src/db/mod.rs`: Motor SQLite 3 (WAL) com tabelas `tracks`, `playlists`, `playlist_tracks`, `favorites`, `playback_state` e `settings`, além de migrações automáticas.
- `src-tauri/src/audio_engine/mod.rs` & `src-tauri/src/reset_password.html`: Servidor Axum local (`127.0.0.1:41235`) responsável por streaming HTTP 206 Range, fallback Supabase atualizado (`imhktwwrbmtbokrjmvwz`) e rota web `/reset-password`.
- `src/lib/components/DynamicIslandView.svelte`, `src/lib/components/MiniPlayerView.svelte` & `src/routes/+page.svelte`: Modo `?island=1` em janela dedicada transparente com ponte IPC de estado/controles e modo vídeo compacto.
- `src/lib/services/syncEngine.ts` & `src/lib/stores/libraryStore.ts`: Sincronização híbrida Local-First com Supabase (`get_user_sync_state`, Delta Sync, paginação >1000 faixas, reparo de playlists sem faixas locais, flag `pulsar_sync_v3_*` e Circuit Breaker de 15min).
- `src/lib/stores/authStore.ts`, `src/lib/stores/socialStore.ts` & `src/lib/components/AuthModal.svelte`: Autenticação Supabase com limpeza de cache zumbi, mapeamento de colunas de presença/música (`presence`, `listening_track_title`, `listening_artist`), perfis `@username#tag` e OTP/recuperação de senha.
- `src/lib/audio/AudioRouter.ts`: Roteamento dinâmico entre saída local, Bluetooth/WASAPI, Google Cast e UPnP/DLNA.
- `src/lib/components/NowPlayingView.svelte` & `src/lib/components/VideoFormatDropdown.svelte`: Player expandido com Drift Lock A/V, formatos de tela e saída global por `Escape`.
- `src-tauri/src/updater.rs`, `src/lib/stores/updateStore.ts` & `latest.json`: Atualizador OTA `0.3.0` com headers `no-cache`/`no-store` contra CDN/cache de manifesto.

## Current Features Implemented
1. **Reprodução Local-First & Streaming Proxy:** Extração via sidecar `yt-dlp` e servidor Axum (`41235`) com HTTP 206 Range, cache de stream, pre-buffer e estado restaurável em SQLite.
2. **Importação Multi-Plataforma:** Suporte a links de faixas, álbuns e playlists do YouTube, YouTube Music e Spotify (Client Credentials Flow + casamento por duração).
3. **Dynamic Island em Janela Transparente & Mini-Player:** Pílula flutuante em janela Tauri separada (`?island=1`, `transparent(true)`, `shadow(false)`, `rounded-full`) com drag nativo, controles de reprodução via IPC, menu de contexto inline e minimização para barra de tarefas ou System Tray, além de `MiniPlayerView.svelte` para vídeo compacto.
4. **Pulsar Connect (Multi-Dispositivo):** Descoberta e envio para Smart TVs UPnP/DLNA, Google Home/Nest (Cast v2) e fones/caixas Bluetooth via CoreAudio/PnP.
5. **Social, Notificações & Scrobbling:** Perfis `@username#tag`, amizades e presença corrigidas contra o schema Supabase vivo, seguidores, chat direto, `NotificationCenter.svelte` com som via Web Audio (`soundEffects.ts`), playlists seguidas/fixadas/reordenáveis e Last.fm scrobbling.
6. **Recuperação de Senha Híbrida & Delta Sync Escalável:** Redefinição via Axum (`/reset-password`) ou OTP in-app, sincronização incremental com paginação completa (`user_library_tracks` e `cloud_playlist_tracks`) e Circuit Breaker offline.
7. **Integração Windows & Atualização OTA `0.3.0`:** Controles na miniatura da barra de tarefas (`ITaskbarList3`), autostart no Registro (`HKCU\...\Run`), console de logs em disco e atualizador OTA com cache-busting via `latest.json`.
8. **Internacionalização (i18n):** Suporte a 6 idiomas (`pt-BR`, `en`, `es`, `zh-CN`, `ja`, `ko`).

## Work-in-Progress & Known Gaps
- **URL do Instalador no Manifesto OTA (`latest.json`):** `latest.json` (`"version": "0.3.0"`) ainda aponta `"url"` para o link antigo do Dropbox (`Pulsar_0.2.9_x64-setup.exe`); após subir o novo `src-tauri/target/release/bundle/nsis/Pulsar_0.3.0_x64-setup.exe`, atualizar a URL pública em `latest.json`.
- **Avisos Supabase Auth:** `get_advisors` indica verificação pendente para habilitar proteção de senhas vazadas (*Leaked Password Protection*) no painel Auth do Supabase.

## Known TODOs / Roadmap
- Publicar o instalador `Pulsar_0.3.0_x64-setup.exe` e atualizar a URL final em `latest.json`.
- **Letras Sincronizadas em Tempo Real** (modo karaokê).
- **Equalizador Paramétrico de 10 Bandas** com presets acústicos.
- **Cache Offline Inteligente** para download local explícito de faixas/playlists.
- **Discord Rich Presence Dinâmico** via IPC nativo.
