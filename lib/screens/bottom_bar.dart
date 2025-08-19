import 'package:flutter/material.dart';
import 'package:letz_go/home/keepersScreen.dart';
import 'package:letz_go/screens/home_screen/myMixzHomeScreen.dart';

class BottomBarScreen extends StatefulWidget {
  const BottomBarScreen({super.key});

  @override
  State<BottomBarScreen> createState() => _BottomBarScreenState();
}

class _BottomBarScreenState extends State<BottomBarScreen> {
  int _selectedIndex = 0;
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  final items = [
    {'icon': 'home.png', 'label': 'My Mixz'},
    {'icon': 'buzz.png', 'label': 'The Buzz'},
    {'icon': 'heart.png', 'label': 'Keeperz'},
    {'icon': 'nounhistory.png', 'label': 'Flashbackz'},
    {'icon': 'messagesquare.png', 'label': 'Chat'},
  ];

  Widget _getScreen(int index) {
    switch (index) {
      case 0:
        return MyMixzHome();
      case 1:
        return Center(child: Text("1"));
      case 2:
        return KeepersScreen();
      case 3:
        return Center(child: Text("3"));
      default:
        return Center(child: Text("5"));
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _getScreen(_selectedIndex),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        selectedItemColor: Color(0xFF21A800),
        unselectedItemColor: Colors.black,
        selectedFontSize: 12,
        unselectedFontSize: 12,
        items: items.map((item) {
          int index = items.indexOf(item);
          return BottomNavigationBarItem(
            icon: Column(
              children: [
                Image.asset('assets/${item['icon']}',
                    height: 26,
                    color: _selectedIndex == index
                        ? Color(0xFF21A800)
                        : Colors.black),
                SizedBox(height: 4),
                Text(item['label']!,
                    style: TextStyle(
                        fontSize: 12,
                        color: _selectedIndex == index
                            ? Color(0xFF21A800)
                            : Colors.black))
              ],
            ),
            label: '',
          );
        }).toList(),
      ),
    );
  }
}
