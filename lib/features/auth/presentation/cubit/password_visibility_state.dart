part of 'password_visibility_cubit.dart';

class PasswordVisibilityState extends Equatable {
  final bool isPasswordVisible;

  const PasswordVisibilityState({this.isPasswordVisible = false});

  PasswordVisibilityState copyWith({bool? isPasswordVisible}) {
    return PasswordVisibilityState(
      isPasswordVisible: isPasswordVisible ?? this.isPasswordVisible,
    );
  }

  @override
  List<Object> get props => [isPasswordVisible];
}
