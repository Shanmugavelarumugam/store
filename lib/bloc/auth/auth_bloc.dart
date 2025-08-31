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
    on<LoginEvent>(_onLogin); // handle login
        on<RestoreSessionEvent>(_onRestoreSession); // ✅ added

  }

  Future<void> _onRequestOtp(
    RequestOtpEvent event,
    Emitter<AuthState> emit,
  ) async {
    print('👉 RequestOtpEvent received for email: ${event.email}');
    emit(AuthLoading());

    try {
      await repository.requestOtp(email: event.email);
      print('✅ OTP request successful for ${event.email}');
      emit(OtpRequestedSuccess());
    } catch (e) {
      print('❌ OTP request failed for ${event.email}: $e');
      emit(AuthError(e.toString()));
    }
  }

  Future<void> _onRegister(RegisterEvent event, Emitter<AuthState> emit) async {
    print(
      '👉 RegisterEvent received with name: ${event.name}, email: ${event.email}',
    );
    emit(AuthLoading());

    try {
      await repository.register(
        name: event.name,
        email: event.email,
        password: event.password,
        phoneNumber: event.phoneNumber,
        otp: event.otp,
      );
      print('✅ Register successful for ${event.email}');
      emit(RegisterSuccess());
    } catch (e) {
      print('❌ Register failed for ${event.email}: $e');
      emit(AuthError(e.toString()));
    }
  }

  Future<void> _onLogin(LoginEvent event, Emitter<AuthState> emit) async {
    print('👉 LoginEvent received for emailOrPhone: ${event.emailOrPhone}');
    emit(AuthLoading());

    try {
      final user = await repository.login(
        emailOrPhone: event.emailOrPhone,
        password: event.password,
      );

      // ✅ Save token & userId
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('auth_token', user.token);
      await prefs.setInt('user_id', user.id);

      // ✅ Print them
      print('✅ Login successful for ${event.emailOrPhone}');
      print('👤 User ID: ${user.id}');
      print('🔑 Token: ${user.token}');

      emit(LoginSuccess(user));
    } catch (e) {
      print('❌ Login failed for ${event.emailOrPhone}: $e');
      emit(AuthError(e.toString()));
    }
  } Future<void> _onRestoreSession(
      RestoreSessionEvent event, Emitter<AuthState> emit) async {
    // ✅ restore saved user without login API
    final user = UserModel(
      id: event.userId,
      name: "Saved User", // you can fetch profile if needed
      email: "",
      token: event.token,
    );
    emit(LoginSuccess(user));
  }

}
