import 'package:flutter/material.dart';
import 'package:letz_go/home/keepersScreen.dart';
import 'package:letz_go/home/invitationScreen.dart';
import 'package:google_fonts/google_fonts.dart';

class InviteFriendScreen extends StatefulWidget {
  const InviteFriendScreen({super.key});

  @override
  State<InviteFriendScreen> createState() => _InviteFriendScreenState();
}

class _InviteFriendScreenState extends State<InviteFriendScreen> {
  int _selectedIndex = 0;
  final ScrollController _scrollController = ScrollController();

  final List<Map<String, dynamic>> users = [
    {
      'name': 'James Oliver',
      'image': 'assets/Ellipse 8.png',
      'isChecked': false
    },
    {
      'name': 'Natasha MD.',
      'image': 'assets/Ellipse 9.png',
      'isChecked': false
    },
    {
      'name': 'Louise Alen',
      'image': 'assets/Ellipse 10.png',
      'isChecked': false
    },
    {'name': 'Jason Roy', 'image': 'assets/Ellipse 16.png', 'isChecked': false},
    {
      'name': 'Shauna Ibrahim',
      'image': 'assets/Ellipse 17.png',
      'isChecked': false
    },
    {
      'name': 'Kathy Mason',
      'image': 'assets/Ellipse 18.png',
      'isChecked': false
    },
    {
      'name': 'Malcom George',
      'image': 'assets/Ellipse 8.png',
      'isChecked': false
    },
    {
      'name': 'Malcom George',
      'image': 'assets/Ellipse 8.png',
      'isChecked': false
    },
  ];

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onItemTapped(int index) {
    if (index == _selectedIndex) return;
    setState(() => _selectedIndex = index);

    switch (index) {
      case 2:
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => KeepersScreen()),
        );
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFBDFFAB),
      bottomNavigationBar: _buildBottomNavigationBar(),
      body: SafeArea(
        child: RawScrollbar(
          controller: _scrollController,
          thumbVisibility: true,
          thickness: 4, // thinner scrollbar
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
                      ...users.asMap().entries.map((entry) {
                        final index = entry.key;
                        final user = entry.value;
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
                              Checkbox(
                                value: user['isChecked'],
                                activeColor: Colors.green,
                                onChanged: (val) {
                                  setState(() {
                                    users[index]['isChecked'] = val!;
                                  });
                                },
                              ),
                            ],
                          ),
                        );
                      }).toList(),
                      const SizedBox(height: 20),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF21A800),
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          onPressed: () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => InvitationScreen(),
                                ));
                          },
                          child: const Text(
                            'Send Invitation',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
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
      child: 
      
          Container(
              height: 50,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Color(0xFF21A800)),
                  ),
            child: Row(
                      children: [
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: TextField(
                              decoration: InputDecoration(
                                hintText: "Search here",
                                hintStyle:
                                    TextStyle(fontSize: 17, color: Colors.grey),
                                border: InputBorder.none,
                              ),
                            ),
                          ),
                        ),
                        Container(
                          width: 55,
                          height: 50,
                          decoration: BoxDecoration(
                            color: Color(0xFF21A800),
                            borderRadius: BorderRadius.only(
                              topRight: Radius.circular(10),
                              bottomRight: Radius.circular(10),
                            ),
                          ),
                          child:
                              Icon(Icons.search, color: Colors.white, size: 25),
                        ),
                      ],
                    ),
          ),
    );
  }

  Widget _buildBottomNavigationBar() {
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

  Widget _buildAppBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      color: Colors.white,
      child: Row(
        children: [
          const Icon(Icons.arrow_back, color: Colors.green),
          const SizedBox(width: 90),
          Text(
            'Invite Friends',
            style: GoogleFonts.sansita(
              fontSize: 28,
              color: const Color(0xFF21A800),
            ),
          ),
        ],
      ),
    );
  }
}
