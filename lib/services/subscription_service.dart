import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter/foundation.dart';
import '../config/backend_config.dart';

class SubscriptionStatus {
  final bool active;
  final String plan;
  final String provider;
  final DateTime? expiresAt;

  SubscriptionStatus({
    required this.active,
    required this.plan,
    required this.provider,
    required this.expiresAt,
  });

  factory SubscriptionStatus.fromJson(Map<String, dynamic> json) {
    return SubscriptionStatus(
      active: json['active'] ?? false,
      plan: json['plan'] ?? 'free',
      provider: json['provider'] ?? 'debug',
      expiresAt: json['expires_at'] != null
          ? DateTime.tryParse(json['expires_at'])
          : null,
    );
  }
}

class SubscriptionService {
  /// 🔎 Estado actual
  static Future<SubscriptionStatus> getStatus(String uid) async {
    final url = Uri.parse(
      '${BackendConfig.baseUrl}/api/subscription/status?uid=$uid',
    );

    try {
      final res = await http.get(url);
      if (res.statusCode != 200) {
        throw Exception(res.body);
      }
      return SubscriptionStatus.fromJson(jsonDecode(res.body));
    } catch (e) {
      debugPrint("❌ getStatus error: $e");
      return SubscriptionStatus(
        active: false,
        plan: 'free',
        provider: 'debug',
        expiresAt: null,
      );
    }
  }

  /// ✅ CAMBIO DE PLAN (DEBUG / STRIPE FUTURO)
  static Future<bool> setPlan({
    required String uid,
    required String plan,
  }) async {
    final url = Uri.parse('${BackendConfig.baseUrl}/api/subscription/set');

    try {
      final res = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'uid': uid, 'plan': plan}),
      );

      return res.statusCode == 200;
    } catch (e) {
      debugPrint("❌ setPlan error: $e");
      return false;
    }
  }
}
