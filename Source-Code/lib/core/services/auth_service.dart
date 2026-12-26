import 'dart:convert';
import '../database/app_database.dart';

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

  factory RegisteredUser.fromMap(Map<String, dynamic> map) => RegisteredUser(
        fullName: map['full_name'] as String? ?? '',
        email: map['email'] as String? ?? '',
        mobileNumber: map['mobile_number'] as String? ?? '',
        passwordHash: map['password_hash'] as String? ?? '',
      );
}

class AuthService {
  static const _salt = 'urbania_civic_salt_v1';
  final AppDatabase _db = AppDatabase.instance;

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
    await _db.setAllLoggedOut();
    await _db.upsertUser({
      'full_name': fullName.trim(),
      'email': email.trim().toLowerCase(),
      'mobile_number': mobileNumber.trim(),
      'password_hash': hashPassword(password),
      'is_logged_in': 1,
    });
  }

  Future<RegisteredUser?> getRegisteredUser() async {
    final row = await _db.getLatestUser();
    if (row == null) return null;
    return RegisteredUser.fromMap(row);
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

    await _db.updateUser(user.email, {'is_logged_in': 1});
    return true;
  }

  Future<void> logout() async {
    await _db.setAllLoggedOut();
  }

  Future<bool> isLoggedIn() async {
    final row = await _db.getLatestUser();
    if (row == null) return false;
    return (row['is_logged_in'] as int? ?? 0) == 1;
  }

  Future<bool> resetPassword({
    required String email,
    required String newPassword,
  }) async {
    final user = await getRegisteredUser();
    if (user == null) return false;
    if (user.email != email.trim().toLowerCase()) return false;

    await _db.updateUser(user.email, {
      'password_hash': hashPassword(newPassword),
    });
    return true;
  }

  Future<void> updateProfile({
    required String fullName,
    required String email,
    required String mobileNumber,
  }) async {
    final existing = await getRegisteredUser();
    if (existing == null) {
      await _db.upsertUser({
        'full_name': fullName.trim(),
        'email': email.trim().toLowerCase(),
        'mobile_number': mobileNumber.trim(),
        'password_hash': '',
        'is_logged_in': 1,
      });
      return;
    }
    await _db.updateUser(existing.email, {
      'full_name': fullName.trim(),
      'email': email.trim().toLowerCase(),
      'mobile_number': mobileNumber.trim(),
    });
  }

  Future<void> deleteAccount(String email) async {
    await _db.deleteUserByEmail(email);
  }
}
