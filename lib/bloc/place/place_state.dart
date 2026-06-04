part of 'place_bloc.dart';

enum PlaceStatus { initial, loading, success, failure }

class PlaceState extends Equatable {
  final PlaceStatus status;
  final List<HikingPlaceModel> places;
  final String? categoryFilter;
  final String? error;

  const PlaceState({
    this.status = PlaceStatus.initial,
    this.places = const [],
    this.categoryFilter,
    this.error,
  });

  PlaceState copyWith({
    PlaceStatus? status,
    List<HikingPlaceModel>? places,
    String? categoryFilter,
    String? error,
  }) {
    return PlaceState(
      status: status ?? this.status,
      places: places ?? this.places,
      categoryFilter: categoryFilter ?? this.categoryFilter,
      error: error,
    );
  }

  @override
  List<Object?> get props => [status, places, categoryFilter, error];
}
