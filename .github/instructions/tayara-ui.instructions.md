---
name: "Tayara UI Design System (Una)"
description: "UI rules for building and reviewing Tayara screens on the una design system: UnaThemeData tokens, breakpoints, mobile/tablet composition, imagery, motion, accessibility and keyboard/safe-area behaviour. Applies to every Dart file under lib/."
applyTo: "lib/**/*.dart"
---

# Tayara UI Rules — una

Project-specific UI guidance for the Tayara travel marketplace app. Every rule below is
derived from code that exists in this repository. When a rule and the code disagree,
follow the code and update these rules.

## 1. Design intent and component constraint

Tayara is a warm, image-led travel marketplace: brand-blue accents, soft surfaces,
generous rounding, and quiet shadows on a cool off-white canvas. Screens should feel
calm and scannable, with photography carrying most of the visual weight.

**Stack constraint: this is a una app. Build UI from una, not from Material.**

- `una` is a git dependency on `github.com/serverpod/una` (`ref: main`). Import
  `package:una/una.dart` for components and theme.
- Theme comes from `lib/core/theme/bx_app_theme.dart` (`BxAppTheme.lightTheme`,
  `BxAppTheme.darkTheme`), which builds `UnaThemeData` from `BxAppColors`.
- The root is `UnaApp` in `lib/bx_app_widget.dart`, wrapped with `UnaMaterial` from
  `package:una/material.dart` so the remaining Material widgets (text fields, date
  picker, `Image`, `InkWell`) follow the una theme.
- Do **not** add another UI kit, theme layer or a second `ThemeData`. Do not introduce
  `flutter_screenutil` or a custom scaling helper.
- Reuse this inventory before writing a new widget:
  `UnaScaffold`, `UnaAppBar`, `UnaCard`, `UnaButton` (`.destructive`, `.outline`,
  `.secondary`, `.ghost`), `UnaIconButton`, `UnaSpinner`, `UnaDivider`, `UnaToast`
  (via `UnaToaster.of(context).show`), `UnaTextField`, `UnaSheet`, `UnaDialog`.
  App-shared wrappers: `BxSafeNetworkImage`, `BxCustomSnackBar`, `BxLoadingApp`,
  `BxCreateAsLeadWidget`, `BxCustomNotificationWidget`.
- UI work must not add business logic, data fetching, routing changes, or new state
  management. Keep existing BLoC wiring and callback signatures intact.

## 2. Theme, color, typography, spacing, radius, imagery, motion

### Theme access

`BxAppTheme` maps `BxAppColors` onto a `UnaColorScheme` and sets the breakpoints, the
component radius (12) and the text family (`Poppins`). The default theme mode when
nothing is saved is **dark**.

- Read everything from `UnaTheme.of(context)`:
  `theme.colorScheme`, `theme.textTheme`, `theme.spacing`, `theme.radius`,
  `theme.breakpoints`, `theme.brightness`.
- Never hardcode a new palette per screen. `BxAppColors` constants are acceptable only
  where a scheme role genuinely has no counterpart (status chips, illustration tints).
- Dark surfaces: `#121212` (background) and `#1E1E1E` (card); borders `#374151`.
  Use `withValues(alpha: …)` on *theme* colors, never on a light hex.

### Color roles (`UnaColorScheme`)

| Role | Light | Dark |
| --- | --- | --- |
| `background` | `#F5F7FA` | `#121212` |
| `card` / `popover` | `#FFFFFF` | `#1E1E1E` |
| `cardForeground` / `foreground` | `#111827` | `#E0E0E0` |
| `primary` / `primaryForeground` | `#2563EB` / `#FFFFFF` | `#2563EB` / `#FFFFFF` |
| `secondary` / `secondaryForeground` | `#F3F4F6` / `#111827` | `#374151` / `#E0E0E0` |
| `muted` / `mutedForeground` | `#F3F4F6` / `#6B7280` | `#262626` / `#9CA3AF` |
| `accent` / `accentForeground` | `#EEF2FF` / `#1E4FBB` | `#1F2937` / `#93C5FD` |
| `destructive` / `destructiveForeground` | `#EF4444` / `#FFFFFF` | `#EF4444` / `#FFFFFF` |
| `border` / `input` / `ring` | `#E5E7EB` / `#E5E7EB` / `#2563EB` | `#374151` / `#374151` / `#2563EB` |
| `selection` | `#DBEAFE` | `#1E3A8A` |
| `success` / `warning` | `#16A24A` / `#D97705` | `#16A24A` / `#F59E0B` |

The brand sand `#C49A6C` and the accents (`teal`, `purple`, `pink`, `amber`) live in
`BxAppColors` for badges, ratings and category chips — not for large fills or primary
actions.

### Typography

