import 'package:flutter_dotenv/flutter_dotenv.dart';

class EnvConfig {
  static final String supabaseUrl = dotenv.env['SUPABASE_URL'] ?? '';
  static final String supabasePublishKey = dotenv.env['SUPABASE_PUBLISH_KEY'] ?? '';
  static final String googleClientId = dotenv.env['GOOGLE_WEB_CLIENT_ID'] ?? '';
}