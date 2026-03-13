# MUJI GrabMart – Store Detail Screen (Flutter)

Responsive Flutter implementation of the **MUJI store page inside GrabMart**  
(Screen 1 from the provided screenshot).

---

## 📁 File Structure

```
lib/
├── main.dart                 → App entry point
├── models.dart               → Data classes + seed data
├── widgets.dart              → 8 reusable widgets
└── store_detail_screen.dart  → Screen + 3 responsive layouts
```

---

## 🧩 Component Explanation

### 1. `GrabSearchBar`
A **Stateless Widget** that renders a search input field.  
- Uses `GestureDetector` + `Container` styled with `BoxDecoration`  
- Accepts an optional `onTap` callback (dependency injection)  
- **Why separate?** It's reused on multiple GrabMart screens

### 2. `StoreHeaderInfo`
Displays the store logo, name, distance, delivery fee badges, and the "Change" button.  
- Composed using `Row` and `Column` (the two fundamental layout widgets)  
- Uses a private `_badge()` helper method to avoid repeating badge styling  
- "Change" button uses a `Container` with a `Border` for an outlined button style

### 3. `OfferChip`
A single discount card (e.g. "10% off — Min. spend ฿450").  
- Stateless, purely presentational  
- Uses `BoxDecoration` with `boxShadow` for card elevation effect  
- Badge inside uses a separate `Container` with `BorderRadius`

### 4. `CategoryGrid`
A responsive grid of category tiles.  
- Uses `GridView.builder` with `SliverGridDelegateWithFixedCrossAxisCount`  
- `crossAxisCount` is **passed from the parent** — the parent controls layout density  
- `shrinkWrap: true` + `NeverScrollableScrollPhysics()` lets it sit inside a `SingleChildScrollView`

### 5. `CategoryTile`
A single category card (emoji + label).  
- Uses `Material` + `InkWell` for **ripple tap feedback** (Material Design)  
- The "See All" tile renders a circular arrow icon instead of an emoji  
- `maxLines: 2` + `TextOverflow.ellipsis` prevents overflow on long names

### 6. `ReviewCard`
A user review with star rating.  
- Stars rendered with `List.generate()` + spread operator `...`  
- Fixed width `260` so horizontal scrolling cards feel consistent  
- Uses `BoxShadow` for subtle card depth

### 7. `SectionHeader`
Reusable title row with optional "→" action.  
- Accepts `onSeeAll` as nullable `VoidCallback?`  
- Uses `Spacer()` to push the arrow to the right end of the row

### 8. `GrabBottomNavBar`
Wraps Flutter's `BottomNavigationBar` with GrabMart's 2 tabs.  
- `selectedItemColor` set to Grab green `#00B14F`  
- Hidden on web layout via `LayoutBuilder` check in the parent screen

---

## 📱 Responsive Layouts (3 breakpoints)

| Breakpoint | Layout | Columns |
|---|---|---|
| `< 600px` | Mobile — full-width single column | 4 category columns |
| `600–1023px` | Tablet — centred with max-width 700, more padding | 6 category columns |
| `≥ 1024px` | Web — left sidebar for categories + main content | 6 category columns |

Implemented using **`LayoutBuilder`** which exposes `constraints.maxWidth` at runtime.

---

## 📚 Concepts from P'tao's Class Applied

### 1. Widget Tree & Composition
> "Everything in Flutter is a Widget."

The screen is a **tree of small, focused widgets**. Each widget does one job:  
`Scaffold` → `AppBar` + `Body` → `SingleChildScrollView` → `Column` → individual widgets.

### 2. Stateless vs Stateful Widgets
- **Stateless** (`GrabSearchBar`, `CategoryTile`, etc.) — pure functions of their inputs, no internal state, cheap to rebuild.  
- **Stateful** (`StoreDetailScreen`) — owns `_navIndex` which changes on user tap, calls `setState()` to trigger a rebuild.

### 3. Layout Widgets — Row, Column, Stack
- `Row` used in `StoreHeaderInfo` for horizontal logo + text layout  
- `Column` used in `_StoreBody` for vertical scrollable sections  
- `SizedBox` and `Spacer` used for spacing/alignment control

### 4. Responsive Design with `LayoutBuilder`
`LayoutBuilder` gives the widget its **parent's constraints** at build time.  
We check `constraints.maxWidth` against breakpoints (`600`, `1024`) and return different layout widgets — the same approach as CSS media queries.

### 5. `ListView.builder` for Horizontal Scroll
Offers and reviews use `ListView.builder` with `scrollDirection: Axis.horizontal`.  
`builder` is lazy — it only builds visible items, which is efficient for long lists.

### 6. `GridView.builder` with `SliverGridDelegate`
`SliverGridDelegateWithFixedCrossAxisCount` controls the grid layout.  
We pass `crossAxisCount` from outside so the parent layout (mobile vs tablet) controls density.

### 7. `BoxDecoration` for Custom Styling
Instead of multiple wrapper widgets, `BoxDecoration` applies border, border-radius, colour, and shadow in **one declaration** on a `Container`. This is the Flutter equivalent of CSS border/background/box-shadow shorthand.

### 8. `InkWell` + `Material` for Tap Feedback
Wrapping with `Material` + `InkWell` gives the Material Design **ink ripple animation** on tap — better UX than a plain `GestureDetector`.

### 9. `const` Constructors for Performance
Widgets that never change (like `StoreHeaderInfo`) are marked `const`.  
Flutter skips rebuilding `const` widgets during `setState` calls — a free performance win.

### 10. Separation of Concerns (Clean Code)
- `models.dart` — data only  
- `widgets.dart` — UI components only  
- `store_detail_screen.dart` — layout orchestration only  
- `main.dart` — app bootstrap only  

This mirrors the MVC/clean architecture principle from the course: **each file has one reason to change**.

---

## 🚀 How to Run

```bash
flutter pub get
flutter run -d chrome          # web
flutter run -d <device_id>     # mobile / tablet
```

Resize the browser window to see all three responsive breakpoints in action.