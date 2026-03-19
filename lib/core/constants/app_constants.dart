class AppConstants
{
  static const String apiKey = "AIzaSyApySTO1eIY8TLbkpKtmx-nqguYSue5VVI";
  static const String baseGeminiUrl = "https://generativelanguage.googleapis.com/v1";
  static const String model = "gemini-2.0-flash";
  static String getFullModelUrl()
  {
    return "$baseGeminiUrl/models/$model:generateContent?key=$apiKey";
  }
  static String getModelsUrl()
  {
    return "$baseGeminiUrl/models?key=$apiKey";
  }
  static const String appName = 'Skin Disease Detection';
  static const String baseUrl = 'https://michigan-affair-shanghai-reactions.trycloudflare.com';
  static const String analysisCollection = 'skin_analysis';
  static const String placeholderImage = 'assets/images/placeholder.png';
  static const String usersCollection = 'users';
}