import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:imagine_me/models/api_models/style_model.dart';

class StyleApiService {
  static const String baseUrl =
      "https://imagine-ai-dot-chatbotai-477115.el.r.appspot.com";

  static Future<List<StyleModel>> fetchStyles() async {
    final response = await http.get(Uri.parse('$baseUrl/styles'));

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      return data.map((e) => StyleModel.fromJson(e)).toList();
    } else {
      throw Exception('Failed to load styles');
    }
  }
}
