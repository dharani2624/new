import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class RegisteredUser {
  final String fullName;
  final String email;
  final String mobileNumber;
  final String passwordHash;

  const RegisteredUser({
    required this.fullName,
    required this.email,
    required this.mobileNumber,
    required this.passwordHash,
  });

  Map<String, dynamic> toJson() => {
        'fullName': fullName,
        'email': email,
        'mobileNumber': mobileNumber,
        'passwordHash': passwordHash,
      };

  factory RegisteredUser.fromJson(Map<String, dynamic> json) => RegisteredUser(
        fullName: json['fullName'] as String? ?? '',
        email: json['email'] as String? ?? '',
        mobileNumber: json['mobileNumber'] as String? ?? '',
        passwordHash: json['passwordHash'] as String? ?? '',
      );
}

class AuthService {
  static const _userKey = 'urbania_registered_user';
  static const _salt = 'urbania_civic_salt_v1';

  /// Simple deterministic salted hash so plaintext passwords are never stored.
  String hashPassword(String password) {
    final bytes = utf8.encode('$_salt:$password');
    var h = 2166136261;
    for (final b in bytes) {
      h ^= b;
      h = (h * 16777619) & 0xFFFFFFFF;
    }
    return h.toRadixString(16).padLeft(8, '0');
  }

  Future<void> registerUser({
    required String fullName,
    required String email,
    required String mobileNumber,
    required String password,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final user = RegisteredUser(
      fullName: fullName.trim(),
      email: email.trim().toLowerCase(),
      mobileNumber: mobileNumber.trim(),
      passwordHash: hashPassword(password),
    );
    await prefs.setString(_userKey, jsonEncode(user.toJson()));
  }

  Future<RegisteredUser?> getRegisteredUser() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_userKey);
    if (raw == null || raw.isEmpty) return null;
    try {
      return RegisteredUser.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    } catch (_) {
      return null;
    }
  }
}
