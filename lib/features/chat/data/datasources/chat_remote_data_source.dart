import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:skin_disease_detect/core/constants/app_constants.dart';
import 'package:skin_disease_detect/core/errors/exceptions.dart';
import 'package:skin_disease_detect/core/network/network_module.dart'; // Ensure Dio is available

abstract class ChatRemoteDataSource {
  Future<String> sendMessage(String message);
}

@LazySingleton(as: ChatRemoteDataSource)
class ChatRemoteDataSourceImpl implements ChatRemoteDataSource {
  final Dio dio;

  ChatRemoteDataSourceImpl(this.dio);

  @override
  Future<String> sendMessage(String message) async {
    // Construct the formatted message (prompt engineering)
    final formattedMessage = '''
$message

As a medical expert, please provide a comprehensive response including:
- Detailed explanation of the condition/topic
- Common symptoms and signs
- Possible causes and risk factors
- Diagnosis methods
- Treatment options and management
- Prevention strategies
- When to seek medical help

Please write in clear, professional language using plain text only without any formatting symbols (no asterisks, hash signs, etc). Provide complete and accurate medical information.
''';

    final body = {
      "contents": [
        {
          "parts": [
            {"text": formattedMessage}
          ]
        }
      ],
      "generationConfig": {
        "temperature": 0.7,
        "maxOutputTokens": 1024,
        "topP": 0.8,
        "topK": 40
      },
      "safetySettings": [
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

    try {
      final response = await dio.post(
        AppConstants.getFullModelUrl(),
        data: body, // Dio handles JSON encoding if data is Map, but header must be set.
        // Actually NetworkModule usually sets Content-Type json. 
        // If not, we set it.
      );

      if (response.statusCode == 200) {
        final data = response.data;
        if (data['candidates'] != null &&
            data['candidates'].isNotEmpty &&
            data['candidates'][0]['content'] != null &&
            data['candidates'][0]['content']['parts'] != null &&
            data['candidates'][0]['content']['parts'].isNotEmpty) {
          
          String responseText = data['candidates'][0]['content']['parts'][0]['text'];
          return _cleanResponseText(responseText);
        }
        throw ServerException('No response text found in API response');
      } else {
        throw ServerException('HTTP ${response.statusCode}: ${response.data}');
      }
    } on DioException catch (e) {
      throw ServerException(e.message ?? 'Network error');
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  String _cleanResponseText(String text) {
    text = text.replaceAll('**', '')
               .replaceAll('*', '')
               .replaceAll('__', '')
               .replaceAll('_', '')
               .replaceAll('~~', '')
               .replaceAll('`', '')
               .replaceAll('#', '')
               .replaceAll(RegExp(r'[ ]{2,}'), ' ')
               .trim();
    return text;
  }
}
