class AppEnv {
  // For Android emulator, use 10.0.2.2 instead of localhost
  // For iOS simulator, use localhost
  // For physical device, use your computer's IP address
  static const String apiBaseUrl = 'http://10.0.2.2:3000/api';
  
  static String get baseUrl => apiBaseUrl;
}

