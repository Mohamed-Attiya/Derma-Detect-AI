// ignore_for_file: avoid_print
import 'dart:convert';
import 'package:dio/dio.dart';
import '../../constants/app_constants.dart';
class GeminiService
{
  final Dio _dio;
  GeminiService() : _dio = Dio()
  {
    _dio.options.connectTimeout = const Duration(seconds: 30);
    _dio.options.receiveTimeout = const Duration(seconds: 30);
  }
  Future<String> sendMessage(String message) async
  {
    final url = AppConstants.getFullModelUrl();
    print('Using URL: $url');
    print('Using Model: ${AppConstants.model}');
    print('Message: $message');
    final formattedMessage = '''
$message

s a medical expert, please provide a comprehensive response including:

- Detailed explanation of the condition/topic
- Common symptoms and signs
- Possible causes and risk factors
- Diagnosis methods
- Treatment options and management
- Prevention strategies
- When to seek medical help

Please write in clear, professional language using plain text only without any formatting symbols. Provide complete and accurate medical information.
''';

    final body =
    {
      "contents":
      [
        {
          "parts": [
            {"text": formattedMessage}
          ]
        }
      ],
      "generationConfig":
      {
        "temperature": 0.7,
        "maxOutputTokens": 1024,
        "topP": 0.8,
        "topK": 40
      },
      "safetySettings":
      [
        {
          "category": "HARM_CATEGORY_HARASSMENT",
          "threshold": "BLOCK_MEDIUM_AND_ABOVE"
        },
        {
          "category": "HARM_CATEGORY_HATE_SPEECH",
          "threshold": "BLOCK_MEDIUM_AND_ABOVE"
        }
      ]
    };
    try
    {
      print('Sending request...');
      final response = await _dio.post(
        url,
        data: jsonEncode(body),
        options: Options(
          headers:
          {
            'Content-Type': 'application/json',
          },
        ),
      );
      print('Response status: ${response.statusCode}');
      if (response.statusCode == 200)
      {
        final data = response.data;
        String? responseText;
        if (data['candidates'] != null &&
            data['candidates'].isNotEmpty &&
            data['candidates'][0]['content'] != null &&
            data['candidates'][0]['content']['parts'] != null &&
            data['candidates'][0]['content']['parts'].isNotEmpty)
        {
          responseText = data['candidates'][0]['content']['parts'][0]['text'];
          responseText = _cleanResponseText(responseText!);
        }
        if (responseText != null && responseText.isNotEmpty)
        {
          print('Cleaned response length: ${responseText.length} characters');
          return responseText;
        } else
        {
          throw Exception('No response text found in API response');
        }
      } else
      {
        throw Exception('HTTP ${response.statusCode}: ${response.data}');
      }
    } on DioException catch (e)
    {
      print('Dio Error: ${e.type}');
      print('Message: ${e.message}');
      if (e.response != null)
      {
        final statusCode = e.response!.statusCode;
        final errorData = e.response!.data;
        throw Exception('API Error ($statusCode): $errorData');
      } else
      {
        throw Exception('Network error: ${e.message}');
      }
    } catch (e)
    {
      print('Unexpected error: $e');
      throw Exception('Unexpected error: $e');
    }
  }
  String _cleanResponseText(String text)
  {
    text = text.replaceAll('**', '');
    text = text.replaceAll('*', '');
    text = text.replaceAll('__', '');
    text = text.replaceAll('_', '');
    text = text.replaceAll('~~', '');
    text = text.replaceAll('`', '');
    text = text.replaceAll('#', '');
    text = text.replaceAll(RegExp(r'[ ]{2,}'), ' ');
    text = text.trim();
    return text;
  }
  int min(int a, int b) => a < b ? a : b;
}