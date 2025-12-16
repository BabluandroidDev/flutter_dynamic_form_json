import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/screen_config.dart';

class MockApiService {
  Future<ScreenConfig> fetchFormConfig() async {
    await Future.delayed(const Duration(milliseconds: 500));
    final jsonStr =
    await rootBundle.loadString('assets/json/profile_form.json');
    final decoded = jsonDecode(jsonStr)[0];
    return ScreenConfig.fromJson(decoded);
  }
}
