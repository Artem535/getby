# «Доживём» (getby)

Локальный помощник по бюджету для Android: дневной лимит трат, что лежит в
холодильнике, предложения по еде и активности, кот-маскот.

Приложение бесплатное. Подписка продаётся на сайте, в приложение вводится ключ
`gby_live_...`; витрина — RuStore и прямой APK. Данные о тратах и продуктах
остаются на устройстве.

## Что уже есть

| Слой | Состояние |
| --- | --- |
| `libs/domain` | `Money`, `DailyBudget`, `Transaction`. C++23, ошибки ввода — `std::expected`, тесты doctest зелёные. |
| `ui/` | Qt Quick: четыре комнаты (гостиная, кухня, кабинет, балкон) с переходами и анимациями. Данные пока демонстрационные. |
| `prototype/` | HTML-макет и исходные ассеты, дизайн-референс, в сборку не входит. |
| `docs/` | Antora + AsciiDoc, русский язык. |

Сервера, SQLite-персистентности и Android-пакета ещё нет.

## Сборка

Требования: CMake 3.24+, компилятор с C++23 (GCC 14+ или Clang 18+), Qt 6.8+ для
интерфейса. Домен собирается без Qt.

```bash
cmake -S . -B build/cmake -DCMAKE_BUILD_TYPE=Debug -DGETBY_BUILD_UI=ON
cmake --build build/cmake -j
ctest --test-dir build/cmake --output-on-failure

./build/cmake/ui/getby_app
```

`-DGETBY_BUILD_UI=OFF` собирает только домен и тесты. Конфигурировать только в
`build/cmake`: `build/docs` принадлежит Antora.

Отдельная проверка домена и кадр интерфейса без экрана:

```bash
./build/cmake/libs/domain/tests/getby_domain_tests --test-case="Money:*"

QT_QPA_PLATFORM=offscreen QT_QUICK_BACKEND=software \
  GETBY_SCREEN=board GETBY_SCREENSHOT=/tmp/getby-board.png \
  ./build/cmake/ui/getby_app
```

`GETBY_SCREEN` принимает `room`, `fridge`, `board`, `plan`; `GETBY_SMOKE=1`
проверяет, что QML загрузился, и выходит через 600 мс.

## Структура

```
CMakeLists.txt
libs/domain/            # чистый C++, без Qt
  include/getby/domain/ # Money, DailyBudget, Transaction, errors
  src/
  tests/                # doctest
ui/                     # Qt Quick, QML-модуль GetBy
  Main.qml
  theme/Theme.qml       # singleton: цвета, шрифты, размеры
  components/           # PixelButton, PaperNote, FoodCard, ExpiryChip
  screens/              # RoomScreen, FridgeScreen, BoardScreen, PlanScreen
prototype/              # HTML-макет, ассеты, лицензии паков
docs/                   # Antora, AsciiDoc
third_party/doctest/    # MIT, вендорится
```

## Правила домена

- Деньги только через `getby::domain::Money` в копейках (`std::int64_t`).
  Никаких `float` и `double`.
- `libs/domain` не знает про QML, сеть, SQLite и UI.
- Ошибки ввода возвращаются как `std::expected` с кодом из `errors.hpp`;
  исключение — только на нарушение инварианта и переполнение.
- Сначала тест, потом реализация.

## Документация

- `docs/modules/ROOT/pages/spec.adoc` — scope и стек.
- `docs/modules/ROOT/pages/decisions.adoc` — журнал решений.
- `docs/modules/ROOT/pages/development.adoc` — сборка в подробностях.
- `HANDOFF.md` — текущее состояние и следующие шаги.
- `AGENTS.md` — конвенции репозитория.

## Безопасность

Ключи AI-провайдеров живут только на сервере. В репозитории нет и не должно быть
ключей, паролей и `docker/.env`.

## Лицензия

Клиент — GPLv3, см. [LICENSE](LICENSE). © 2026 Artem Durynin.

Сервер будет закрытым; открыт API-контракт. Прототипные ассеты принадлежат их
авторам — лицензии указаны в `prototype/assets/packs/LICENSES.md`.
