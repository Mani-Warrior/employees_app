import 'dart:async';

abstract class HomeEvent {}

class InitialLoadingEvent extends HomeEvent {
  final Completer<void>? completer;
  InitialLoadingEvent({this.completer});
}

class ScrollEvent extends HomeEvent {}

class DebounceEvent extends HomeEvent {}

class SearchEvent extends HomeEvent {
  final String search;
  SearchEvent({required this.search});
}

class ClearIconEvent extends HomeEvent {}