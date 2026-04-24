# SNCFT UI System

This file is the implementation-ready UI contract for the static design prototype and the future production build.

## Core Principles

- Prioritize timetable clarity over decorative effects.
- Use SNCFT imagery only in hero/header contexts, never as busy page wallpaper.
- Preserve the transport-app feel: strong time hierarchy, dense but readable cards, confident status messaging.
- Keep spacing and radii consistent between Flutter and Next.js.

## Design Tokens

### Color Tokens

| Token | Value | Usage |
| --- | --- | --- |
| `color.bg.canvas` | `#F4F8FB` | App background |
| `color.bg.surface` | `#FFFFFF` | Cards and panes |
| `color.bg.elevated` | `#F8FBFD` | Secondary panels |
| `color.text.primary` | `#102A43` | Headlines and key text |
| `color.text.secondary` | `#526277` | Body/support text |
| `color.text.muted` | `#7A8898` | Meta text |
| `color.brand.midnight` | `#0D2B52` | Primary actions, sidebar, hero overlays |
| `color.brand.royal` | `#1F5FAF` | Line accents and interface highlights |
| `color.brand.turquoise` | `#18B7B0` | Selection, active pills, emphasis |
| `color.border.default` | `#D8E3EC` | Standard borders |
| `color.border.strong` | `#B7C8D8` | Focused controls |
| `color.state.success` | `#18A46C` | Success badges |
| `color.state.warning` | `#E4A93A` | Missing data states |
| `color.state.danger` | `#D75C5C` | Hard errors |
| `color.state.info` | `#2C7BE5` | Informational banners |

### Gradient Tokens

| Token | Value | Usage |
| --- | --- | --- |
| `gradient.hero.primary` | `linear-gradient(180deg, rgba(13,43,82,0.10) 0%, rgba(13,43,82,0.82) 74%, rgba(13,43,82,0.94) 100%)` | Mobile hero and login hero |
| `gradient.hero.secondary` | `linear-gradient(135deg, rgba(13,43,82,0.92) 0%, rgba(31,95,175,0.72) 52%, rgba(24,183,176,0.28) 100%)` | Dashboard welcome panels |
| `gradient.card.tint` | `linear-gradient(135deg, rgba(24,183,176,0.10) 0%, rgba(31,95,175,0.05) 100%)` | Best-option cards |
| `gradient.scrim.soft` | `linear-gradient(180deg, rgba(255,255,255,0) 20%, rgba(13,43,82,0.72) 100%)` | Image caption overlays |

### Spacing Scale

Use a 4px base scale only.

| Token | Value |
| --- | --- |
| `space.0` | `0` |
| `space.1` | `4` |
| `space.2` | `8` |
| `space.3` | `12` |
| `space.4` | `16` |
| `space.5` | `20` |
| `space.6` | `24` |
| `space.7` | `28` |
| `space.8` | `32` |
| `space.10` | `40` |
| `space.12` | `48` |
| `space.14` | `56` |
| `space.16` | `64` |
| `space.20` | `80` |
| `space.24` | `96` |

### Radius Tokens

| Token | Value | Usage |
| --- | --- | --- |
| `radius.sm` | `12` | Small chips, pills |
| `radius.md` | `16` | Inputs and inner panels |
| `radius.lg` | `20` | Standard cards |
| `radius.xl` | `24` | Feature cards, upload zones |
| `radius.hero` | `32` | Hero image containers |
| `radius.full` | `999` | Pills and avatar circles |

### Shadow Tokens

| Token | Value |
| --- | --- |
| `shadow.sm` | `0 6px 18px rgba(16,42,67,0.06)` |
| `shadow.md` | `0 14px 34px rgba(16,42,67,0.10)` |
| `shadow.lg` | `0 24px 54px rgba(13,43,82,0.16)` |
| `shadow.focus` | `0 0 0 3px rgba(24,183,176,0.20)` |

### Typography Tokens

Font family:
- Flutter: `TextTheme` with `Avenir Next`, `SF Pro Display`, `Segoe UI`, `sans-serif` fallback
- Next.js: `font-family: "Avenir Next", "Segoe UI", "Helvetica Neue", Arial, sans-serif`

