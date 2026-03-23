import 'package:equatable/equatable.dart';
import '../models/stock.dart';

abstract class WatchlistState extends Equatable {
  const WatchlistState();

  @override
  List<Object?> get props => [];
}

class WatchlistInitialState extends WatchlistState {
  const WatchlistInitialState();
}

class WatchlistLoadingState extends WatchlistState {
  const WatchlistLoadingState();
}

class WatchlistLoadedState extends WatchlistState {
  final List<Stock> stocks;
  final List<Stock> filteredStocks;
  final bool isEditMode;
  final String searchQuery;

  const WatchlistLoadedState({
    required this.stocks,
    required this.filteredStocks,
    this.isEditMode = false,
    this.searchQuery = '',
  });

  WatchlistLoadedState copyWith({
    List<Stock>? stocks,
    List<Stock>? filteredStocks,
    bool? isEditMode,
    String? searchQuery,
  }) {
    return WatchlistLoadedState(
      stocks: stocks ?? this.stocks,
      filteredStocks: filteredStocks ?? this.filteredStocks,
      isEditMode: isEditMode ?? this.isEditMode,
      searchQuery: searchQuery ?? this.searchQuery,
    );
  }

  @override
  List<Object?> get props => [stocks, filteredStocks, isEditMode, searchQuery];
}

class WatchlistErrorState extends WatchlistState {
  final String message;

  const WatchlistErrorState({required this.message});

  @override
  List<Object?> get props => [message];
}
