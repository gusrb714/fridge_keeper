import 'dart:convert';
import 'package:http/http.dart' as http;

class GeminiService {
  static const String apiKey =
      '';

  static Future<Map<String, dynamic>> getRecipe({
    required String ingredients,
    required bool isDiet,
  }) async {
    try {
      final response = await http.post(
        Uri.parse(
          'https://openrouter.ai/api/v1/chat/completions',
        ),
        headers: {
          'Authorization': 'Bearer $apiKey',
          'Content-Type': 'application/json',
          'HTTP-Referer': 'http://localhost',
          'X-Title': 'FridgeKeeper',
        },
        body: jsonEncode({
          "model": "openai/gpt-oss-120b:free",
          "messages": [
            {
              "role": "user",
              "content": """
냉장고 재료:
$ingredients

레시피 종류:
${isDiet ? "다이어트 식단" : "일반 식단"}

위 재료를 활용해서 레시피를 추천해줘.

반드시 아래 JSON 형식으로만 답변해.

{
  "recipe": "",
  "calories": "",
  "protein": "",
  "carbs": "",
  "fat": ""
}
"""
            }
          ]
        }),
      );

      final data = jsonDecode(response.body);

      if (data['error'] != null) {
        return {
          "recipe": data['error']['message'],
          "calories": "-",
          "protein": "-",
          "carbs": "-",
          "fat": "-",
        };
      }

      final text =
      data['choices'][0]['message']['content'];

      final cleanedText = text
          .replaceAll('```json', '')
          .replaceAll('```', '')
          .trim();

      try {
        return jsonDecode(cleanedText);
      } catch (_) {
        return {
          "recipe": cleanedText,
          "calories": "-",
          "protein": "-",
          "carbs": "-",
          "fat": "-",
        };
      }
    } catch (e) {
      return {
        "recipe": "오류 발생: $e",
        "calories": "-",
        "protein": "-",
        "carbs": "-",
        "fat": "-",
      };
    }
  }
}