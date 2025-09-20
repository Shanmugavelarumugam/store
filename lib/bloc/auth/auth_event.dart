import 'package:equatable/equatable.dart';

abstract class AuthEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class RequestOtpEvent extends AuthEvent {
  final String email;
  RequestOtpEvent({required this.email});

  @override
  List<Object?> get props => [email];
}

class RegisterEvent extends AuthEvent {
  final String name;
  final String email;
  final String password;
  final String phoneNumber;
  final String otp;

  RegisterEvent({
    required this.name,
    required this.email,
    required this.password,
    required this.phoneNumber,
    required this.otp,
  });

  @override
  List<Object?> get props => [name, email, password, phoneNumber, otp];
}

// New LoginEvent
class LoginEvent extends AuthEvent {
  final String emailOrPhone;
  final String password;

  LoginEvent({required this.emailOrPhone, required this.password});

  @override
  List<Object?> get props => [emailOrPhone, password];
}
class RestoreSessionEvent extends AuthEvent {
  final String token;
  final int userId;
  RestoreSessionEvent({required this.token, required this.userId});
}
// ✅ Add this at the bottom of your AuthEvent definitions
class LogoutEvent extends AuthEvent {
  @override
  List<Object?> get props => [];
}

