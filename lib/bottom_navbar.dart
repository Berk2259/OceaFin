import 'package:custom_navigation_bar/custom_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:oceafin/Screens/screens.dart';
import 'package:oceafin/state/player_state.dart';

class BottomNavbar extends StatefulWidget {
  const new({super.key});

  @override
  State<BottomNavbar> createState() => _BottomNavbarState();
}

class _BottomNavbarState extends State<BottomNavbar> {
  int _currentIndex = 0;
  final PlayerState _playerState = PlayerState();
  late final List<Widget> _pages = [HookScreen(), CatalogScreen(playerState: _playerState), StoreScreen(playerState: _playerState)];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: Padding(
        padding: EdgeInsets.only(bottom: 16),
        child: CustomNavigationBar(
          iconSize: 30.0,
          selectedColor: Colors.white,
          unSelectedColor: Colors.white54,
          strokeColor: Colors.white,
          backgroundColor: Colors.black,
          borderRadius: Radius.circular(20.0),
          currentIndex: _currentIndex,
          isFloating: true,
          onTap: (index) {
            setState(() {
              _currentIndex = index;
            });
          },
          items: [
            CustomNavigationBarItem(
              icon: Icon(Icons.phishing),
              title: Text(
                'Avla',
                style: TextStyle(color: Colors.white, fontSize: 12),
              ),
            ),
            CustomNavigationBarItem(
              icon: Icon(Icons.menu_book),
              title: Text(
                'Katalog',
                style: TextStyle(color: Colors.white, fontSize: 12),
              ),
            ),
            CustomNavigationBarItem(
              icon: Icon(Icons.storefront),
              title: Text(
                'Mağaza',
                style: TextStyle(color: Colors.white, fontSize: 12),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
