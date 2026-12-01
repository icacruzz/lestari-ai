import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'beranda_page.dart';
import 'pilah_page.dart';
import 'chat_kompos_page.dart';
import 'history_page.dart';
import 'peta_page.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;
  late final List<Widget> _pages;

  @override
  void initState() {
    super.initState();
    _pages = [
      BerandaPage(
        onNavigateToTab: (index) {
          setState(() => _currentIndex = index);
        },
      ),
      const PilahPage(),
      const ChatKomposPage(),
      const HistoryPage(),
    ];
  }

  @override
  Widget build(BuildContext context) {
    const primaryColor = Color(0xFF1B4332);
    const accentColor = Color(0xFF40916C);

    return Scaffold(
      body: IndexedStack(index: _currentIndex, children: _pages),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 16,
              offset: const Offset(0, -4),
            ),
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (index) {
            if (index == 4) {
              Navigator.of(
                context,
              ).push(MaterialPageRoute<void>(builder: (_) => const PetaPage()));
              return;
            }
            setState(() => _currentIndex = index);
          },
          backgroundColor: Colors.white,
          selectedItemColor: accentColor,
          unselectedItemColor: Colors.grey.shade500,
          selectedLabelStyle: GoogleFonts.plusJakartaSans(
            fontWeight: FontWeight.bold,
            fontSize: 12,
          ),
          unselectedLabelStyle: GoogleFonts.plusJakartaSans(
            fontWeight: FontWeight.w500,
            fontSize: 11.5,
          ),
          type: BottomNavigationBarType.fixed,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_rounded),
              activeIcon: Icon(Icons.home_rounded, size: 26),
              label: 'Beranda',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.recycling_rounded),
              activeIcon: Icon(Icons.recycling_rounded, size: 26),
              label: 'Pilah Sampah',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.chat_bubble_outline_rounded),
              activeIcon: Icon(Icons.chat_bubble_rounded, size: 26),
              label: 'Tanya Kompos',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.history_rounded),
              activeIcon: Icon(Icons.manage_history_rounded, size: 26),
              label: 'Riwayat',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.map_outlined),
              activeIcon: Icon(Icons.map_rounded, size: 26),
              label: 'Peta',
            ),
          ],
        ),
      ),
    );
  }
}
