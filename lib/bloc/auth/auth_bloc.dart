import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../models/user_model.dart';
import '../../repository/auth_repository.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepository _repository = AuthRepository();

  AuthBloc() : super(const AuthState()) {
    on<AuthLoginRequested>((event, emit) async {
      emit(state.copyWith(status: AuthStatus.loading, error: null));
      try {
        final user = await _repository.loginWithPhone(event.phoneNumber);
        emit(state.copyWith(status: AuthStatus.authenticated, user: user));
      } catch (error) {
        emit(
          state.copyWith(status: AuthStatus.failure, error: error.toString()),
        );
      }
    });

    on<AuthLogoutRequested>((event, emit) async {
      emit(const AuthState());
    });
  }
}