Text sizes:

| Token | Value |
| --- | --- |
| `type.display` | `32/38, 700` |
| `type.h1` | `28/34, 700` |
| `type.h2` | `22/28, 700` |
| `type.h3` | `18/24, 600` |
| `type.body` | `15/22, 400` |
| `type.bodyStrong` | `15/22, 600` |
| `type.label` | `13/18, 600` |
| `type.meta` | `12/16, 500` |
| `type.timeLarge` | `26/30, 700` |
| `type.timeSmall` | `18/22, 700` |

Numeric train and arrival times should use tabular figures when available.

## Padding Rules

- Mobile screen horizontal padding: `space.5` (`20px`)
- Mobile screen top padding after safe area: `space.3` (`12px`)
- Section gap on mobile: `space.6` (`24px`)
- Card interior padding: `space.5` (`20px`)
- Dense card interior padding: `space.4` (`16px`)
- Hero content padding: `space.6` (`24px`)
- Admin desktop content padding: `space.8` (`32px`)
- Table cell padding: `14px 16px`
- Input interior padding: `14px 16px`

## Component System

### `JourneyCard`

Variants:
- `default`
- `bestOption`
- `compact`

Structure:
- Container
- Leave time block
- Segment summary row
- Train badge + departure/arrival row
- Footer with total duration, fare, CTA

Specs:
- Default padding: `20`
- Compact padding: `16`
- Border radius: `24`
- Vertical gap: `12`
- `bestOption` uses `gradient.card.tint`, 2px turquoise top accent, `shadow.md`
- `compact` removes CTA and compresses metadata into one line

### `SearchInput`

Variants:
- `from`
- `to`
- `focused`
- `filled`

Structure:
- Leading icon
- Overline label
- Main value
- Optional trailing affordance

Specs:
- Height: `72`
- Padding: `16 horizontal`, `14 vertical`
- Radius: `20`
- Border: `1px color.border.default`
- Focused: `1px color.brand.turquoise` plus `shadow.focus`
- `from` uses location icon and turquoise micro-accent
- `to` uses destination arrow icon and royal-blue micro-accent

### `Button`

Variants:
- `primary`
- `secondary`
- `disabled`

Specs:
- Height: `56`
- Radius: `18`
- Horizontal padding: `24`
- `primary`: midnight background, white text, `shadow.sm`
- `secondary`: white background, midnight text, border
- `disabled`: muted text, pale background, no shadow

### `TimelineItem`

Variants:
- `walk`
- `wait`
- `train`
- `arrival`

Structure:
- Vertical rail
- Icon node
- Title and timing block
- Optional supporting note

Specs:
- Row gap: `8`
- Item gap: `16`
- Node size: `36`
- Rail width: `2`
- `train` uses royal-blue node and stronger body contrast
- `arrival` uses success/turquoise node

### `StatusBanner`

Variants:
- `warning`
- `success`
- `info`

Specs:
- Radius: `18`
- Padding: `16`
- Icon + text row gap: `12`
- Warning background: `rgba(228,169,58,0.12)`
- Success background: `rgba(24,164,108,0.12)`
- Info background: `rgba(44,123,229,0.10)`

## Layout System

### Mobile Grid

- 4-column fluid grid
- Outer margin: `20px`
- Gutter: `12px`
- Cards span all 4 columns unless explicitly split
- Hero image may bleed edge-to-edge behind the safe area, but text and interactive content must align to the grid

### Card Spacing

- Card-to-card vertical rhythm: `16px`
- Section-to-section rhythm: `24px`
- Hero-to-floating-card overlap: `28px`
- Dense metadata chips: `8px` gap

### Safe Area Handling

Flutter:
- Apply `SafeArea(top: true, bottom: true)`
- Add `12px` top spacing after the safe area before the first content block
- Keep bottom CTA or nav at least `12px` above the bottom safe inset

Next.js:
- Simulate safe-area padding in mobile previews with `padding-top: max(12px, env(safe-area-inset-top))`
- Use `padding-bottom: max(16px, env(safe-area-inset-bottom))` on mobile bars and fixed actions

