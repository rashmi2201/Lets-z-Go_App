import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:letz_go/home/keepersScreen.dart';

class InterestedFriendScreen extends StatefulWidget {
  const InterestedFriendScreen({super.key});

  @override
  State<InterestedFriendScreen> createState() => _InterestedFriendScreenState();
}

class _InterestedFriendScreenState extends State<InterestedFriendScreen> {
  int _selectedIndex = 0;
  final ScrollController _scrollController = ScrollController();

  final List<Map<String, dynamic>> users = [
    {'name': 'James Oliver', 'image': 'assets/Ellipse 8.png'},
    {'name': 'Natasha MD.', 'image': 'assets/Ellipse 9.png'},
    {'name': 'Louise Alen', 'image': 'assets/Ellipse 10.png'},
    {'name': 'Jason Roy', 'image': 'assets/Ellipse 16.png'},
    {'name': 'Shauna Ibrahim', 'image': 'assets/Ellipse 17.png'},
  ];

  @override
  
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onItemTapped(int index) {
    if (index == _selectedIndex) return;
    setState(() => _selectedIndex = index);
    if (index == 2) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const KeepersScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: const Color(0xFFBDFFAB),
      bottomNavigationBar: _buildBottomNavigationBar(width),
      body: SafeArea(
        child: RawScrollbar(
          controller: _scrollController,
          thumbVisibility: true,
          thickness: 4,
          radius: const Radius.circular(10),
          thumbColor: const Color(0xFF21A800),
          trackVisibility: false,
          child: SingleChildScrollView(
            controller: _scrollController,
            child: Column(
              children: [
                _buildAppBar(),
                const SizedBox(height: 5),
                Container(
                  margin: const EdgeInsets.only(right: 6),
                  width: double.infinity,
                  constraints: BoxConstraints(
                    minHeight: screenHeight * 0.88,
                  ),
                  padding: const EdgeInsets.all(13),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 8,
                        spreadRadius: 1,
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      _buildSearchField(),
                      const SizedBox(height: 16),
                      ...users.map((user) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          child: Row(
                            children: [
                              CircleAvatar(
                                backgroundImage: AssetImage(user['image']),
                                radius: 24,
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  user['name'],
                                  style: const TextStyle(fontSize: 16),
                                ),
                              ),
                            ],
                          ),
                        );
                      }).toList(),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSearchField() {
    return SizedBox(
      height: 48,
      child: Container(
        height: 50,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFF21A800)),
        ),
        child: Row(
          children: [
            const SizedBox(width: 16),
            Expanded(
              child: TextField(
                decoration: const InputDecoration(
                  hintText: "Search here",
                  hintStyle: TextStyle(fontSize: 17, color: Colors.grey),
                  border: InputBorder.none,
                ),
              ),
            ),
            Container(
              width: 55,
              height: 50,
              decoration: const BoxDecoration(
                color: Color(0xFF21A800),
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(10),
                  bottomRight: Radius.circular(10),
                ),
              ),
              child: const Icon(Icons.search, color: Colors.white, size: 25),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAppBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      color: Colors.white,
      child: Row(
        children: [
          const Icon(Icons.arrow_back, color: Colors.green),
          const SizedBox(width: 90),
          Text(
            'Interested Friends',
            style: GoogleFonts.sansita(
              fontSize: 28,
              color: const Color(0xFF21A800),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNavigationBar(double width) {
    return Container(
      padding: const EdgeInsets.only(top: 10),
      decoration: const BoxDecoration(
        color: Colors.white,
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 6)],
      ),
      child: BottomNavigationBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.black,
        onTap: _onItemTapped,
        type: BottomNavigationBarType.fixed,
        selectedFontSize: 12,
        unselectedFontSize: 12,
        items: [
          BottomNavigationBarItem(
            icon: buildNavItem('assets/home.png', 'My Mixz', 0),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: buildNavItem('assets/buzz.png', 'The Buzz', 1),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: buildNavItem('assets/heart.png', 'Keeperz', 2),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: buildNavItem('assets/nounhistory.png', 'Flashbackz', 3),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: buildNavItem('assets/messagesquare.png', 'Chat', 4),
            label: '',
          ),
        ],
      ),
    );
  }

  Widget buildNavItem(String iconPath, String label, int index) {
    return GestureDetector(
      onTap: () => _onItemTapped(index),
      child: Column(
        children: [
          Image.asset(
            iconPath,
            height: 26,
            color: _selectedIndex == index
                ? const Color(0xFF21A800)
                : Colors.black,
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: _selectedIndex == index
                  ? const Color(0xFF21A800)
                  : Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}
