import 'package:flutter/material.dart';
import 'sub_a_home_ui.dart';
import 'sub_b_home_ui.dart';
import 'sub_c_home_ui.dart';
import 'sub_d_home_ui.dart';

class HomeUI extends StatefulWidget {
  const HomeUI({super.key});

  @override
  State<HomeUI> createState() => _HomeUIState();
}

class _HomeUIState extends State<HomeUI> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    const SubAHomeUI(),
    const SubBHomeUI(),
    const SubCHomeUI(),
    const SubDHomeUI(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      body: _pages[_selectedIndex],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 20, offset: const Offset(0, -5)),
          ],
        ),
        child: ClipRRect(
          borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
          child: BottomNavigationBar(
            backgroundColor: Colors.white,
            type: BottomNavigationBarType.fixed,
            elevation: 0,
            currentIndex: _selectedIndex,
            onTap: _onItemTapped,
            selectedItemColor: const Color(0xFFFF7A00),
            unselectedItemColor: Colors.grey[300],

            selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 10.5),
            unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 10.5),
            items: [
              BottomNavigationBarItem(
                icon: _buildMenuIcon('assets/icons/menu_travel.png'),
                activeIcon: _buildMenuIcon('assets/icons/menu_travel.png', isSelected: true),
                label: 'การเดินทาง',
              ),
              BottomNavigationBarItem(
                icon: _buildMenuIcon('assets/icons/menu_emergency.png'),
                activeIcon: _buildMenuIcon('assets/icons/menu_emergency.png', isSelected: true),
                label: 'อุบัติเหตุ-เหตุฉุกเฉิน',
              ),
              BottomNavigationBarItem(
                icon: _buildMenuIcon('assets/icons/menu_bank.png'),
                activeIcon: _buildMenuIcon('assets/icons/menu_bank.png', isSelected: true),
                label: 'ธนาคาร',
              ),
              BottomNavigationBarItem(
                icon: _buildMenuIcon('assets/icons/menu_utility.png'),
                activeIcon: _buildMenuIcon('assets/icons/menu_utility.png', isSelected: true),
                label: 'สาธารณูปโภค',
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMenuIcon(String assetPath, {bool isSelected = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8, top: 12),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        width: isSelected ? 26 : 22,
        height: isSelected ? 26 : 22,
        child: Image.asset(
          assetPath,
          color: isSelected ? const Color(0xFFFF7A00) : Colors.grey[300],
          fit: BoxFit.contain,
          errorBuilder: (context, error, stackTrace) => const Icon(Icons.apps),
        ),
      ),
    );
  }
}