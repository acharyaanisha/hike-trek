part of 'place_bloc.dart';

abstract class PlaceEvent extends Equatable {
  const PlaceEvent();

  @override
  List<Object?> get props => [];
}

class PlaceRequested extends PlaceEvent {
  const PlaceRequested();
}

class PlaceFilterChanged extends PlaceEvent {
  final String? category;

  const PlaceFilterChanged(this.category);

  @override
  List<Object?> get props => [category];
}

class PlaceToggleSaved extends PlaceEvent {
  final String placeId;

  const PlaceToggleSaved(this.placeId);

  @override
  List<Object?> get props => [placeId];
}

class PlaceToggleCompleted extends PlaceEvent {
  final String placeId;

  const PlaceToggleCompleted(this.placeId);

  @override
  List<Object?> get props => [placeId];
}
