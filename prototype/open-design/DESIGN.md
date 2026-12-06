---
name: "Dozhivem Cozy Pixel"
category: Product
surface: mobile
colors:
  background: "#F3E5CC"
  foreground: "#2B2118"
  accent: "#C65D3B"
  surface: "#FFF7E6"
  muted: "#8A735C"
  border: "#5A4632"
  accent-secondary: "#3E7C78"
  honey: "#C98A4B"
  cat: "#D9822B"
  success: "#5E8C61"
  danger: "#B54A3A"
typography:
  display:
    fontFamily: "Ark Pixel 12px Prop latin"
  body:
    fontFamily: "Nunito"
  mono:
    fontFamily: "IBM Plex Mono"
rounded: 2px
spacing: 4px baseline grid
---
# Dozhivem Cozy Pixel

> Category: Product
> Surface: mobile

A warm 16-bit side-view pixel world for «Доживём», a local-first budgeting app that helps a person survive until payday. The interface feels like a tiny apartment shared with a ginger cat, not a finance dashboard.

## Color Palette

| Role | Name | Hex | Usage |
| --- | --- | --- | --- |
| background | Warm cream | `#F3E5CC` | walls, page canvas |
| foreground | Dark ink | `#2B2118` | body text, outlines |
| accent | Terracotta | `#C65D3B` | primary actions, warnings |
| surface | Paper | `#FFF7E6` | notes, cards, receipts |
| muted | Taupe | `#8A735C` | secondary text, metadata |
| border | Dark wood | `#5A4632` | hard pixel outlines, dividers |
| accent-secondary | Teal fridge | `#3E7C78` | fridge, calm success states |
| honey | Honey wood | `#C98A4B` | furniture, shelves |
| cat | Ginger | `#D9822B` | the cat mascot |
| success | Moss | `#5E8C61` | fresh food, on-budget |
| danger | Brick | `#B54A3A` | expired food, overspend |

## Typography

- **Display:** Ark Pixel 12px proportional — 12px base, use 24/36px; full Cyrillic. MIT / OFL.
- **Body:** Nunito — weights 400, 600, 700, 800 — readable Russian copy and buttons.
- **Mono:** IBM Plex Mono — weights 400, 600 — money, dates, timers.

Rules: display only for short strings; never set long paragraphs in the pixel font. Pixel font sizes should be multiples of 12. Minimum body size 15px. Line height 1.45 for body, 1.2 for display.

## Spacing & Grid

- Scale: 4 / 8 / 12 / 16 / 24 / 32 for UI layout.
- Phone frame: 390 × 844, safe area 16px sides, 12px top/bottom.
- Tap targets at least 44 × 44.
- Pixel art is authored at 2× (780 × 1688 for a 390 × 844 screen) and downscaled; details use 1–2px blocks.
- UI chrome keeps a 4px baseline; do not use 4–8px blocks for scenery.

## Components

- PixelButton — exactly two rectangles: a face with a 2px border and a solid base offset 3px right/down. No blur, no bevel.
- PaperNote — cream paper, slightly rotated, tape or pin, used for budget and shopping lists.
- BudgetJar — glass jar with coins, the only place the daily limit lives.
- FridgeShelf — teal open fridge with pixel food, expiry chips attached to items.
- ExpiryChip — tiny stamped label: fresh / soon / dead.
- CatBubble — speech bubble with a pixel tail; the cat is the AI entry point.
- ScreenTab — diegetic tab: fridge handle, corkboard edge, cat ear.
- CoinCounter — mono numbers with a small coin icon.
- OfflineBadge — tiny unplugged cable icon, not a red error banner.

## Layout & Composition

- Side-view room as the hub; no top HUD bar and no progress bars.
- Budget is diegetic: paper note on the table or coins in the jar.
- The cat sits in the lower-right corner on every screen and opens the AI chat.
- Navigation: swipe left to the fridge, swipe right to the board, tap the cat for the plan.
- Keep one clear focal object per screen; decorate with 1–2 small props, not clutter.
- Hard pixel edges, integer scaling, no anti-aliased vector icons.

## Motion & Interaction

- 8–12 fps for the cat idle loop; 150–200ms for UI state changes.
- Cat reactions: ear flick, tail swish, blink, slow yawn. No bounce easing.
- Pressed buttons move down 1px; no scale animations.
- Respect reduced motion: stop idle loops, keep state changes instant.

## Voice & Brand

- Tone: warm, dry, a little tired, never parental. «Доживём» is a shared survival joke, not a coach.
- Use short Russian phrases: «На сегодня — 420 ₽», «Кот говорит: макароны», «Доживём».
- Avoid shaming language, «бюджет», «финансовая цель», «оптимизация расходов» in the UI.
- The cat speaks in lowercase, short sentences, occasionally sarcastic.

## Anti-patterns

- No glassmorphism, gradients, neon, or corporate dashboards.
- No progress bars, rings, or percentage HUD.
- No smooth vector mascots; the cat is pixel art.
- No mixing realistic food photos with pixel art.
- No more than three font sizes on one screen.
- No red error banners; use diegetic notes and the cat's reaction.
