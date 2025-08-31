import 'package:equatable/equatable.dart';
import 'package:store/data/models/search_model.dart';

abstract class SearchState extends Equatable {
  @override
  List<Object?> get props => [];
}

class SearchInitial extends SearchState {}

class SearchLoading extends SearchState {}

class SearchLoaded extends SearchState {
  final List<SearchProduct> results;

  SearchLoaded(this.results);

  @override
  List<Object?> get props => [results];
}

class SearchError extends SearchState {
  final String message;

  SearchError(this.message);

  @override
  List<Object?> get props => [message];
}

class SearchHistoryLoaded extends SearchState {
  final List<SearchHistoryItem> history;

  SearchHistoryLoaded(this.history);

  @override
  List<Object?> get props => [history];
}
