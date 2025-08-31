import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:store/data/repositories/search_repository.dart';
import 'search_event.dart';
import 'search_state.dart';

class SearchBloc extends Bloc<SearchEvent, SearchState> {
  final SearchRepository repository;

  SearchBloc(this.repository) : super(SearchInitial()) {
    on<SearchQueryChanged>((event, emit) async {
      emit(SearchLoading());
      try {
        final results = await repository.searchProducts(
          event.query,
          event.userId,
        );
        emit(SearchLoaded(results));
      } catch (e) {
        emit(SearchError(e.toString()));
      }
    });

    on<LoadSearchHistory>((event, emit) async {
      try {
        final history = await repository.getUserHistory(event.userId);
        emit(SearchHistoryLoaded(history));
      } catch (e) {
        emit(SearchError(e.toString()));
      }
    });
  }
}
