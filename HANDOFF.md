# Handoff

Состояние на 6 декабря 2026. Что сделано, где лежит, что делать дальше.

## Где мы

Собран визуальный прототип клиента: Qt Quick-приложение с четырьмя отдельными
комнатами и анимациями. Домен (`Money`, `DailyBudget`, `Transaction`) готов и
покрыт тестами, но UI пока живёт на демо-данных и с доменом не связан.
Сервера, SQLite и Android-пакета ещё нет — не считай, что эти слои существуют.

Проект на C++23, ошибки домена — `std::expected`. Репозиторий публичный:
`github.com/Artem535/getby`, лицензия клиента GPLv3.

```
libs/domain   готово, C++23, std::expected, тесты зелёные
ui/           четыре комнаты на демо-данных, анимации
prototype/    HTML-макет (дизайн-референс) + исходные ассеты
docs/         Antora, русский AsciiDoc
dev/          Open Design, в сборку не входит
```

## Сборка и запуск

```bash
cmake -S . -B build/cmake -DCMAKE_BUILD_TYPE=Debug -DGETBY_BUILD_UI=ON
cmake --build build/cmake -j
ctest --test-dir build/cmake --output-on-failure

./build/cmake/ui/getby_app
```

Headless-проверка одного экрана:

```bash
QT_QPA_PLATFORM=offscreen QT_QUICK_BACKEND=software \
  GETBY_SCREEN=board GETBY_SCREENSHOT=/tmp/getby-board.png \
  ./build/cmake/ui/getby_app
```

- `GETBY_SCREEN` — `room`, `fridge`, `board`, `plan`; выставляется после
  загрузки QML, скриншот снимается через 900 мс, так что анимации уже
  в конечном состоянии.
- `GETBY_SMOKE=1` — выход через 600 мс, проверка что QML загрузился.
- Конфигурировать только в `build/cmake`; `build/docs` принадлежит Antora.
- Приложение 390×844, фиксированный размер окна, `Theme.frameWidth/Height`.

## Четыре комнаты

| Экран | Комната | Фон | QML |
| --- | --- | --- | --- |
| `room` | гостиная | `ui/assets/room.png` | `ui/screens/RoomScreen.qml` |
| `fridge` | кухня | `ui/assets/kitchen.png` | `ui/screens/FridgeScreen.qml` |
| `board` | кабинет | `ui/assets/study.png` | `ui/screens/BoardScreen.qml` |
| `plan` | балкон | `ui/assets/balcony.png` | `ui/screens/PlanScreen.qml` |

Навигация — цепочка гостиная → холодильник → доска → план → гостиная.
`Main.qml` держит `property string screen` и переключает экраны: невидимые
экраны получают `opacity: 0`, `scale: 0.985`, `enabled: false`, `z: 0`.
Переход — `Behavior on opacity/scale`, 220/260 мс, `Easing.OutCubic`.

Анимации:

- гостиная — пузырь «план?» покачивается, над котом плавает `z` (два
  бесконечных `SequentialAnimation`);
- кабинет — столбцы недельного графика растут при входе
  (`barsProgress` 0→1, 550 мс; `onActiveChanged` в `BoardScreen.qml`,
  флаг `active` приходит из `Main.qml`);
- план — карточка выезжает снизу и проявляется (`y` 86→48, `opacity` 0→1);
- кот на диване — часть фона, поверх прозрачный хотспот 150×90 в
  `RoomScreen.qml` (x=200, y=500), тап ведёт на `plan`.

Фоны — 780×1688 (гостиная) и 780×1552 (кухня, кабинет, балкон), 2x; собраны
из Cozy Cat Room, белого холодильника Karsiori и Pixor. Исходники и лицензии
в `prototype/assets/packs/`, композиции в `prototype/assets/room/`. В QML
всегда `fillMode: Image.PreserveAspectCrop; smooth: false; mipmap: false`.

## Что осталось в UI

1. Кухня и кабинет — новые фоны, но поверх лежат старые панели
   (`FridgeScreen` — бирюзовая «камера» с карточками, `BoardScreen` —
   пробковая доска с виджетами). Диегетичности нет.
2. Гостиная: записка «до зарплаты» и кнопки — UI поверх фона, это осознанно.
3. HTML-макет `prototype/open-design/index.html` показывает одну комнату и
   панели, четыре комнаты и анимации туда не перенесены.
4. Данные везде демо: `ListModel` в `FridgeScreen`/`BoardScreen`, строки в
   `PlanScreen`, числа в `PaperNote`. Домен не подключён.

## Следующие шаги

1. Сделать кухню диегетической: открытый холодильник с продуктами на полках
   вместо карточек, сроки — чипами на упаковках.
2. Привязать QML к `libs/domain`: бюджет дня, транзакции, остаток.
3. SQLite-персистентность локальных данных.
4. Android-пакет (Qt for Android), RuStore + прямой APK.
5. Сервер: Oat++ + PostgreSQL, ключи провайдеров только там.

Порядок можно менять, но пункт 2 — до любого реального экрана с деньгами.

## Правила, которые легко забыть

- Деньги только через `getby::domain::Money`, копейки `std::int64_t`.
  Никаких `float`/`double`.
- `libs/domain` — чистый C++ без Qt, сети, SQLite и UI.
- Комментарии в коде — по-английски, продукт и документация — по-русски.
- Шрифт заголовков — Ark Pixel 12px subset. Pixelify Sans не возвращать:
  в нём нет кириллических `О`/`П`, Qt уходит в fallback.
- `PixelButton` — два прямоугольника: лицо и смещённая на 3 px база, высота
  40. Навигационные кнопки комнаты 116/114, по центру.
- Сборка должна оставаться без предупреждений (`-Wall -Wextra -Wpedantic
  -Wshadow`); новые тесты — в `libs/domain/tests/CMakeLists.txt`, второй
  `main` не добавлять.
- Стандарт — C++23 (GCC 14+/Clang 18+): ошибки ввода — `std::expected` с кодами
  из `errors.hpp`, исключение — только инвариант и переполнение.
- Репозиторий на GitHub (`Artem535/getby`, GPLv3). Antora читает содержимое из
  git: правки доков коммитятся до сборки сайта.

## Источники правды

- `docs/modules/ROOT/pages/spec.adoc` — scope и стек.
- `docs/modules/ROOT/pages/decisions.adoc` — журнал решений.
- `docs/modules/ROOT/pages/development.adoc` — сборка.
- `prototype/open-design/HANDOFF.md` — перенос HTML-макета в QML.
- `AGENTS.md` — конвенции репозитория.
