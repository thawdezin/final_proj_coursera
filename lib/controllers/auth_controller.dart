import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../services/storage_service.dart';
import '../models/user_model.dart';

class AuthController extends GetxController {
  final usernameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  final usernameError = RxString('');
  final emailError = RxString('');
  final passwordError = RxString('');
  final authError = RxString('');
  final isLoading = false.obs;
  final isLoggedIn = false.obs;

  final StorageService _storage = StorageService();

  @override
  void onInit() {
    super.onInit();
    isLoggedIn.value = _storage.isLoggedIn();
  }

  @override
  void onClose() {
    usernameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }

  void clearErrors() {
    usernameError.value = '';
    emailError.value = '';
    passwordError.value = '';
    authError.value = '';
  }

  bool _validateSignup() {
    clearErrors();
    bool valid = true;

    if (usernameController.text.trim().isEmpty) {
      usernameError.value = 'Username is required';
      valid = false;
    } else if (usernameController.text.trim().length < 3) {
      usernameError.value = 'Username must be at least 3 characters';
      valid = false;
    }

    if (emailController.text.trim().isEmpty) {
      emailError.value = 'Email is required';
      valid = false;
    } else if (!GetUtils.isEmail(emailController.text.trim())) {
      emailError.value = 'Please enter a valid email';
      valid = false;
    }

    if (passwordController.text.isEmpty) {
      passwordError.value = 'Password is required';
      valid = false;
    } else if (passwordController.text.length < 6) {
      passwordError.value = 'Password must be at least 6 characters';
      valid = false;
    }

    return valid;
  }

  bool _validateLogin() {
    clearErrors();
    bool valid = true;

    if (emailController.text.trim().isEmpty) {
      emailError.value = 'Email is required';
      valid = false;
    }

    if (passwordController.text.isEmpty) {
      passwordError.value = 'Password is required';
      valid = false;
    }

    return valid;
  }

  Future<void> signup() async {
    if (!_validateSignup()) return;

    isLoading.value = true;
    try {
      await Future.delayed(const Duration(seconds: 1));
      final user = UserModel(
        username: usernameController.text.trim(),
        email: emailController.text.trim(),
        password: passwordController.text,
      );
      await _storage.saveUser(user);
      isLoggedIn.value = true;
      Get.offAllNamed('/home');
      Get.snackbar('Success', 'Account created successfully!',
          backgroundColor: Colors.green, colorText: Colors.white);
    } catch (e) {
      authError.value = 'Registration failed. Please try again.';
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> login() async {
    if (!_validateLogin()) return;

    isLoading.value = true;
    try {
      await Future.delayed(const Duration(seconds: 1));
      final savedUser = _storage.getUser();
      if (savedUser != null &&
          savedUser.email == emailController.text.trim() &&
          savedUser.password == passwordController.text) {
        isLoggedIn.value = true;
        Get.offAllNamed('/home');
        Get.snackbar('Welcome', 'Login successful!',
            backgroundColor: Colors.green, colorText: Colors.white);
      } else {
        authError.value = 'Invalid email or password. Please try again.';
      }
    } catch (e) {
      authError.value = 'Login failed. Please check your connection.';
    } finally {
      isLoading.value = false;
    }
  }

  void logout() {
    _storage.clearUser();
    isLoggedIn.value = false;
    emailController.clear();
    passwordController.clear();
    Get.offAllNamed('/login');
    Get.snackbar('Logged Out', 'You have been logged out successfully.',
        backgroundColor: Colors.blue, colorText: Colors.white);
  }

  void goToSignup() {
    clearErrors();
    Get.toNamed('/signup');
  }

  void goToLogin() {
    clearErrors();
    Get.toNamed('/login');
  }
}
