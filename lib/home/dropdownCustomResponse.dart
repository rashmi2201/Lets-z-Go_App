import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:letz_go/home/keepersScreen.dart';

class CustomResponseScreen extends StatefulWidget {
  const CustomResponseScreen({super.key});

  @override
  State<CustomResponseScreen> createState() => _CustomResponseScreenState();
}

class _CustomResponseScreenState extends State<CustomResponseScreen> {
  int _selectedIndex = 0;
  int _selectedResponseIndex = -1;

  void _onItemTapped(int index) {
    if (index == _selectedIndex) return;
    setState(() => _selectedIndex = index);
    if (index == 2) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => KeepersScreen()),
      );
    }
  }

  List<String> get responses => [
        "Oh no—I can’t make {event_name} but I know you’ll have a blast!",
        "Sorry, I’ll miss {event_name}, but let me know how it goes.",
        "Bummer—I can’t join {event_name}, but I’m cheering you on!",
        "I’ll have to pass on {event_name}, but count me in next time.",
        "Alas, I can’t make {event_name}, but you’ll rock it!",
        "Wish I could, but I can’t do {event_name} —take lots of pics!",
      ];

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: _buildBottomNavBar(width),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(width * 0.04),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildAppBar(),
              SizedBox(height: 20),
              Text(
                'Custom Response',
                style: GoogleFonts.sansita(
                  fontSize: width * 0.06,
                ),
              ),
              SizedBox(height: width * 0.03),
              Expanded(
                child: ListView.separated(
                  itemCount: responses.length,
                  separatorBuilder: (_, __) => SizedBox(height: width * 0.03),
                  itemBuilder: (context, index) {
                    final isSelected = _selectedResponseIndex == index;
                    return GestureDetector(
                      onTap: () {
                        setState(() => _selectedResponseIndex = index);
                      },
                      child: Container(
                        padding: EdgeInsets.all(width * 0.035),
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: isSelected
                                ? const Color(0xFF21A800)
                                : Colors.green.shade400,
                            width: 1.8,
                          ),
                          borderRadius: BorderRadius.circular(10),
                          color: isSelected
                              ? const Color(0xFFEBFFE3)
                              : Colors.transparent,
                        ),
                        child: Text(
                          responses[index],
                          style: GoogleFonts.poppins(
                            fontSize: width * 0.038,
                            color: Colors.black,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              SizedBox(height: width * 0.05),
              SizedBox(
                width: double.infinity,
                height: width * 0.13,
                child: Container(
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [
                        Color(0xFF21A800), // dark green
                        Color(0xFF70D752), // light green
                      ],
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ElevatedButton(
                    onPressed: () {
                      // TODO: Handle response submission
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.transparent,
                      shadowColor: Colors.transparent,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(
                      'Submit Your Response',
                      style: GoogleFonts.poppins(
                        fontSize: width * 0.045,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAppBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 19, vertical: 4),
      color: Colors.white,
      child: Row(
        children: [
          const Icon(Icons.arrow_back, color: Colors.green, size: 28),
          const SizedBox(width: 90),
          Text(
            'Not Sure',
            style: GoogleFonts.sansita(
              fontSize: 28,
              color: const Color(0xFF21A800),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNavBar(double width) {
    return Container(
      padding: EdgeInsets.only(top: width * 0.02),
      decoration: BoxDecoration(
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
        selectedFontSize: width * 0.03,
        unselectedFontSize: width * 0.03,
        items: [
          BottomNavigationBarItem(
              icon: buildNavItem('assets/home.png', 'My Mixz', 0, width),
              label: ''),
          BottomNavigationBarItem(
              icon: buildNavItem('assets/buzz.png', 'The Buzz', 1, width),
              label: ''),
          BottomNavigationBarItem(
              icon: buildNavItem('assets/heart.png', 'Keeperz', 2, width),
              label: ''),
          BottomNavigationBarItem(
              icon: buildNavItem(
                  'assets/nounhistory.png', 'Flashbackz', 3, width),
              label: ''),
          BottomNavigationBarItem(
              icon: buildNavItem('assets/messagesquare.png', 'Chat', 4, width),
              label: ''),
        ],
      ),
    );
  }

  Widget buildNavItem(String iconPath, String label, int index, double width) {
    return GestureDetector(
      onTap: () => _onItemTapped(index),
      child: Column(
        children: [
          Image.asset(
            iconPath,
            height: width * 0.065,
            color: _selectedIndex == index
                ? const Color(0xFF21A800)
                : Colors.black,
          ),
          SizedBox(height: width * 0.01),
          Text(
            label,
            style: TextStyle(
              fontSize: width * 0.03,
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
