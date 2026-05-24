import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import '../constants/app_constants.dart';
import '../models/prize.dart';

class EmailService {
  static Future<bool> send({
    required String userName,
    required String userEmail,
    required Prize prize,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('https://api.emailjs.com/api/v1.0/email/send'),
        headers: const {
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'service_id': kEmailJsServiceId,
          'template_id': kEmailJsTemplateId,
          'user_id': kEmailJsPublicKey,
          'template_params': {
            'to_email': userEmail,
            'to_name': userName,
            'prize_emoji': prize.emoji,
            'prize_text': prize.emailText,
            'company_name': 'RobinFood',
          },
        }),
      );
      debugPrint('EMAIL STATUS: ${response.statusCode}');
      debugPrint('EMAIL BODY: ${response.body}');

      return response.statusCode == 200;
    } catch (e) {
      debugPrint('EMAIL ERROR: $e');
      return false;
    }
  }
}
