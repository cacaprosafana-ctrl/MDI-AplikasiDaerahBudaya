// lib/login_screen.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart'; 
import 'auth_controller.dart'; // PERBAIKAN: Langsung import karena satu folder di lib/
import 'app_theme.dart';
import 'register_screen.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Inisialisasi AuthController menggunakan Get.put()
    final AuthController controller = Get.find<AuthController>();
    final GlobalKey<FormState> formKey = GlobalKey<FormState>();

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 28),
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 40),
                // Logo Lawang Sewu
                Container(
                  width: 110,
                  height: 110,
                  decoration: BoxDecoration(
                    color: AppColors.primaryOrange.withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: AppColors.primaryOrange.withValues(alpha: 0.3),
                      width: 2,
                    ),
                  ),
                  child: ClipOval(
                    child: Image.network(
                      'https://upload.wikimedia.org/wikipedia/commons/thumb/6/68/Lawang_Sewu_Semarang.jpg/640px-Lawang_Sewu_Semarang.jpg',
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => const Icon(
                        Icons.location_city,
                        size: 55,
                        color: AppColors.primaryOrange,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  'SEMARANG',
                  style: GoogleFonts.playfairDisplay(
                    fontSize: 30,
                    fontWeight: FontWeight.w900,
                    color: AppColors.textDark,
                    letterSpacing: 3,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Kota Tiga Budaya',
                  style: GoogleFonts.nunito(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primaryOrange,
                  ),
                ),
                const SizedBox(height: 36),
                
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Selamat Datang Kembali!',
                    style: GoogleFonts.nunito(
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                      color: AppColors.textDark,
                    ),
                  ),
                ),
                const SizedBox(height: 4),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Masuk untuk melanjutkan perjalanan kamu',
                    style: GoogleFonts.nunito(
                      fontSize: 13,
                      color: AppColors.textGrey,
                    ),
                  ),
                ),
                const SizedBox(height: 24),

                // Email field - Menggunakan controller dari GetX
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _fieldLabel('📧  Email'),
                    const SizedBox(height: 6),
                    TextFormField(
                      controller: controller.emailController, 
                      keyboardType: TextInputType.emailAddress,
                      style: GoogleFonts.nunito(fontSize: 14, color: AppColors.textDark),
                      decoration: InputDecoration(
                        hintText: 'nama@gmail.com',
                        prefixIcon: const Icon(Icons.email_outlined,
                            color: AppColors.primaryOrange, size: 20),
                        filled: true,
                        fillColor: AppColors.backgroundGrey,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(color: AppColors.dividerColor),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(color: AppColors.dividerColor),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(color: AppColors.primaryOrange, width: 2),
                        ),
                        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                      ),
                      validator: (val) {
                        if (val == null || val.isEmpty) return 'Email tidak boleh kosong';
                        if (!RegExp(r'^[\w-.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(val)) return 'Email tidak valid';
                        return null;
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                // Password field - Dibungkus Obx supaya visibility-nya reactive
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _fieldLabel('🔑  Kata Sandi'),
                    const SizedBox(height: 6),
                    Obx(() => TextFormField(
                      controller: controller.passwordController, 
                      obscureText: !controller.isPasswordVisible.value, 
                      style: GoogleFonts.nunito(fontSize: 14, color: AppColors.textDark),
                      decoration: InputDecoration(
                        hintText: '••••••••',
                        prefixIcon: const Icon(Icons.lock_outline,
                            color: AppColors.primaryOrange, size: 20),
                        suffixIcon: IconButton(
                          icon: Icon(
                            controller.isPasswordVisible.value
                                ? Icons.visibility_outlined
                                : Icons.visibility_off_outlined,
                            color: AppColors.textGrey,
                            size: 20,
                          ),
                          onPressed: () => controller.togglePasswordVisibility(),
                        ),
                        filled: true,
                        fillColor: AppColors.backgroundGrey,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(color: AppColors.dividerColor),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(color: AppColors.dividerColor),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(color: AppColors.primaryOrange, width: 2),
                        ),
                        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                      ),
                      validator: (val) {
                        if (val == null || val.isEmpty) return 'Kata sandi tidak boleh kosong';
                        if (val.length < 6) return 'Kata sandi minimal 6 karakter';
                        return null;
                      },
                    )),
                  ],
                ),
                const SizedBox(height: 12),
                
                // Lupa kata sandi
                Row(
                  children: [
                    const Spacer(),
                    TextButton(
                      onPressed: () {},
                      child: Text(
                        'Lupa kata sandi?',
                        style: GoogleFonts.nunito(
                          fontSize: 13,
                          color: AppColors.primaryOrange,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                // Login button - Dibungkus Obx untuk memantau status loading real-time dari Firebase
                SizedBox(
                  width: double.infinity,
                  child: Obx(() => ElevatedButton(
                    onPressed: controller.isLoading.value 
                        ? null 
                        : () {
                            if (formKey.currentState!.validate()) {
                              controller.login(); // Menjalankan fungsi login Firebase
                            }
                          },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryOrange,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                      elevation: 4,
                      shadowColor: AppColors.primaryOrange.withValues(alpha: 0.4),
                    ),
                    child: controller.isLoading.value
                        ? const SizedBox(
                            width: 22,
                            height: 22,
                            child: CircularProgressIndicator(
                              color: Colors.white,
                              strokeWidth: 2.5,
                            ),
                          )
                        : Text(
                            'Masuk Aplikasi',
                            style: GoogleFonts.nunito(fontSize: 16, fontWeight: FontWeight.w700),
                          ),
                  )),
                ),
                const SizedBox(height: 16),

                // Divider 'atau'
                Row(
                  children: [
                    const Expanded(child: Divider(color: AppColors.dividerColor, thickness: 1)),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Text(
                        'atau',
                        style: GoogleFonts.nunito(color: AppColors.textLight, fontSize: 13),
                      ),
                    ),
                    const Expanded(child: Divider(color: AppColors.dividerColor, thickness: 1)),
                  ],
                ),
                const SizedBox(height: 16),

                // Google button
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.g_mobiledata, color: Colors.red, size: 26),
                    label: Text(
                      'Masuk dengan Google',
                      style: GoogleFonts.nunito(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textDark,
                      ),
                    ),
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: AppColors.dividerColor),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                    ),
                  ),
                ),
                const SizedBox(height: 24),

                // Register link
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Belum punya akun? ',
                      style: GoogleFonts.nunito(fontSize: 13, color: AppColors.textGrey),
                    ),
                    GestureDetector(
                      onTap: () => Get.to(() => const RegisterScreen()), 
                      child: Text(
                        'Daftar Sekarang',
                        style: GoogleFonts.nunito(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: AppColors.primaryOrange,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  'Versi 1.0.0 @2026 Pesona Semarang',
                  style: GoogleFonts.nunito(fontSize: 11, color: AppColors.textLight),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _fieldLabel(String label) {
    return Text(
      label,
      style: GoogleFonts.nunito(
        fontSize: 13,
        fontWeight: FontWeight.w600,
        color: AppColors.textGrey,
      ),
    );
  }
}