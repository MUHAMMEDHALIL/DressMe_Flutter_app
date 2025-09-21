// Example configuration file for API keys and environment variables
// Copy this file to app_config.dart and replace with your actual API keys

class AppConfig {
  // OpenWeatherMap API Configuration
  // Get your API key from: https://openweathermap.org/api
  static const String openWeatherMapApiKey = 'YOUR_OPENWEATHERMAP_API_KEY_HERE';
  static const String weatherApiBaseUrl = 'http://api.openweathermap.org/data/2.5';
  
  // Firebase Configuration URLs (if needed)
  // Replace with your Firebase project's storage URLs
  static const String firebaseStorageDefaultImage = 
      'https://firebasestorage.googleapis.com/v0/b/YOUR_PROJECT_ID.appspot.com/o/hints%2F3000-beyaz.jpg?alt=media&token=YOUR_TOKEN_HERE';
  
  // Add other configuration constants here
  static const bool isDebugMode = true;
  static const String appVersion = '1.0.0';
}

// Environment-specific configurations
class EnvironmentConfig {
  static const String environment = String.fromEnvironment('ENVIRONMENT', defaultValue: 'development');
  
  static bool get isDevelopment => environment == 'development';
  static bool get isProduction => environment == 'production';
  
  // Get API key from environment or use default
  static String get weatherApiKey {
    const envKey = String.fromEnvironment('OPENWEATHER_API_KEY');
    return envKey.isNotEmpty ? envKey : AppConfig.openWeatherMapApiKey;
  }
}