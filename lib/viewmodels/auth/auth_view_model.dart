import 'package:flutter/material.dart';
import 'package:freideapos_mobile/Services/auth/auth_service.dart';
import 'package:freideapos_mobile/Services/auth/auth_service.dart';

class AuthViewModel extends ChangeNotifier {
  final AuthService _authService = AuthService();
  String? errorMessage;

  Future<bool> signUp(String email, String password) async{
    try {
      await _authService.signUp(email, password);
      return true;
    } catch (e) {
      errorMessage = e.toString();
      notifyListeners();
      return false;
    }
  }
  
  Future<bool> signIn(String email, String password) async{
    try {
      await _authService.signIn(email, password);
      return true;
    } catch (e) {
      errorMessage = e.toString();
      notifyListeners();
      return false;
    }
  }

}