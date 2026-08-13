import 'package:flutter_dotenv/flutter_dotenv.dart';

/// Contentstack Delivery API configuration, loaded from `.env` (see
/// `.env.example`). Only the read-only Delivery Token belongs here — never
/// the Management Token, which is only used by the one-time setup script
/// under `contentstack/scripts/`.
class AppConfig {
  AppConfig._();

  static String get apiKey => dotenv.get('CONTENTSTACK_API_KEY');

  static String get deliveryToken => dotenv.get('CONTENTSTACK_DELIVERY_TOKEN');

  static String get environment =>
      dotenv.get('CONTENTSTACK_ENVIRONMENT', fallback: 'development');

  static String get baseUrl => dotenv.get(
        'CONTENTSTACK_BASE_URL',
        fallback: 'https://cdn.contentstack.io',
      );
}
