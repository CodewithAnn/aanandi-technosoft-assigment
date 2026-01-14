import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/errors/error_handler.dart';
import '../data/auth_repository.dart';
import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final AuthRepository repository;

  AuthCubit(this.repository) : super(AuthInitial());

  Future<void> checkAuth() async {
    debugPrint('🔍 checkAuth() STARTED'); 

    emit(AuthLoading());

    try {
      final session = repository.client.auth.currentSession;
      debugPrint('Session check: $session'); 

      if (session != null) {
        debugPrint('✅ User authenticated');
        emit(AuthAuthenticated());
      } else {
        debugPrint('❌ No session, unauthenticated');
        emit(AuthUnauthenticated());
      }
    } catch (e) {
      debugPrint('❌ Error in checkAuth: $e');
      emit(AuthUnauthenticated());
    }

    debugPrint('🔍 checkAuth() FINISHED');
  }

  Future<void> login(String email, String password) async {
    emit(AuthLoading());
    try {
      await repository.login(email, password);
      emit(AuthAuthenticated());
    } catch (e) {
      emit(AuthError(ErrorHandler.handle(e)));
    }
  }

  Future<void> register(String email, String password) async {
    emit(AuthLoading());
    try {
      await repository.register(email, password);
      emit(AuthAuthenticated());
    } catch (e) {
      emit(AuthError(ErrorHandler.handle(e)));
    }
  }

  Future<void> logout() async {
    await repository.logout();
    emit(AuthUnauthenticated());
  }
}
