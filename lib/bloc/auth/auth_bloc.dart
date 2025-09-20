import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:store/data/models/user_model.dart';
import 'auth_event.dart';
import 'auth_state.dart';
import 'package:store/data/repositories/auth_repository.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepository repository;

  AuthBloc({required this.repository}) : super(AuthInitial()) {
    on<RequestOtpEvent>(_onRequestOtp);
    on<RegisterEvent>(_onRegister);
    on<LoginEvent>(_onLogin);
    on<RestoreSessionEvent>(_onRestoreSession);
    on<LogoutEvent>(_onLogout); // ✅ handle logout
  }

Future<void> _onRequestOtp(
    RequestOtpEvent event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    try {
      await repository.requestOtp(email: event.email);
      emit(OtpRequestedSuccess());
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }


  Future<void> _onRegister(RegisterEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    try {
      await repository.register(
        name: event.name,
        email: event.email,
        password: event.password,
        phoneNumber: event.phoneNumber,
        otp: event.otp,
      );
      emit(RegisterSuccess());
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }

Future<void> _onLogin(LoginEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    try {
      final user = await repository.login(
        emailOrPhone: event.emailOrPhone,
        password: event.password,
      );

      // Save full user info
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('auth_token', user.token);
      await prefs.setInt('user_id', user.id);
      await prefs.setString('user_name', user.name);
      await prefs.setString('user_email', user.email);
      if (user.phoneNumber != null) {
        await prefs.setString('user_phone', user.phoneNumber!);
      }

      emit(LoginSuccess(user));
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }


  Future<void> _onRestoreSession(
    RestoreSessionEvent event,
    Emitter<AuthState> emit,
  ) async {
    final prefs = await SharedPreferences.getInstance();
    final user = UserModel(
      id: event.userId,
      name: prefs.getString('user_name') ?? 'Saved User',
      email: prefs.getString('user_email') ?? '',
      phoneNumber: prefs.getString('user_phone'),
      token: event.token,
    );
    emit(LoginSuccess(user));
  }


  // ✅ New Logout handler
  Future<void> _onLogout(LogoutEvent event, Emitter<AuthState> emit) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear(); // remove token and user info
    emit(AuthInitial()); // reset state
  }
}
