import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import '../../models/hiking_place_model.dart';
import '../../repository/place_repository.dart';

part 'place_event.dart';
part 'place_state.dart';

class PlaceBloc extends Bloc<PlaceEvent, PlaceState> {
  final PlaceRepository _repository = PlaceRepository();

  PlaceBloc() : super(const PlaceState()) {
    on<PlaceRequested>(_onPlaceRequested);
    on<PlaceFilterChanged>(_onPlaceFilterChanged);
    on<PlaceToggleSaved>(_onPlaceToggleSaved);
    on<PlaceToggleCompleted>(_onPlaceToggleCompleted);
  }

  Future<void> _onPlaceRequested(PlaceRequested event, Emitter<PlaceState> emit) async {
    emit(state.copyWith(status: PlaceStatus.loading, error: null));
    try {
      final items = await _repository.fetchPlaces(category: state.categoryFilter);
      emit(state.copyWith(status: PlaceStatus.success, places: items));
    } catch (error) {
      emit(state.copyWith(status: PlaceStatus.failure, error: error.toString()));
    }
  }

  Future<void> _onPlaceFilterChanged(PlaceFilterChanged event, Emitter<PlaceState> emit) async {
    emit(state.copyWith(categoryFilter: event.category, status: PlaceStatus.loading, error: null));
    try {
      final items = await _repository.fetchPlaces(category: event.category);
      emit(state.copyWith(status: PlaceStatus.success, places: items));
    } catch (error) {
      emit(state.copyWith(status: PlaceStatus.failure, error: error.toString()));
    }
  }

  Future<void> _onPlaceToggleSaved(PlaceToggleSaved event, Emitter<PlaceState> emit) async {
    final updated = state.places.map((place) {
      if (place.id == event.placeId) {
        return place.copyWith(isSaved: !place.isSaved);
      }
      return place;
    }).toList();
    emit(state.copyWith(places: updated));
  }

  Future<void> _onPlaceToggleCompleted(PlaceToggleCompleted event, Emitter<PlaceState> emit) async {
    final updated = state.places.map((place) {
      if (place.id == event.placeId) {
        return place.copyWith(isCompleted: !place.isCompleted);
      }
      return place;
    }).toList();
    emit(state.copyWith(places: updated));
  }
}