- Family: **Poppins** (`BxAppFonts.bxAppFonts`), set once on `UnaTextTheme`. `lao-mn` is
  the secondary family declared in `pubspec.yaml`. Do not add a font.
- Use una's text roles, not `TextTheme` roles and not bare `TextStyle` for whole text
  elements:

  | Role | Use |
  | --- | --- |
  | `h1Large`, `h1`, `h2` | hero and page titles |
  | `h3` | screen titles, 22–24 sp equivalents |
  | `h4` | section titles, card titles |
  | `p` | body copy, list rows |
  | `small` | secondary copy, metadata |
  | `muted` | helper text |
  | `caption` | badges, overlines, tab labels |
  | `large` | button and control labels |

- Customize with `copyWith` on the role. Do not reintroduce pixel font sizes or `.sp`.
- Weights in use: `w600` (default emphasis), `w700` (strong headings), `w500`
  (medium), `w400` (inactive nav labels). Avoid other weights.
- Never hardcode user-facing copy: add keys to `lib/l10n/arb/app_en.arb` and
  `app_ar.arb`, then use `AppLocalizations`.

### Spacing

una's scale is the only spacing system: `theme.spacing(6)` = 24, `theme.spacing.md` =
16, `sm` = 8, `lg` = 24, `xl` = 32.

- Page padding: **16** (dominant), 24 for roomy tablet/form canvases, 32 horizontal on
  tablet profile-style pages.
- Section vertical rhythm: **24** between blocks, 16 inside a block, 12 / 8 between
  related items.
- Prefer `Gap` / `UnaPadding` (scale steps) over `SizedBox` with invented numbers.
  Allowed `SizedBox` gaps: 4 / 8 / 12 / 16 / 24.
- There is no screen scaling. Layouts respond through breakpoints, not through
  multiplying pixel values.

### Radius

`BxAppTheme` sets `radius: BorderRadius.circular(12)` — una's `md` step. Derived steps
with una's default style: `sm` 7, `md` 12, `lg` 14, `xl` 19, `xl2` 22, `xl3` 24.

| Use | Radius |
| --- | --- |
| Cards, panels, image frames | **16** (`cardTheme.borderRadius`) |
| Buttons, inputs, small cards | **12** (theme `md`) |
| Inner chips, tags, thumbnails | **8** |
| Pills, avatars, fully rounded | `theme.radius` → `Radii.full` |

Use `UnaCard` for card-like content; it carries the surface, border, radius and shadow
from `cardTheme`. Do not rebuild a card with a flat bordered `Container`.

### Elevation and shadows

App bars and in-page headers are flat: `UnaAppBar` defaults (`showBorder`, no elevation
props exist). Shadows come from the card theme; do not stack multiple `BoxShadow`s on one
surface.

### Imagery

- Assets go through `BxAppConstant` (`appLogo`, `homeIcon`, `onBoarding1`,
  `topDealsImage1`, …) and `Image.asset`; register new images there once.
- Remote photos must go through `BxSafeNetworkImage` (http/asset fallback,
  `BoxFit.cover`, error icon, `circular` mode, una surface colors).
- Clip images with `ClipRRect` at radius 12 or 16 and give explicit width/height.
- Navigation icons use tinted assets: primary when selected, `mutedForeground` when
  idle. Never stretch or filter brand art.

### Motion

- Durations in use: **200 ms** (small state changes), **250–300 ms** (tabs, page
  transitions), **350 ms** (bottom-bar indicator), up to 500 ms for entrance effects.
- Easing: `Curves.easeInOut`; implicit animations (`AnimatedContainer`,
  `AnimatedSwitcher`) for selection and color.
- No `Hero` transitions. Motion confirms state; it never decorates scrolling content.

## 3. Responsive layout rules

### Breakpoints (`BxAppTheme.breakpoints`)

