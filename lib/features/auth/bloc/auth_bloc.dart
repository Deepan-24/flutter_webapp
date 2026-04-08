import 'package:flutter_bloc/flutter_bloc.dart';
import 'auth_event.dart';
import 'auth_repositary.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepository authRepository;

  AuthBloc(this.authRepository) : super(AuthInitial()) {

    on<LoginRequested>((event, emit) async {
      emit(AuthLoading());
      try {
        final userEmail = await authRepository.login(
          event.email,
          event.password,
        );
        emit(AuthAuthenticated(userEmail));
      } catch (e) {
        emit(AuthFailure("Login failed"));
      }
    });
    on<LogoutRequested>((event, emit) {
      emit(AuthUnauthenticated());
    });
  }
}
