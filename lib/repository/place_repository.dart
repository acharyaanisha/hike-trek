import '../config/graphql_service.dart';
import '../graphql/queries.dart';
import '../models/hiking_place_model.dart';

class PlaceRepository {
  Future<List<HikingPlaceModel>> fetchPlaces({String? category}) async {
    try {
      final result = await GraphQLService.queryDocument(
        placesQuery,
        variables: {'category': category},
      );
      if (result.hasException) {
        throw Exception(result.exception!.graphqlErrors.first.message);
      }

      final items = result.data?['hikingPlaces'] as List<dynamic>?;
      if (items == null) {
        return _getMockPlaces();
      }

      return items
          .map(
            (item) => HikingPlaceModel.fromJson(item as Map<String, dynamic>),
          )
          .toList();
    } catch (e) {
      // Return mock data for testing
      return _getMockPlaces();
    }
  }

  Future<HikingPlaceModel> fetchPlaceDetails(String id) async {
    try {
      final result = await GraphQLService.queryDocument(
        placeDetailsQuery,
        variables: {'id': id},
      );
      if (result.hasException) {
        throw Exception(result.exception!.graphqlErrors.first.message);
      }

      final item = result.data?['hikingPlace'] as Map<String, dynamic>?;
      if (item == null) {
        throw Exception('Place not found');
      }

      return HikingPlaceModel.fromJson(item);
    } catch (e) {
      // Return mock data for testing
      return _getMockPlaces().firstWhere(
        (place) => place.id == id,
        orElse: () => _getMockPlaces().first,
      );
    }
  }

  List<HikingPlaceModel> _getMockPlaces() {
    return [
      HikingPlaceModel(
        id: '1',
        name: 'Mountain Peak Trail',
        description:
            'A challenging hike to the mountain peak with stunning views.',
        category: 'hike',
        difficulty: 'hard',
        duration: '6',
        distance: 12.5,
        elevation: 1500.0,
        latitude: 37.7749,
        longitude: -122.4194,
        images: ['https://picsum.photos/400/300?random=1'],
        rating: 4.5,
        isSaved: false,
        isCompleted: false,
      ),
      HikingPlaceModel(
        id: '2',
        name: 'Forest Trek',
        description: 'A peaceful trek through dense forest trails.',
        category: 'trek',
        difficulty: 'medium',
        duration: '4',
        distance: 8.0,
        elevation: 800.0,
        latitude: 37.7849,
        longitude: -122.4094,
        images: ['https://picsum.photos/400/300?random=2'],
        rating: 4.0,
        isSaved: false,
        isCompleted: false,
      ),
      HikingPlaceModel(
        id: '3',
        name: 'Lake View Hike',
        description: 'Scenic hike around a beautiful lake.',
        category: 'hike',
        difficulty: 'easy',
        duration: '2',
        distance: 4.0,
        elevation: 300.0,
        latitude: 37.7649,
        longitude: -122.4294,
        images: ['https://picsum.photos/400/300?random=3'],
        rating: 4.2,
        isSaved: false,
        isCompleted: false,
      ),
    ];
  }
}
