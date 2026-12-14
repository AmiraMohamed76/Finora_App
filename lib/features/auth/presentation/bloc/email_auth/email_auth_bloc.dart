import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:finora/features/auth/domain/models/user_entity.dart';
import 'package:meta/meta.dart';

part 'email_auth_event.dart';
part 'email_auth_state.dart';

class EmailAuthBloc extends Bloc<EmailAuthEvent, EmailAuthState> {
  EmailAuthBloc() : super(EmailAuthInitial()) {
    on<EmailAuthEvent>((event, emit) {
      // TODO: implement event handler
    });
  }
}
