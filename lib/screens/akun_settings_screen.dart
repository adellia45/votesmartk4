import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AkunSettingsScreen extends StatelessWidget {
  const AkunSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0245A3),
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: Text(
          'Pengaturan Akun',
          style: GoogleFonts.inter(
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          // Cari Voting
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.04),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              children: [
                _buildItem(
                  icon: Icons.search_rounded,
                  label: 'Cari Voting',
                  subtitle: 'Cek status voting berdasarkan NIS/NUPTK',
                  onTap: () {
                    _showCariVotingDialog(context);
                  },
                ),
                const Divider(height: 1, indent: 70, color: Color(0xFFE3EBF6)),
                _buildItem(
                  icon: Icons.lock_reset_rounded,
                  label: 'Lupa Password',
                  subtitle: 'Hubungi admin untuk reset akun',
                  onTap: () {
                    _showLupaPasswordDialog(context);
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildItem({
    required IconData icon,
    required String label,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: const Color(0xFF0245A3).withOpacity(0.08),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: const Color(0xFF0245A3), size: 22),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      label,
                      style: GoogleFonts.inter(
                        color: const Color(0xFF1A1A2E),
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: GoogleFonts.inter(
                        color: Colors.grey[500],
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(Icons.arrow_forward_ios_rounded, color: Colors.grey[400], size: 16),
            ],
          ),
        ),
      ),
    );
  }

  void _showCariVotingDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text('Cari Voting', style: GoogleFonts.inter(fontWeight: FontWeight.bold)),
        content: Text(
          'Fitur ini memerlukan koneksi ke database.\nSilakan hubungi Admin atau panitia untuk mengecek status voting secara manual.',
          style: GoogleFonts.inter(fontSize: 13, height: 1.5),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Tutup', style: GoogleFonts.inter(color: const Color(0xFF0245A3), fontWeight: FontWeight.w600)),
          ),
        ],
      ),
    );
  }

  void _showLupaPasswordDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text('Lupa Password?', style: GoogleFonts.inter(fontWeight: FontWeight.bold)),
        content: Text(
          'Sistem e-voting ini menggunakan NIS/NUPTK sebagai akses login.\nJika ada kendala, silakan hubungi Admin sekolah.',
          style: GoogleFonts.inter(fontSize: 13, height: 1.5),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Tutup', style: GoogleFonts.inter(color: const Color(0xFF0245A3), fontWeight: FontWeight.w600)),
          ),
        ],
      ),
    );
  }
}