import 'package:flutter_bloc/flutter_bloc.dart';
import '../models/sample_data.dart';
import '../models/stock.dart';
import 'watchlist_event.dart';
import 'watchlist_state.dart';

class WatchlistBloc extends Bloc<WatchlistEvent, WatchlistState> {
  WatchlistBloc() : super(const WatchlistInitialState()) {
    on<WatchlistLoadEvent>(_onLoad);
    on<WatchlistReorderEvent>(_onReorder);
    on<WatchlistSearchEvent>(_onSearch);
    on<WatchlistToggleEditModeEvent>(_onToggleEditMode);
  }

  void _onLoad(
    WatchlistLoadEvent event,
    Emitter<WatchlistState> emit,
  ) async {
    emit(const WatchlistLoadingState());

    await Future.delayed(const Duration(milliseconds: 300));

    final stocks = SampleData.getWatchlistStocks();
    emit(WatchlistLoadedState(
      stocks: stocks,
      filteredStocks: stocks,
    ));
  }

  void _onReorder(
    WatchlistReorderEvent event,
    Emitter<WatchlistState> emit,
  ) {
    if (state is! WatchlistLoadedState) return;

    final currentState = state as WatchlistLoadedState;
    final updatedStocks = List<Stock>.from(currentState.stocks);

    final int oldIndex = event.oldIndex;
    int newIndex = event.newIndex;

    if (newIndex > oldIndex) newIndex -= 1;

    final Stock item = updatedStocks.removeAt(oldIndex);
    updatedStocks.insert(newIndex, item);

    final filteredStocks = _applySearch(updatedStocks, currentState.searchQuery);

    emit(currentState.copyWith(
      stocks: updatedStocks,
      filteredStocks: filteredStocks,
    ));
  }

  void _onSearch(
    WatchlistSearchEvent event,
    Emitter<WatchlistState> emit,
  ) {
    if (state is! WatchlistLoadedState) return;

    final currentState = state as WatchlistLoadedState;
    final filteredStocks = _applySearch(currentState.stocks, event.query);

    emit(currentState.copyWith(
      filteredStocks: filteredStocks,
      searchQuery: event.query,
    ));
  }

  void _onToggleEditMode(
    WatchlistToggleEditModeEvent event,
    Emitter<WatchlistState> emit,
  ) {
    if (state is! WatchlistLoadedState) return;

    final currentState = state as WatchlistLoadedState;
    emit(currentState.copyWith(isEditMode: !currentState.isEditMode));
  }

  List<Stock> _applySearch(List<Stock> stocks, String query) {
    if (query.isEmpty) return stocks;
    final lowerQuery = query.toLowerCase();
    return stocks
        .where((s) =>
            s.symbol.toLowerCase().contains(lowerQuery) ||
            s.companyName.toLowerCase().contains(lowerQuery))
        .toList();
  }
}
