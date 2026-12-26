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
  static const _sessionKey = 'urbania_is_logged_in';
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
    await prefs.setBool(_sessionKey, true);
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

  Future<bool> login({
    required String email,
    required String password,
  }) async {
    final user = await getRegisteredUser();
    if (user == null) return false;
    final matchesEmail = user.email == email.trim().toLowerCase();
    final matchesPassword = user.passwordHash == hashPassword(password);
    if (!matchesEmail || !matchesPassword) return false;

    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_sessionKey, true);
    return true;
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_sessionKey, false);
  }

  Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_sessionKey) ?? false;
  }

  Future<bool> resetPassword({
    required String email,
    required String newPassword,
  }) async {
    final user = await getRegisteredUser();
    if (user == null) return false;
    if (user.email != email.trim().toLowerCase()) return false;

    final prefs = await SharedPreferences.getInstance();
    final updated = RegisteredUser(
      fullName: user.fullName,
      email: user.email,
      mobileNumber: user.mobileNumber,
      passwordHash: hashPassword(newPassword),
    );
    await prefs.setString(_userKey, jsonEncode(updated.toJson()));
    return true;
  }

  Future<void> updateProfile({
    required String fullName,
    required String email,
    required String mobileNumber,
  }) async {
    final existing = await getRegisteredUser();
    final prefs = await SharedPreferences.getInstance();
    final updated = RegisteredUser(
      fullName: fullName.trim(),
      email: email.trim().toLowerCase(),
      mobileNumber: mobileNumber.trim(),
      passwordHash: existing?.passwordHash ?? '',
    );
    await prefs.setString(_userKey, jsonEncode(updated.toJson()));
  }
}
