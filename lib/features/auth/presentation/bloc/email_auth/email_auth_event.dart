part of 'email_auth_bloc.dart';

abstract class EmailAuthEvent extends Equatable {
  const EmailAuthEvent();

  @override
  List<Object> get props => [];
}

class TogglePasswordVisibilityEvent extends EmailAuthEvent {}

class SignUpWithEmailEvent extends EmailAuthEvent {
  final String email;
  final String password;
  final String name;

  const SignUpWithEmailEvent({
    required this.email,
    required this.password,
    required this.name,
  });

  @override
  List<Object> get props => [email, password, name];
}

class SignInWithEmailEvent extends EmailAuthEvent {
  final String email;
  final String password;

  const SignInWithEmailEvent({required this.email, required this.password});

  @override
  List<Object> get props => [email, password];
}

class ResetPasswordEvent extends EmailAuthEvent {
  final String email;

  const ResetPasswordEvent({required this.email});

  @override
  List<Object> get props => [email];
}

class VerifyPasswordResetOtpEvent extends EmailAuthEvent {

  final String email;
  final String otp;

  const VerifyPasswordResetOtpEvent({required this.email, required this.otp});

  @override
  List<Object> get props => [email, otp];

}

class UpdatePasswordEvent extends EmailAuthEvent {
  final String password;

  const UpdatePasswordEvent({required this.password});

  @override
  List<Object> get props => [password];

}