| Breakpoint | Starts at | Class |
| --- | --- | --- |
| `tn` | 0 | phone |
| `sm` | 600 | tablet |
| `md` | 601 | tablet (and una's desktop metrics) |
| `lg` | 1200 | desktop |
| `xl` | 1600 | wide desktop |
| `xxl` | 1920 | ultra-wide |

Read them from the theme, never re-declare numbers:

```dart
ResponsiveBuilder(
  builder: (context, breakpoint) =>
      breakpoint >= UnaTheme.of(context).breakpoints.sm ? tablet : mobile,
)
```

- `ResponsiveBuilder` (or `context.breakpoint`) replaces the deleted
  `BxResponsiveBuilder` / `BxScreenUtils`. `lib/core/responsive/` no longer exists; do
  not import it.
- una picks its mobile/desktop metrics at `md` (601), so touch metrics end at the phone
  width and desktop metrics start at tablet width. Pass `formFactor:` to `UnaApp` only
  for a deliberate override.
- Layouts whose column count depends on space (not screen class) use `LayoutBuilder` +
  `crossAxisCount`, so a narrow window inside a class still behaves.

### App shell

- **`< 600` (phones):** `UnaScaffold` with a `PageView` body and a custom
  `bottomNavigationBar` — 80 px tall, four tabs, 25 px tinted asset icons,
  `#6B7280` idle / primary selected, plus a 48 px semicircular brand-gradient indicator
  sliding in 350 ms. Tab state lives in `BxHomeScreenControllerBloc`.
- **`>= 600` (tablet/desktop):** `BxHomeWidgetTablet`, a 48 px top slider with a rounded
  primary-tint pill over the same four `PageView` tabs (250 ms indicator, 300 ms page).
- Shell tabs: Home, Explore, Bookings, Profile. Each tab has a `_mobile` and `_tablet`
  implementation under `lib/presentation/views/bx_<tab>_bottom_screen/`; new tab content
  goes into both variants rather than into the shell.

### Content patterns

- **Content caps:** form / list / detail pages centre inside
  `BoxConstraints(maxWidth: 480)` (login, sign-up, filter, search, payment, agencies,
  trip detail, booking detail, review travelers). Package detail tablet caps at `1024`;
  tablet update-profile body at `1200`, columns at `480`; mobile sign-up at `375`.
- **Phone vs tablet composition changes, not just scale:** tablet variants use `Wrap`
  and multi-column grids; mobile variants stack. Do not ship a tablet screen that is
  only a scaled phone column.
- **Grids:** mobile portrait 2 columns, tablet portrait 3, desktop 4 (landscape 3 / 4 /
  6); spacing 8 / 12 / 16.
- **Horizontal content** (filter chips, category rails, onboarding paging) may scroll
  horizontally with a visible clipped edge; vertical content must never overflow.
- **Lists inside tabs** are `SingleChildScrollView` + `Column` or a lazy list, inside
  `SafeArea` at the tab body level.

### Content width discipline

Never let a phone column stretch to full desktop width. A screen with no tablet variant
still gets `ConstrainedBox(maxWidth: 480)` plus centred alignment.

## 4. Forms, keyboard, overlays, focus, accessibility, safe areas

### Forms and fields

- New text input uses `UnaTextField`: `placeholder`, `leading`/`trailing`,
  `controller`, `keyboardType`, `inputFormatters`, `maxLines`, `obscureText`. Its
  `decoration` is a `UnaDecoration`, **not** a Material `InputDecoration` — do not pass
  `InputDecoration` to it.
- Legacy Material `TextField` / `TextFormField` still exist in authentication and
  profile screens; they are themed by `UnaMaterial`. When touching one of those screens,
  migrate the field to `UnaTextField` rather than adding more `InputDecoration`s.
- Primary CTA: `UnaButton` (primary variant, fills the row with `expands: true`).
  Destructive actions use `UnaButton.destructive`; low-emphasis actions
  `UnaButton.ghost` or `UnaButton.outline`. Keep `child` a `Text` styled with
  `theme.textTheme.large`.
- Icon-only actions use `UnaIconButton` with `icon`, `onPressed` and `tooltip`
  (or `semanticLabel`).
- Keep validation messages adjacent to the field, in `theme.colorScheme.destructive`,
  at `caption`/`small` size.
- Phone entry keeps the existing `intl_phone_selector` pattern and `BxPhoneFormatter`;
  do not build a bespoke country picker.

### Keyboard behaviour

- Let `UnaScaffold(resizeToAvoidBottomInset: true)` and a scrollable body handle the
  keyboard. Do not offset content manually with `MediaQuery.viewInsets`.
- Do not set fixed heights on form bodies; use `Expanded`/`Flexible` and scrollable
  content so the viewport can shrink without overflow.

### Overlays and feedback

- Transient feedback uses una toasts:
  `UnaToaster.of(context).show(UnaToast(title: Text(...), variant: …))` with
  `UnaToastVariant.success | warning | destructive | neutral | loading`.
  `BxCustomSnackBar` remains the app-level helper where a branded bar is required.
- Detail/edit flows use `UnaSheet` / `UnaDialog` for new work; the existing
  `showModalBottomSheet` and `showDialog` calls are legacy and should be migrated when
  the surrounding screen is touched.
- Full loading states use `BxLoadingApp` (Lottie). In-place loading uses `UnaSpinner`;
  do not leave a bare Material `CircularProgressIndicator` in new code.

### Focus, semantics, accessibility

- Every icon-only or image-only control needs an accessible name: use
  `UnaIconButton(tooltip: …)` or `Semantics(label: …, button: true)`.
- Minimum tap target 48 × 48 logical px; una control sizes already satisfy this on
  touch.
- Selection must be conveyed by more than colour where practical (weight, indicator,
  check icon).
- Keep pressed/hover feedback: `UnaButton`/`UnaIconButton`/`InkWell`. Do not use a bare
  `GestureDetector` for something that looks tappable.
- Avoid hard pixel heights around labels; use `maxLines` + `TextOverflow.ellipsis` for
  single-line labels.

### Safe areas

- Apply `SafeArea` at each tab body / screen body, not around the whole shell.
  `UnaScaffold` and sheets already respect the safe-area edge; do not double-compensate
  for the home indicator.

## 5. Do / avoid

**Do**

- Style from `UnaTheme.of(context)` and `BxAppColors`; copy una text roles with
  `copyWith`.
- Reuse `UnaScaffold`, `UnaAppBar`, `UnaCard`, `UnaButton`, `UnaIconButton`,
  `UnaSpinner`, `UnaDivider`, `UnaToast`, `BxSafeNetworkImage`, `BxCustomSnackBar`,
  `BxLoadingApp`.
- Keep 16 px page padding, radius 16 surfaces, radius 12 controls, 24 px section gaps.
- Provide `mobileBuilder` **and** `tabletBuilder` behaviour for every screen through
  `ResponsiveBuilder`, switching at `breakpoints.sm`.
- Cap content width (480 / 1024 / 1200) and centre it on large screens.
- Use `ClipRRect` + `BoxFit.cover` + explicit dimensions for photography.
- Keep animations in the 200–350 ms range with `Curves.easeInOut`.
- Localize strings and give every icon-only control a semantics label.

**Avoid**

- Any UI dependency that is not `una` (and the packages already in `pubspec.yaml`).
- `flutter_screenutil`, `.sp/.w/.h/.r`, or a custom `_R` scaling class.
- `lib/core/responsive/` imports, `BxResponsiveBuilder`, `BxScreenUtils`,
  `BxScreenSize`, `ResponsiveGrid` — the folder is deleted.
- Material color/text theme lookups (`Theme.of(context).colorScheme`, `TextTheme`,
  `ColorScheme`) in screen code; use `UnaTheme.of(context)`.
- Raw `Color(0xFF…)` literals and one-off text styles with hardcoded px sizes.
- Full-bleed content on tablet/desktop; a scaled phone column as the tablet layout.
- Fixed-height form bodies, manual `viewInsets` offsets, or content under the keyboard.
- Multiple shadows, heavy borders, or flat rectangles where cards are the pattern.
- `Hero`, looping decorations, or new motion patterns.
- Hardcoded English-only strings and icon-only buttons without a semantic label.
- Assuming light mode: every new surface must be checked in dark.

## 6. Review checklist

**Phone (`< 600`)**

- [ ] One vertical column, 16 px page padding, `SafeArea` present.
- [ ] Bottom navigation bar renders; content is not hidden behind it.
- [ ] Every row wraps or ellipsizes; no `RenderFlex overflow` at 320–375 px.
- [ ] Keyboard-open state: focused field visible, form scrollable, no overflow.
- [ ] Photos clipped at radius 12/16 with `BoxFit.cover` and stable dimensions.
- [ ] Sheets and toasts appear above the navigation and respect the safe inset.

**Tablet (`600–1199`, including portrait)**

- [ ] The tablet variant is used, and it is a real composition (columns / `Wrap`), not a
      centred phone column.
- [ ] Content is capped (480 for forms/lists, 1024/1200 for wide detail pages) and
      centred.
- [ ] Grid columns and spacing follow 3 portrait / 4 landscape with 12 px spacing.
- [ ] The top tab slider (tablet shell) still drives the same four tabs.

**Desktop (`>= 1200`)**

- [ ] Layout uses the `>= breakpoints.sm` tablet composition (there is no separate
      desktop builder) — acceptable only if intentional.
- [ ] No element stretches edge-to-edge; max widths applied.

**Light theme**

- [ ] Surfaces are `#FFFFFF` on `#F5F7FA`; borders `#E5E7EB`; body text `#111827`.
- [ ] Primary `#2563EB` contrast holds for icons on tinted backgrounds.
- [ ] Card shadows stay soft and brand-tinted.

**Dark theme**

- [ ] Background `#121212`, cards `#1E1E1E`, borders `#374151`, text `#E0E0E0`.
- [ ] No white-only asset backgrounds, opaque light fills, or 0.2-alpha black text.
- [ ] Icon tints and dividers use theme colors, not light hex constants.
- [ ] Selected/unselected nav states remain distinguishable without relying on hue alone.

**Every screen**

- [ ] No new dependency, no business logic, no routing or BLoC changes.
- [ ] `UnaTheme.of(context)` used for color and typography; radii and spacing from the
      tables above.
- [ ] Icon-only controls have semantics; tap targets are at least 48 px.
- [ ] Strings localized in `app_en.arb` and `app_ar.arb`; RTL layout not broken.
