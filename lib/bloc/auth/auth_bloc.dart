// lib/bloc/auth/auth_bloc.dart
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../models/user_model.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc() : super(AuthInitial()) {
    on<LoginRequested>(_onLoginRequested);
    on<LogoutRequested>(_onLogoutRequested);
    on<CheckAuthStatus>(_onCheckAuthStatus);
  }

  Future<void> _onLoginRequested(
    LoginRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());

    // Simulasi delay login
    await Future.delayed(const Duration(seconds: 1));

    // Validasi login sederhana
    if (event.username == "nauril" && event.password == "password") {
      final user = UserModel(
        username: event.username,
        name: "Nauril Putri Hadining Tyas",
        nrp: "3124521012",
        studyProgram: "Teknik Informatika",
      );

      // Simpan session
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('isLoggedIn', true);
      await prefs.setString('username', user.username);
      await prefs.setString('name', user.name);
      await prefs.setString('nrp', user.nrp);
      await prefs.setString('studyProgram', user.studyProgram);

      emit(Authenticated(user: user));
    } else {
      emit(const AuthError(message: "Username atau password salah"));
    }
  }

  Future<void> _onLogoutRequested(
    LogoutRequested event,
    Emitter<AuthState> emit,
  ) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    emit(Unauthenticated());
  }

  Future<void> _onCheckAuthStatus(
    CheckAuthStatus event,
    Emitter<AuthState> emit,
  ) async {
    final prefs = await SharedPreferences.getInstance();
    final isLoggedIn = prefs.getBool('isLoggedIn') ?? false;

    if (isLoggedIn) {
      final user = UserModel(
        username: prefs.getString('username') ?? '',
        name: prefs.getString('name') ?? '',
        nrp: prefs.getString('nrp') ?? '',
        studyProgram: prefs.getString('studyProgram') ?? '',
      );
      emit(Authenticated(user: user));
    } else {
      emit(Unauthenticated());
    }
  }
}