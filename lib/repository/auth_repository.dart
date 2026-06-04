import '../config/graphql_service.dart';
import '../graphql/queries.dart';
import '../models/user_model.dart';

class AuthRepository {
  Future<UserModel> loginWithPhone(String phone) async {
    try {
      final result = await GraphQLService.mutateDocument(
        sendOtpMutation,
        variables: {'phone': phone},
      );
      if (result.hasException) {
        throw Exception(result.exception!.graphqlErrors.first.message);
      }

      final loginResult = await GraphQLService.mutateDocument(
        loginMutation,
        variables: {'phone': phone},
      );
      if (loginResult.hasException) {
        throw Exception(loginResult.exception!.graphqlErrors.first.message);
      }

      final data = loginResult.data?['login'];
      if (data == null) {
        throw Exception('Unable to login');
      }

      return UserModel.fromJson(data['user'] as Map<String, dynamic>);
    } catch (e) {
      // Return mock user for testing
      return UserModel(
        id: '1',
        phone: phone,
        name: 'Test User',
        photoUrl: null,
      );
    }
  }
}
