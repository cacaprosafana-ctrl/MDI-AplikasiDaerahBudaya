// lib/auth_controller.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'main_navigation.dart';
import 'login_screen.dart';

class AuthController extends GetxController {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  var isLoading = false.obs;
  var isPasswordVisible = false.obs;

  // TAMBAHAN: simpan data user yang sedang login
  final Rx<User?> currentUser = Rx<User?>(null);

  @override
  void onInit() {
    super.onInit();
    // PERBAIKAN: listen perubahan status login Firebase secara realtime
    currentUser.bindStream(_auth.authStateChanges());
  }

  void togglePasswordVisibility() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }

  // FUNGSI LOGIN
  Future<void> login() async {
    if (emailController.text.trim().isEmpty ||
        passwordController.text.trim().isEmpty) {
      Get.snackbar(
        'Gagal',
        'Email dan kata sandi tidak boleh kosong',
        backgroundColor: Colors.red.withValues(alpha: 0.7),
        colorText: Colors.white,
      );
      return;
    }

    try {
      isLoading.value = true;
      await _auth.signInWithEmailAndPassword(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );
      // Bersihkan field setelah login berhasil
      emailController.clear();
      passwordController.clear();
      Get.offAll(() => const MainNavigation());
    } on FirebaseAuthException catch (e) {
      String errorMessage = 'Terjadi kesalahan: ${e.code}';
      if (e.code == 'user-not-found') {
        errorMessage = 'Email tidak terdaftar.';
      } else if (e.code == 'wrong-password') {
        errorMessage = 'Kata sandi salah.';
      } else if (e.code == 'invalid-email') {
        errorMessage = 'Format email salah.';
      } else if (e.code == 'invalid-credential') {
        errorMessage = 'Email atau kata sandi salah.';
      }
      Get.snackbar(
        'Login Gagal',
        errorMessage,
        backgroundColor: Colors.red.withValues(alpha: 0.7),
        colorText: Colors.white,
      );
    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  // FUNGSI REGISTER
  Future<void> register() async {
    try {
      isLoading.value = true;
      await _auth.createUserWithEmailAndPassword(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );
      // Bersihkan field setelah register berhasil
      emailController.clear();
      passwordController.clear();
      Get.snackbar(
        'Sukses',
        'Akun berhasil dibuat!',
        backgroundColor: Colors.green.withValues(alpha: 0.7),
        colorText: Colors.white,
      );
      Get.offAll(() => const MainNavigation());
    } on FirebaseAuthException catch (e) {
      String errorMessage = 'Registrasi Gagal';
      if (e.code == 'weak-password') {
        errorMessage = 'Password terlalu lemah (minimal 6 karakter).';
      } else if (e.code == 'email-already-in-use') {
        errorMessage = 'Email sudah digunakan oleh akun lain.';
      }
      Get.snackbar(
        'Registrasi Gagal',
        errorMessage,
        backgroundColor: Colors.red.withValues(alpha: 0.7),
        colorText: Colors.white,
      );
    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  // PERBAIKAN: logout sekarang ada konfirmasi dulu
  Future<void> logout() async {
    Get.dialog(
      AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text(
          'Keluar Aplikasi',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
        content: const Text('Kamu yakin mau keluar dari Pesona Semarang?'),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('Batal', style: TextStyle(color: Colors.grey)),
          ),
          ElevatedButton(
            onPressed: () async {
              await _auth.signOut();
              Get.offAll(() => const LoginScreen());
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            ),
            child: const Text('Keluar'),
          ),
        ],
      ),
    );
  }

  // TAMBAHAN: getter nama dan email user yang login
  String get userName {
    final user = _auth.currentUser;
    if (user == null) return 'Pengguna';
    return user.displayName ?? user.email?.split('@').first ?? 'Pengguna';
  }

  String get userEmail {
    return _auth.currentUser?.email ?? '';
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}