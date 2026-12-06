---
name: "Dozhivem Soft Cozy"
category: Product
surface: mobile
colors:
  background: "#F7E8D8"
  foreground: "#4A3728"
  accent: "#D98B79"
  surface: "#FFF9F1"
  muted: "#A88B74"
  border: "#C9A98C"
  accent-secondary: "#8FAF9B"
---
# Dozhivem Soft Cozy

> Category: Product
> Surface: mobile

Мягкий пастельный вариант «Доживём»: тёплая рисованная комната, скруглённые
карточки, приглушённые тени, никакой пиксельной сетки. Тот же сценарий,
что в пиксельном макете: комната → холодильник → доска → план кота.

## Color Palette

| Role | Name | Hex | Usage |
| --- | --- | --- | --- |
| background | Cream | `#F7E8D8` | экран, стены |
| foreground | Cocoa | `#4A3728` | текст, иконки |
| accent | Blush | `#D98B79` | главные действия |
| surface | Milk | `#FFF9F1` | карточки, записки |
| muted | Taupe | `#A88B74` | вторичный текст |
| border | Sand | `#C9A98C` | мягкие рамки |
| accent-secondary | Sage | `#8FAF9B` | полки, свежесть |
| cork | Cork | `#D3A77A` | пробковая доска |

## Typography

- **Display:** Comfortaa 700 — заголовки экранов и бренд.
- **Body:** Nunito 400/600/800 — текст, кнопки, подписи.
- **Mono:** IBM Plex Mono 500/700 — деньги и цифры.

## Shape & Shadow

- Радиусы: 12–16 px для кнопок и записок, 22 px для крупных панелей.
- Тени мягкие: `0 8px 18px rgba(74,55,40,.12)`, без жёсткого смещения.
- Кнопка — два прямоугольника: лицо + подложка со сдвигом 3 px, но
  скруглённая и в пастельных цветах.

## Components

- SoftButton — лицо + подложка, скругление 12 px.
- PaperNote — молочная бумага, мягкая тень, скотч.
- SoftChip — пилюля с точкой свежести.
- FridgeShelf — шалфейная панель с округлыми полками.
- Corkboard — пробковая доска с записками и пирогом.
- CatBubble — мягкое облако над котом.

## Anti-patterns

- Не возвращать пиксельный шрифт и жёсткие пиксельные тени.
- Не смешивать пиксельные ассеты с мягкой иллюстрацией.
- Не использовать чистый чёрный и кислотные акценты.
