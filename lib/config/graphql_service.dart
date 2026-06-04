import 'package:graphql_flutter/graphql_flutter.dart';
import '../graphql/queries.dart';

class GraphQLService {
  static late GraphQLClient client;
  static const String endpoint = 'https://your-graphql-endpoint.com/graphql';

  static Future<void> initHive() async {
    await initHiveForFlutter();
    client = GraphQLClient(
      link: HttpLink(endpoint),
      cache: GraphQLCache(store: HiveStore()),
    );
  }

  static Future<QueryResult> queryDocument(
    String document, {
    Map<String, dynamic>? variables,
  }) async {
    return client.query(
      QueryOptions(
        document: gql(document),
        variables: variables ?? {},
        fetchPolicy: FetchPolicy.networkOnly,
      ),
    );
  }

  static Future<QueryResult> mutateDocument(
    String document, {
    Map<String, dynamic>? variables,
  }) async {
    return client.mutate(
      MutationOptions(document: gql(document), variables: variables ?? {}),
    );
  }

  // Specific methods
  static Future<QueryResult> login(String phone) {
    return mutateDocument(loginMutation, variables: {'phone': phone});
  }

  static Future<QueryResult> sendOtp(String phone) {
    return mutateDocument(sendOtpMutation, variables: {'phone': phone});
  }

  static Future<QueryResult> getPlaces({String? category}) {
    return queryDocument(placesQuery, variables: {'category': category});
  }

  static Future<QueryResult> getPlaceDetails(String id) {
    return queryDocument(placeDetailsQuery, variables: {'id': id});
  }

  static Future<QueryResult> addPlace(Map<String, dynamic> input) {
    return mutateDocument(addPlaceMutation, variables: {'input': input});
  }
}
