import 'package:flutter/material.dart';
import '../constants/app_constants.dart';
import 'dashboard_screen.dart';
import 'history_screen.dart';
import 'report_screen.dart';
import 'profile_screen.dart';
import 'add_transaction_screen.dart';

// ============================================================
//  MAIN SCREEN (Bottom Nav Wrapper)
// ============================================================
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  final _screens = const [
    DashboardScreen(),
    HistoryScreen(),
    SizedBox.shrink(), // placeholder for FAB
    ReportScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: _buildBottomBar(),
      floatingActionButton: _buildFAB(),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      extendBody: true,
    );
  }

  // ── Bottom Navigation Bar ──
  Widget _buildBottomBar() {
    return BottomAppBar(
      shape: const CircularNotchedRectangle(),
      notchMargin: 10,
      elevation: 12,
      color: Colors.white,
      surfaceTintColor: Colors.transparent,
      child: SizedBox(
        height: 64,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _navItem(Icons.home_rounded, 'Home', 0),
            _navItem(Icons.history_rounded, 'Riwayat', 1),
            const SizedBox(width: 52), // space for FAB
            _navItem(Icons.bar_chart_rounded, 'Laporan', 3),
            _navItem(Icons.person_rounded, 'Profil', 4),
          ],
        ),
      ),
    );
  }

  Widget _navItem(IconData icon, String label, int idx) {
    final sel = _currentIndex == idx;
    return GestureDetector(
      onTap: () => setState(() => _currentIndex = idx),
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: 58,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: sel ? kPrimary : kTextLight,
              size: 22,
            ),
            const SizedBox(height: 3),
            Text(
              label,
              style: poppins(
                10,
                sel ? kPrimary : kTextLight,
                sel ? FontWeight.w600 : FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── FAB ──
  Widget _buildFAB() {
    return FloatingActionButton(
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const AddTransactionScreen()),
        );
      },
      backgroundColor: kPrimary,
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: const Icon(Icons.add, color: Colors.white, size: 28),
    );
  }
}
