import 'package:equatable/equatable.dart';

abstract class WatchlistEvent extends Equatable {
  const WatchlistEvent();

  @override
  List<Object?> get props => [];
}

class WatchlistLoadEvent extends WatchlistEvent {
  const WatchlistLoadEvent();
}

class WatchlistReorderEvent extends WatchlistEvent {
  final int oldIndex;
  final int newIndex;

  const WatchlistReorderEvent({
    required this.oldIndex,
    required this.newIndex,
  });

  @override
  List<Object?> get props => [oldIndex, newIndex];
}

class WatchlistSearchEvent extends WatchlistEvent {
  final String query;

  const WatchlistSearchEvent({required this.query});

  @override
  List<Object?> get props => [query];
}

class WatchlistToggleEditModeEvent extends WatchlistEvent {
  const WatchlistToggleEditModeEvent();
}
