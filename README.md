
##  Project Structure

```
lib/
├── main.dart                        # App entry, BlocProvider setup
├── bloc/
│   ├── bloc.dart                    # Barrel export
│   ├── watchlist_bloc.dart          # Business logic
│   ├── watchlist_event.dart         # All events
│   └── watchlist_state.dart         # All states
├── models/
│   ├── stock.dart                   # Immutable Stock model (Equatable)
│   └── sample_data.dart             # Static watchlist seed data
├── screens/
│   └── watchlist_screen.dart        # Main screen + sub-widgets
├── utils/
│   ├── app_theme.dart               # ThemeData + AppColors
│   └── formatters.dart              # Price / percent / volume formatters
└── widgets/
    ├── stock_card.dart              # Reusable stock row card
    ├── watchlist_search_bar.dart    # Controlled search input
    ├── market_summary_header.dart   # Nifty / Sensex banner
    └── empty_search_state.dart      # Empty search result view
```

---

##  BLoC Architecture

### Events (`watchlist_event.dart`)

| Event | Trigger | Payload |
|---|---|---|
| `WatchlistLoadEvent` | App start | — |
| `WatchlistReorderEvent` | Drag-drop completes | `oldIndex`, `newIndex` |
| `WatchlistSearchEvent` | Search field changes | `query` |
| `WatchlistToggleEditModeEvent` | Reorder button tapped | — |

### States (`watchlist_state.dart`)

| State | When |
|---|---|
| `WatchlistInitialState` | Before load |
| `WatchlistLoadingState` | During load (simulated 300 ms) |
| `WatchlistLoadedState` | Data ready; carries `stocks`, `filteredStocks`, `isEditMode`, `searchQuery` |
| `WatchlistErrorState` | On failure (extensible) |

### Bloc (`watchlist_bloc.dart`)

- `_onLoad` — populates stocks from `SampleData`, emits `WatchlistLoadedState`
- `_onReorder` — mutates list order using standard `removeAt/insert` pattern, applies current search filter
- `_onSearch` — filters `stocks` by query, emits updated `filteredStocks`
- `_onToggleEditMode` — flips `isEditMode` flag in the loaded state

---

##  UI / UX Decisions

- **`ReorderableListView.builder`** is used in edit mode — Flutter's built-in reorder with custom `proxyDecorator` for an elevated "floating" look during drag
- **`ListView.builder`** in normal mode for performance (no drag overhead)
- Animated "Reorder" ↔ "Done" button with color transition
- Each `StockCard` is `const`-friendly; sub-widgets extracted for reusability
- `KeyedSubtree(key: ValueKey(stock.id))` ensures stable keys for reordering animations

---


### Prerequisites

- Flutter SDK ≥ 3.0.0
- Dart SDK ≥ 3.0.0

### Run

```bash
git clone https://github.com/YOUR_USERNAME/021-trade-watchlist.git
cd 021-trade-watchlist
flutter pub get
flutter run
```

### Build APK

```bash
flutter build apk --release
```

---

##  Dependencies

| Package | Version | Purpose |
|---|---|---|
| `flutter_bloc` | ^8.1.5 | BLoC state management |
| `equatable` | ^2.0.5 | Value equality for models & states |
| `intl` | ^0.19.0 | Indian currency & number formatting |


