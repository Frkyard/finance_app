import 'package:flutter/material.dart';
import '../constants/app_constants.dart';

// ============================================================
//  PROFIL SCREEN
// ============================================================
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _darkMode = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBgPage,
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          children: [
            _buildHeader(),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
              child: Column(
                children: [
                  _buildMenuCard(),
                  const SizedBox(height: 20),
                  _buildLogoutButton(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── Profile Header ──
  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: kPrimary,
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(32)),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
          child: Column(
            children: [
              // Avatar
              Container(
                width: 90,
                height: 90,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 3),
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.15),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: ClipOval(
                  child: Container(
                    color: const Color(0xFFE8F0FE),
                    child: const Icon(
                      Icons.person_rounded,
                      size: 50,
                      color: kPrimary,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Text(
                'Freky Ardiansyah',
                style: poppins(20, Colors.white, FontWeight.w700),
              ),
              const SizedBox(height: 4),
              Text(
                'freky@email.com',
                style: poppins(13, Colors.white70, FontWeight.w400),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ── Menu Card ──
  Widget _buildMenuCard() {
    return Container(
      decoration: cardDecoration(),
      child: Column(
        children: [
          _menuItem(
            icon: Icons.person_outline_rounded,
            label: 'Pengaturan Akun',
            onTap: () {},
          ),
          _divider(),
          _menuItemToggle(
            icon: Icons.dark_mode_outlined,
            label: 'Tema',
            value: _darkMode,
            onChanged: (v) => setState(() => _darkMode = v),
          ),
          _divider(),
          _menuItem(
            icon: Icons.notifications_outlined,
            label: 'Notifikasi',
            onTap: () {},
          ),
          _divider(),
          _menuItem(
            icon: Icons.cloud_upload_outlined,
            label: 'Backup Data',
            onTap: () {},
          ),
          _divider(),
          _menuItem(
            icon: Icons.info_outline_rounded,
            label: 'Tentang Aplikasi',
            onTap: () {},
          ),
        ],
      ),
    );
  }

  Widget _menuItem({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: kPrimaryLight,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: kPrimary, size: 22),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Text(label,
                    style: poppins(14, kTextDark, FontWeight.w500)),
              ),
              const Icon(Icons.chevron_right_rounded,
                  color: kTextLight, size: 22),
            ],
          ),
        ),
      ),
    );
  }

  Widget _menuItemToggle({
    required IconData icon,
    required String label,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: kPrimaryLight,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: kPrimary, size: 22),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Text(label,
                style: poppins(14, kTextDark, FontWeight.w500)),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeThumbColor: kPrimary,
          ),
        ],
      ),
    );
  }

  Widget _divider() =>
      const Divider(height: 1, color: kDivider, indent: 72, endIndent: 18);

  // ── Logout Button ──
  Widget _buildLogoutButton() {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: OutlinedButton.icon(
        onPressed: () {
          showDialog(
            context: context,
            builder: (ctx) => AlertDialog(
              title: Text('Logout',
                  style: poppins(18, kTextDark, FontWeight.w600)),
              content: Text('Apakah Anda yakin ingin keluar?',
                  style: poppins(14, kTextMedium)),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(ctx),
                  child:
                      Text('Batal', style: poppins(14, kTextLight, FontWeight.w500)),
                ),
                TextButton(
                  onPressed: () => Navigator.pop(ctx),
                  child:
                      Text('Logout', style: poppins(14, kRed, FontWeight.w600)),
                ),
              ],
            ),
          );
        },
        icon: const Icon(Icons.logout_rounded, color: kRed, size: 20),
        label: Text('Logout', style: poppins(15, kRed, FontWeight.w600)),
        style: OutlinedButton.styleFrom(
          side: const BorderSide(color: kRed, width: 1.5),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
    );
  }
}
