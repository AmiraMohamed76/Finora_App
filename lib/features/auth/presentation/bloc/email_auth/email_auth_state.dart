part of 'email_auth_bloc.dart';

abstract class EmailAuthState extends Equatable {
  const EmailAuthState();

  @override
  List<Object> get props => [];
}

class EmailAuthInitial extends EmailAuthState {}


class EmailAuthLoading extends EmailAuthState {}

class EmailAuthSuccess extends EmailAuthState {
  final UserEntity user;

  const EmailAuthSuccess(this.user);

  @override
  List<Object> get props => [user];
}

class EmailAuthError extends EmailAuthState {
  final String message;

  const EmailAuthError(this.message);

  @override
  List<Object> get props => [message];
}

class PasswordResetOtpSentState extends EmailAuthState {
  final String message;

  const PasswordResetOtpSentState(this.message);

  @override
  List<Object> get props => [message];
}

class PasswordResetOtpVerifyState extends EmailAuthState {}

class PasswordUpdated extends EmailAuthState {}
