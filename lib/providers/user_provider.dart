import 'package:flutter/material.dart';
import 'package:softgreen/models/response/PerfilResponse.dart';
import 'package:softgreen/models/response/PerfilUpdate.dart';
import 'package:softgreen/services/auth_service.dart';

class UserProvider extends ChangeNotifier {
  PerfilResponse? _user;
  bool _isLoading = false;
  final AuthService _authService = AuthService();

  PerfilResponse? get user => _user;
  bool get isLoading => _isLoading;

  Future<void> fetchProfile() async {
    _isLoading = true;
    notifyListeners();

    try {
      _user = await _authService.getProfile();
    } catch (e) {
      print("Error fetching profile: $e");
      _user = null;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> updateProfile(PerfilUpdate perfilUpdate) async {
    _isLoading = true;
    notifyListeners();

    try {
      final success = await _authService.updateProfile(perfilUpdate);
      if (success) {
        // Update local state optimistically or re-fetch
        // For now, let's re-fetch to be sure, or update manually if we trust the input
        _user = PerfilResponse(
          nombre: perfilUpdate.nombre,
          telefono: perfilUpdate.telefono,
          correoOpcional: perfilUpdate.correoOpcional,
        );
        return true;
      }
      return false;
    } catch (e) {
      print("Error updating profile: $e");
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void logout() {
    _user = null;
    notifyListeners();
  }
}
