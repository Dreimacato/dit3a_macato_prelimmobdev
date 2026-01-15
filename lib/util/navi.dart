import 'package:dit3a_macato_prelim/screens/cart.dart';
import 'package:dit3a_macato_prelim/screens/category.dart';
import 'package:dit3a_macato_prelim/screens/home.dart';
import 'package:dit3a_macato_prelim/screens/profile.dart';
import 'package:flutter/material.dart';

class navigationpage extends StatefulWidget {
  const navigationpage({super.key});

  @override
  State<navigationpage> createState() => _navigationpageState();
}

class _navigationpageState extends State<navigationpage> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    homepage(),
    cartpage(),
    categorypage(),
    profilepage(),
  ];

  void _ontapitem(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        showUnselectedLabels: true,
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.grey,
        currentIndex: _selectedIndex,
        onTap: _ontapitem,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: 'Cart',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.category),
            label: 'Category',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}
