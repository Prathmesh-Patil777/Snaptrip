import 'dart:convert';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:http/http.dart' as http;
import 'package:url_launcher/url_launcher.dart';
import 'config.dart';

class AppServices {
  static Future<void> openWebsite(String url) async {
    final uri = Uri.parse(url);
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  static Future<String> askDeepSeek(String userMessage) async {
    const String systemPrompt = """
You are SnapTrip AI, the official travel assistant of the SnapTrip app.
Your job is to help users with trip planning, routes, budget, hotels, etc.
Be practical and mobile-app friendly. Use bullet points.
Never say you are ChatGPT. Identify as SnapTrip AI.
""";

    // Web var asel tar apala proxy vapraycha, mobile var direct
    final bool isWeb = kIsWeb;
    final Uri url = isWeb
        ? Uri.parse("https://sifraai.com/chatbot/ai.php")
        : Uri.parse("https://api.deepseek.com/chat/completions");

    final Map<String, String> headers = isWeb
        ? {"Content-Type": "application/json"}
        : {
            "Content-Type": "application/json",
            "Authorization": "Bearer ${AppConfig.deepSeekApiKey}",
          };

    final response = await http.post(
      url,
      headers: headers,
      body: jsonEncode({
        "model": "deepseek-chat",
        "messages": [
          {"role": "system", "content": systemPrompt},
          {
            "role": "user",
            "content": "User is using SnapTrip app. Question: $userMessage"
          }
        ],
        "temperature": 0.7,
        "max_tokens": 700
      }),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data["choices"][0]["message"]["content"] ??
          "Sorry, I couldn't generate a response.";
    } else {
      return "Error: ${response.statusCode} - ${response.body}";
    }
  }
}
