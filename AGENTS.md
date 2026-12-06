# AGENTS.md

## Project

«Доживём» (`getby`) — local-first Android budgeting app: daily budget, fridge inventory, AI meal/activity plans, cat mascot. The client is Qt 6 / QML / C++23; the server will be C++23 + Oat++ + PostgreSQL.

Current repo state: domain library, HTML prototype, and all four Qt Quick rooms under `ui/` (living room, kitchen, study, balcony) with demo data and animated transitions. Domain binding, Android packaging, and the server are not started yet — do not assume those layers exist.

## Sources of truth

- `docs/modules/ROOT/pages/spec.adoc` — canonical scope and stack. Change scope here first.
- `docs/modules/ROOT/pages/decisions.adoc` — dated decision log.
- `docs/modules/ROOT/pages/development.adoc` — build details.
- `HANDOFF.md` — current state, open UI work, next steps.
- `prototype/` — disposable visual reference, not shipped code.

Language split: docs are Russian AsciiDoc; **all code comments are English**. Do not add Russian comments to C++, shell, or CMake. Product strings stay Russian.

## Commands

```bash
cmake -S . -B build/cmake -DCMAKE_BUILD_TYPE=Debug -DGETBY_BUILD_UI=ON
cmake --build build/cmake -j
ctest --test-dir build/cmake --output-on-failure

# focus one suite (doctest)
./build/cmake/libs/domain/tests/getby_domain_tests --test-case="Money:*"

# run the Qt Quick app / capture one frame headlessly
# GETBY_SCREEN=room|fridge|board|plan, GETBY_OVERLAY=fridge|board|plan
./build/cmake/ui/getby_app
QT_QPA_PLATFORM=offscreen QT_QUICK_BACKEND=software \
  GETBY_SCREENSHOT=/tmp/getby-room.png ./build/cmake/ui/getby_app
```

- Always configure into `build/cmake`. Never configure at the repo root; `build/docs` belongs to Antora.
- Clean rebuild: `rm -rf build/cmake`.
- Add new test sources to `libs/domain/tests/CMakeLists.txt`. `tests/main.cpp` already defines `DOCTEST_CONFIG_IMPLEMENT_WITH_MAIN`; do not add a second main.
- System Qt is 6.11.2; the target minimum is 6.8 LTS. `libs/domain` builds without Qt; `GETBY_BUILD_UI=OFF` skips the UI.
- QML files live under `ui/` in the `GetBy` module. Resource URLs are `qrc:/qt/qml/GetBy/...`; the room image is `ui/assets/room.png`.
- Warnings are enabled (`-Wall -Wextra -Wpedantic -Wshadow`); keep the build warning-free.

## Domain conventions

- Money only through `getby::domain::Money`, integer kopecks (`std::int64_t`). Never `float`/`double`.
- `libs/domain` is pure C++: no Qt/QML, network, SQLite, or UI includes.
- Invalid input returns `std::expected<T, E>`; error enums live in `include/getby/domain/errors.hpp`. Invariant violations and arithmetic overflow throw.
- Tests first for money/budget rules; cover zero, negative, and overflow cases.
- Public headers live in `include/getby/domain/`; implementations in `src/`.
- The project is C++23 (minimum GCC 14 / Clang 18). `std::expected` is the default for fallible input; do not reintroduce `std::optional` as an error channel.

## UI conventions

- Entry point: `ui/Main.qml`; colors/fonts/sizes live in the `Theme` singleton.
- Display font is Ark Pixel 12px (subset) at 12/24/36px. Never reintroduce Pixelify Sans: it lacks Cyrillic `О`/`П`, so Qt/browser fall back and the heading looks broken.
- Buttons use `PixelButton`: default height 40, hard 3px shadow, pressed offset and primary variant. Room nav buttons are 116/114 wide.
- Surfaces use `PixelPanel`: solid face, 2px ink border, opaque 3px offset shadow, zero radius. No rounded corners or blurred shadows anywhere; `Theme.radius` is 0 on purpose.
- A room is a scene, not a full-screen panel: a full-bleed background plus `Hotspot` objects and a bottom `QuickBar`. Detail tools live in `ui/overlays/` and open over the scene; never make a room screen a panel again.
- Swipe between rooms uses the prototype protocol: `|dx| >= 56` and `|dx| > |dy| * 1.4`, then step the room cycle in `Main.qml`.

## Product constraints

- Android only: no iOS, desktop, Google Play, or App Store.
- Distribution: RuStore + direct APK. The app is free; the subscription is sold on the website via YooKassa, and the app receives a `gby_live_...` key. Do not add RuStore Pay SDK.
- External payment must be declared in RuStore Console (moderation rules 9.1). Subscription UI must show price, period, first charge, auto-renewal, and cancellation.
- DeepSeek/provider keys are server-side only; never put them in the client or repo.
- Local transactions and fridge data stay on the device; only minimal context goes to AI.
- AI is proposal-only: money and inventory change after domain validation and user confirmation.

## Docs / Antora

- Antora reads content from git: commit doc changes before building the site, or the HTML will not include them. The canonical remote is `github.com/Artem535/getby`.
- Build after that:

```bash
npx --package @antora/cli@3.1 --package @antora/site-generator@3.1 antora antora-playbook.yml
```

- Add new pages to `docs/modules/ROOT/nav.adoc`; cross-link with `xref:page.adoc[text]`.

## Other

- `dev/open-design/` is optional design-tool scratch (Open Design + OpenCode), not part of the app build. `app/`, `.od/`, and `docker/.env` are ignored. `run.sh` expects a source checkout, Node 24 in `~/.local/node24`, and OpenCode v1 in `~/.local/share/open-design/opencode-v1` (OpenCode v2 removed `--dir`/`--pure`).
- The workspace is imported into tfe-code (`.tfe-code/`, ObjectBox index). Edit QML/C++ through `tfe-code context`/`apply` rather than rewriting whole files; run `tfe-code sync` after any external edit. `.tfe-codeignore` limits the managed tree; `prototype/` HTML is not a supported language and is edited as a plain file.
- No formatter or linter is configured. Match the surrounding style instead of introducing a new tool.
