part of 'search_bloc.dart';

sealed class SearchEvent extends Equatable {
  @override
  List<Object> get props => [];
}

final class SearchFetch extends SearchEvent;
