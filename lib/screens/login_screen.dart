import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:http/http.dart' as http;
import 'package:votesmartk4/models/user_model.dart';
import 'pilih_voting_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _nisController = TextEditingController();
  final FocusNode _usernameFocus = FocusNode();
  final FocusNode _nisFocus = FocusNode();

  bool _isLoading = false;
  String? _errorMessage;

  // Ganti ini dengan IP komputermu kalau tes di HP sungguhan
  // Kalau tes di Chrome, pakai localhost
  final String _apiUrl = 'http://localhost:8080/latihanvotesmartk4_api/login.php';

  @override
  void dispose() {
    _usernameController.dispose();
    _nisController.dispose();
    _usernameFocus.dispose();
    _nisFocus.dispose();
    super.dispose();
  }

  /// Fungsi login ke API
  Future<void> _login() async {
    final username = _usernameController.text.trim();
    final nis = _nisController.text.trim();

    // Validasi kosong
    if (username.isEmpty || nis.isEmpty) {
      setState(() {
        _errorMessage = 'Nama pengguna dan NIS/NUPTK wajib diisi';
      });
      return;
    }

    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final response = await http.post(
        Uri.parse(_apiUrl),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'username': username,
          'nis_nuptk': nis,
        }),
      );

      final data = jsonDecode(response.body);

              if (data['success'] == true) {
        if (!mounted) return;

        // Buat object user dari response API
        final user = UserModel.fromJson(data['data']);

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => PilihVotingScreen(user: user),
          ),
        );
      } else {
        // Login gagal
        setState(() {
          _errorMessage = data['message'] ?? 'Login gagal';
        });
      }
    } catch (e) {
      setState(() {
        _errorMessage = 'Gagal terhubung ke server. Pastikan XAMPP sudah jalan.';
      });
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF01367A),
              Color(0xFF0245A3),
              Color(0xFF0355C4),
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // ── Bagian atas ──
              Padding(
                padding: const EdgeInsets.only(top: 40, bottom: 24),
                child: Column(
                  children: [
                    Image.asset(
                      'assets/images/logo_smk4.png',
                      width: 70,
                      height: 70,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          width: 70,
                          height: 70,
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.15),
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: Colors.white.withOpacity(0.3),
                              width: 2,
                            ),
                          ),
                          child: const Icon(
                            Icons.school,
                            size: 35,
                            color: Colors.white,
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Selamat Datang',
                      style: GoogleFonts.inter(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 0.5,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Masukkan nama pengguna dan NIS/NUPTK\nuntuk melanjutkan',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.inter(
                        color: Colors.white.withOpacity(0.7),
                        fontSize: 13,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),

              // ── Form ──
              Expanded(
                child: Container(
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(30),
                      topRight: Radius.circular(30),
                    ),
                  ),
                  child: SingleChildScrollView(
                    padding: EdgeInsets.symmetric(
                      horizontal: size.width * 0.1,
                      vertical: 32,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Error message
                        if (_errorMessage != null) ...[
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: const Color(0xFFFFEBEE),
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                color: const Color(0xFFE53935),
                                width: 1,
                              ),
                            ),
                            child: Row(
                              children: [
                                const Icon(
                                  Icons.error_outline,
                                  color: Color(0xFFE53935),
                                  size: 20,
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Text(
                                    _errorMessage!,
                                    style: GoogleFonts.inter(
                                      color: const Color(0xFFC62828),
                                      fontSize: 12,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 20),
                        ],

                        // Label Nama Pengguna
                        Text(
                          'Nama Pengguna',
                          style: GoogleFonts.inter(
                            color: const Color(0xFF0245A3),
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 8),
                        _buildInputField(
                          controller: _usernameController,
                          focusNode: _usernameFocus,
                          hintText: 'Masukkan nama pengguna',
                          prefixIcon: Icons.person_outline_rounded,
                          nextFocus: _nisFocus,
                        ),
                        const SizedBox(height: 24),

                        // Label NIS/NUPTK
                        Text(
                          'NIS / NUPTK',
                          style: GoogleFonts.inter(
                            color: const Color(0xFF0245A3),
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 8),
                        _buildInputField(
                          controller: _nisController,
                          focusNode: _nisFocus,
                          hintText: 'Masukkan NIS / NUPTK',
                          prefixIcon: Icons.badge_outlined,
                          isNumber: true,
                        ),
                        const SizedBox(height: 36),

                        // Tombol Masuk
                        SizedBox(
                          width: double.infinity,
                          height: 52,
                          child: ElevatedButton(
                            onPressed: _isLoading ? null : _login,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF0245A3),
                              foregroundColor: Colors.white,
                              disabledBackgroundColor:
                                  const Color(0xFF0245A3).withOpacity(0.6),
                              elevation: 0,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                            ),
                            child: _isLoading
                                ? const SizedBox(
                                    width: 24,
                                    height: 24,
                                    child: CircularProgressIndicator(
                                      color: Colors.white,
                                      strokeWidth: 2.5,
                                    ),
                                  )
                                : Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        'Masuk Sekarang',
                                        style: GoogleFonts.inter(
                                          fontSize: 15,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      const Icon(
                                        Icons.arrow_forward_rounded,
                                        size: 20,
                                      ),
                                    ],
                                  ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              // Footer
              Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: Text(
                  'e-voting SMKN 4 Bogor 2026',
                  style: GoogleFonts.inter(
                    color: Colors.white.withOpacity(0.5),
                    fontSize: 11,
                    letterSpacing: 1,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInputField({
    required TextEditingController controller,
    required FocusNode focusNode,
    required String hintText,
    required IconData prefixIcon,
    FocusNode? nextFocus,
    bool isNumber = false,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF5F7FA),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: const Color(0xFFE0E6EF),
          width: 1,
        ),
      ),
      child: TextField(
        controller: controller,
        focusNode: focusNode,
        keyboardType:
            isNumber ? TextInputType.number : TextInputType.text,
        textInputAction:
            nextFocus != null ? TextInputAction.next : TextInputAction.done,
        onSubmitted: (value) {
          if (nextFocus != null) {
            nextFocus.requestFocus();
          } else {
            _login();
          }
        },
        style: GoogleFonts.inter(
          color: const Color(0xFF1A1A2E),
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: GoogleFonts.inter(
            color: const Color(0xFF9EAAB8),
            fontSize: 14,
          ),
          prefixIcon: Icon(
            prefixIcon,
            color: const Color(0xFF0245A3).withOpacity(0.6),
            size: 22,
          ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 16,
          ),
          isDense: true,
        ),
      ),
    );
  }
}