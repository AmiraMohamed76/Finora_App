import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:finora/features/auth/domain/models/user_entity.dart';
import 'package:finora/features/auth/domain/repositories/email_auth_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'email_auth_event.dart';

part 'email_auth_state.dart';

class EmailAuthBloc extends Bloc<EmailAuthEvent, EmailAuthState> {
  final EmailAuthRepository emailAuthRepository;

  EmailAuthBloc({required this.emailAuthRepository})
    : super(EmailAuthInitial()) {
    on<SignUpWithEmailEvent>(_onSignUpWithEmail);
    on<SignInWithEmailEvent>(_onSignInWithEmail);
    on<ResetPasswordEvent>(_onResetPassword);
    on<VerifyPasswordResetOtpEvent>(_onVerifyPasswordResetOtp);
    on<UpdatePasswordEvent>(_onUpdatePassword);
  }


  FutureOr<void> _onSignUpWithEmail(
    SignUpWithEmailEvent event,
    Emitter<EmailAuthState> emit,
  ) async {
    emit(EmailAuthLoading());
    final result = await emailAuthRepository.signUpWithEmail(
      email: event.email,
      password: event.password,
      name: event.name,
    );
    result.fold(
      (failure) => emit(EmailAuthError(failure.message)),
      (user) => emit(EmailAuthSuccess(user)),
    );
  }

  FutureOr<void> _onSignInWithEmail(
    SignInWithEmailEvent event,
    Emitter<EmailAuthState> emit,
  ) async {
    emit(EmailAuthLoading());
    final result = await emailAuthRepository.signInWithEmail(
      email: event.email,
      password: event.password,
    );
    result.fold(
      (failure) => emit(EmailAuthError(failure.message)),
      (user) => emit(EmailAuthSuccess(user)),
    );
  }

  FutureOr<void> _onResetPassword(
    ResetPasswordEvent event,
    Emitter<EmailAuthState> emit,
  ) async{
    emit(EmailAuthLoading());
    final result = await emailAuthRepository.resetPassword(
      email: event.email,
    );
    result.fold(
      (failure) => emit(EmailAuthError(failure.message)),
      (_) => emit(PasswordResetOtpSentState('OTP sent to your email')),
    );
  }

  FutureOr<void> _onVerifyPasswordResetOtp(
    VerifyPasswordResetOtpEvent event,
    Emitter<EmailAuthState> emit,
  ) async{
    emit(EmailAuthLoading());
    final result = await emailAuthRepository.verifyPasswordResetOtp(
      email: event.email,
      otp: event.otp,
    );
    result.fold(
      (failure) => emit(EmailAuthError(failure.message)),
      (_) => emit(PasswordResetOtpVerifyState()),
    );
  }

  FutureOr<void> _onUpdatePassword(
    UpdatePasswordEvent event,
    Emitter<EmailAuthState> emit,
  ) async{
    emit(EmailAuthLoading());
    final result = await emailAuthRepository.updatePassword(
      password: event.password,
    );
    result.fold(
      (failure) => emit(EmailAuthError(failure.message)),
      (_) => emit(PasswordUpdated()),
    );
  }
}