### Scroll Behavior

- Screens scroll vertically only
- Sticky/fixed elements allowed:
  - Mobile preview selector
  - Admin sidebar on desktop
  - Admin top filter bar on long pages
- Avoid nested scroll containers except table preview panels on desktop

## Image Usage Rules

### Allowed

- Home hero
- Trip detail header
- Login brand panel
- Dashboard welcome panel
- Empty or missing-data supporting card

### Not Allowed

- Behind form fields
- Repeated as page background texture
- Under dense timetable tables
- Inside every result card

### Crop Rules

- `train_1`: use right-weighted crop to keep train nose prominent
- `train_2`: use center crop for trip detail or promo panel
- `train_3`: use left-to-center crop for admin banners
- `gare_tunis_design`: use center crop with top signage visible

### Overlay Rules

- Always apply `gradient.hero.primary` or `gradient.hero.secondary` over train/station photos when text is present
- Do not place small body text directly on raw image pixels
- Maintain minimum contrast equivalent to dark-blue 72% scrim behind white text

## Screen Specifications

### Passenger App: Home

Hierarchy:
- Hero image `280px`
- Search card overlapping hero by `28px`
- Recent journeys section
- Nearby stations chips row

Spacing:
- Hero text top inset: `24px`
- Hero title to subtitle: `8px`
- Search fields gap: `12px`
- Search card to recent trips: `24px`

States:
- Default
- Filled search form
- Focused input
- Loading after search tap

### Passenger App: Results

Hierarchy:
- Search summary bar
- Filter chips row
- Best option card
- Additional journey cards
- Inline info banner if schedules are partial

Spacing:
- Summary to chips: `12px`
- Chips to first card: `16px`
- Card stack gap: `16px`

States:
- Normal results
- Loading skeleton list
- Empty results
- Missing schedule data

### Passenger App: Trip Detail

Hierarchy:
- Slim image header `190px`
- Stat chips
- Timeline card
- Fare card
- Service note banner

Spacing:
- Header to stats: `16px`
- Stats to timeline: `20px`
- Timeline item spacing: `16px`

States:
- Normal
- Service note
- Unavailable segments hidden with status banner

### Passenger App: Missing Data

Hierarchy:
- Warning banner
- Image support card
- Explanation card
- Retry actions

Spacing:
- Banner to image card: `16px`
- Image card to explanation: `20px`

### Passenger App: Loading

Hierarchy:
- Summary bar
- 3 skeleton journey cards

Spacing:
- Summary to skeletons: `16px`
- Skeleton stack gap: `16px`

### Admin: Login

Hierarchy:
- Split or stacked layout
- Image panel
- Auth card

Spacing:
- Desktop shell padding: `32px`
- Login card padding: `32px`
- Field gap: `16px`
- CTA top margin: `20px`

States:
- Default
- Focused fields
- Disabled submit

### Admin: Dashboard

Hierarchy:
- Sidebar
- Top bar
- Welcome hero
- Metrics grid
- Data quality panels
- Recent activity

Spacing:
- Content gutter: `32px`
- Metrics gap: `16px`
- Panel grid gap: `20px`

### Admin: Stations

Hierarchy:
- Header
- Filters
- Table
- Detail drawer

Spacing:
- Header to filters: `16px`
- Filters to table: `20px`

### Admin: Schedules Import

Hierarchy:
- Stepper
- Upload card
- Validation summary
- Preview table
- Publish action row

Spacing:
- Stepper to upload: `20px`
- Upload to validation: `16px`
- Validation to preview table: `20px`

### Admin: Fares

Hierarchy:
- Header
- Line switcher
- Pricing summary
- Fare matrix table

### Admin: Audit Log

Hierarchy:
- Filters
- Event list
- Expanded diff panel

## Implementation Notes

Flutter:
- Keep components in a shared `design` layer
- Model screen padding and card radii with constants, not magic numbers
- Use `BoxFit.cover` with aligned image crops

Next.js:
- Keep CSS variables in `globals.css`
- Build shared admin shell and section panels
- Use `next/image` with `fill` and explicit parent sizing for hero crops
