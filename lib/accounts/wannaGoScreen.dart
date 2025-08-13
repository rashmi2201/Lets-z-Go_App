import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:letz_go/home/keepersScreen.dart';

class WannaGoScreen extends StatefulWidget {
  const WannaGoScreen({super.key});

  @override
  State<WannaGoScreen> createState() => _WannaGoScreenState();
}

class _WannaGoScreenState extends State<WannaGoScreen> {
  final Color primaryGreen = const Color(0xFF21A800);
  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    if (index == _selectedIndex) return;
    setState(() => _selectedIndex = index);

    if (index == 2) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const KeepersScreen()),
      );
    }
  }

  Widget buildNavItem(String iconPath, String label, int index) {
    return GestureDetector(
      onTap: () => _onItemTapped(index),
      child: Column(
        children: [
          Image.asset(
            iconPath,
            height: 26,
            color: _selectedIndex == index ? primaryGreen : Colors.black,
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: _selectedIndex == index ? primaryGreen : Colors.black,
            ),
          ),
        ],
      ),
    );
  }

  Widget buildEventCard({
    required String dateLabel,
    required String category,
    required String imagePath,
    required String title,
    required String location,
    required String date,
    required String time,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Date Label
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18),
            child: Text(
              dateLabel,
              style: GoogleFonts.sansita(
                fontSize: 17,
                color: primaryGreen,
              ),
            ),
          ),
          const SizedBox(height: 8),

          // Event Card
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 4,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Image + Category
                Stack(
                  children: [
                    ClipRRect(
                      borderRadius:
                          BorderRadius.vertical(top: Radius.circular(12)),
                      child: Image.asset(
                        imagePath,
                        width: double.infinity,
                        height: MediaQuery.of(context).size.height * 0.15,
                        fit: BoxFit.cover,
                      ),
                    ),
                    Positioned(
                      top: 8,
                      left: 8,
                      child: Container(
                        padding:
                            EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: Color(0xFFBDFFAB),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          category,
                          style: GoogleFonts.poppins(
                              fontSize: 12, color: primaryGreen),
                        ),
                      ),
                    ),
                  ],
                ),

                // Title
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  child: Text(
                    title,
                    style: GoogleFonts.poppins(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),

                // Location, Date, Time, Share
                Padding(
                  padding:
                      const EdgeInsets.only(left: 12, right: 12, bottom: 10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.location_on_outlined, size: 16),
                          SizedBox(width: 4),
                          Text(location,
                              style: GoogleFonts.poppins(fontSize: 12)),
                          SizedBox(width: 10),
                          Icon(Icons.calendar_today_outlined, size: 16),
                          SizedBox(width: 4),
                          Text(date, style: GoogleFonts.poppins(fontSize: 12)),
                          SizedBox(width: 10),
                          Icon(Icons.access_time, size: 16),
                          SizedBox(width: 4),
                          Text(time, style: GoogleFonts.poppins(fontSize: 12)),
                          SizedBox(width: 7),
                          Icon(Icons.share_outlined, size: 16),
                          SizedBox(width: 4),
                          Text('Share')
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Top bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Icon(Icons.arrow_back, color: primaryGreen),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      "Wanna Go?",
                      style: GoogleFonts.sansita(
                        fontSize: 25,
                        color: primaryGreen,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(width: 32),
                ],
              ),
            ),

            // Scrollable list
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    buildEventCard(
                      dateLabel: "Today 24/07/2025 | 12:00",
                      category: "Live Music",
                      imagePath: "assets/Rectangle3.png",
                      title: "Lorem Ipsum Text Dummy Event Title",
                      location: "Nashville",
                      date: "20 Aug",
                      time: "12:00",
                    ),
                    buildEventCard(
                      dateLabel: "27/07/2025 | 16:00",
                      category: "Food & Drink",
                      imagePath: "assets/Rectangle2.png",
                      title: "Lorem Ipsum Text Dummy Event Title",
                      location: "Nashville",
                      date: "20 Aug",
                      time: "12:00",
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),

      // Bottom Navigation Bar
      bottomNavigationBar: Container(
        padding: const EdgeInsets.only(top: 10),
        decoration: const BoxDecoration(
          color: Colors.white,
          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 6)],
        ),
        child: BottomNavigationBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          currentIndex: _selectedIndex,
          selectedItemColor: primaryGreen,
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
      ),
    );
  }
}
