/// Unified interface for AI capabilities in Flutter Buddy.
class BuddyAI {
  static BuddyAIProvider? _provider;

  /// Sets the AI provider (e.g. OpenAI, Gemini, etc.).
  static void setProvider(BuddyAIProvider provider) {
    _provider = provider;
  }

  /// Generates text based on a prompt.
  static Future<String?> generateText(String prompt) async {
    return _provider?.generateText(prompt);
  }

  /// Analyzes an image and returns a description.
  static Future<String?> analyzeImage(String imagePath) async {
    return _provider?.analyzeImage(imagePath);
  }
}

/// Abstract class for AI providers.
abstract class BuddyAIProvider {
  Future<String?> generateText(String prompt);
  Future<String?> analyzeImage(String imagePath);
}
