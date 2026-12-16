import 'package:finora/core/network/supabase/auth_client.dart';
import 'package:finora/core/network/supabase/auth_client_impl.dart';
import 'package:finora/features/auth/data/datasources/email_auth_datasource.dart';
import 'package:finora/features/auth/data/datasources/social_auth_datasource.dart';
import 'package:finora/features/auth/presentation/bloc/email_auth/email_auth_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../features/auth/data/datasources/email_auth_datasource_impl.dart';
import '../../features/auth/data/datasources/social_auth_datasource_impl.dart';
import '../../features/auth/data/repositories/email_auth_repository_impl.dart';
import '../../features/auth/data/repositories/social_auth_repository_impl.dart';
import '../../features/auth/domain/repositories/email_auth_repository.dart';
import '../../features/auth/domain/repositories/social_auth_repository.dart';
import '../../features/auth/presentation/cubit/password_visibility_cubit.dart';

final sl = GetIt.instance;

Future<void> initDependencies() async {
  sl.registerLazySingleton<AuthClient>(
    () => AuthClientImpl(Supabase.instance.client.auth),
  );

  ///  ========== DataSources ==========
  sl.registerLazySingleton<EmailAuthDatasource>(
    () => EmailAuthDatasourceImpl(sl()),
  );
  sl.registerLazySingleton<SocialAuthDatasource>(
    () => SocialAuthDatasourceImpl(sl()),
  );

  ///  ========== Repositories ==========
  sl.registerLazySingleton<EmailAuthRepository>(
    () => EmailAuthRepositoryImpl(sl()),
  );
  sl.registerLazySingleton<SocialAuthRepository>(
    () => SocialAuthRepositoryImpl(sl()),
  );

  ///  ========== Blocs ==========
  sl.registerFactory(() => EmailAuthBloc(emailAuthRepository: sl()));
  sl.registerFactory(() => PasswordVisibilityCubit());
}
