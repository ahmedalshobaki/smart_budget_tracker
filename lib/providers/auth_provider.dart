import 'package:firebase_auth/firebase_auth.dart' as fba;
import 'package:flutter/material.dart';

class AuthProvider extends ChangeNotifier {
  fba.User? _user;
  bool _isLoading = true;

  fba.User? get user => _user;
  bool get isLoading => _isLoading;

  AuthProvider() {
    _listenToAuthChanges();
  }

  void _listenToAuthChanges() {
    fba.FirebaseAuth.instance.authStateChanges().listen((fba.User? currentUser) {
      _user = currentUser;
      _isLoading = false;
      notifyListeners();
    });
  }

  // ──────────────────────────────
  // الدالة المطلوبة هنا بالضبط
  // ──────────────────────────────
Future<void> login(String email, String password) async {
  try {
    await fba.FirebaseAuth.instance.signInWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );
  } on fba.FirebaseAuthException catch (e) {
    // يمكن إضافة تسجيل للخطأ أو تحويله
    print('Firebase Auth Error: ${e.code} - ${e.message}');
    rethrow;
  } catch (e) {
    print('Unexpected Error: $e');
    rethrow;
  }
}

  Future<void> logout() async {
    await fba.FirebaseAuth.instance.signOut();
  }
}