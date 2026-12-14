import 'package:finora/core/network/supabase/auth_client.dart';
import 'package:finora/core/network/supabase/auth_client_impl.dart';
import 'package:get_it/get_it.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final sl = GetIt.instance;

Future<void> initDependencies() async {
  sl.registerLazySingleton<AuthClient>(
    () => AuthClientImpl(Supabase.instance.client.auth),
  );
}
