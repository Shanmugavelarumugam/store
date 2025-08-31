import 'package:equatable/equatable.dart';

abstract class SearchEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class SearchQueryChanged extends SearchEvent {
  final String query;
  final int userId;

  SearchQueryChanged(this.query, this.userId);

  @override
  List<Object?> get props => [query, userId];
}

class LoadSearchHistory extends SearchEvent {
  final int userId;

  LoadSearchHistory(this.userId);

  @override
  List<Object?> get props => [userId];
}
