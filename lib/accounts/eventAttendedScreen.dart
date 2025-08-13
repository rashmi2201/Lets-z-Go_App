import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:letz_go/home/keepersScreen.dart';

class EventAttendedScreen extends StatefulWidget {
  const EventAttendedScreen({super.key});

  @override
  State<EventAttendedScreen> createState() => _EventAttendedScreenState();
}

class _EventAttendedScreenState extends State<EventAttendedScreen> {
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
          SizedBox(height: MediaQuery.of(context).size.height * 0.004),
          Text(
            label,
            style: TextStyle(
              fontSize: MediaQuery.of(context).size.width * 0.03,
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
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Padding(
      padding: EdgeInsets.symmetric(vertical: height * 0.01),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
   
          Padding(
            padding: EdgeInsets.symmetric(horizontal: width * 0.045),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Flexible(
                  child: Text(
                    dateLabel,
                    style: GoogleFonts.sansita(
                      fontSize: width * 0.045,
                      color: primaryGreen,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(
                      horizontal: width * 0.025, vertical: height * 0.005),
                  decoration: BoxDecoration(
                    color: const Color(0xFF6CD551),
                    borderRadius: BorderRadius.circular(width * 0.04),
                  ),
                  child: Text(
                    "Completed",
                    style: GoogleFonts.poppins(
                      fontSize: width * 0.03,
                      color: Colors.white,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: height * 0.01),

          // Event Card
          Container(
            margin: EdgeInsets.symmetric(horizontal: width * 0.04),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(width * 0.03),
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 4,
                  offset: const Offset(0, 2),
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
                      borderRadius: BorderRadius.vertical(
                          top: Radius.circular(width * 0.03)),
                      child: Image.asset(
                        imagePath,
                        width: double.infinity,
                        height: height * 0.18,
                        fit: BoxFit.cover,
                      ),
                    ),
                    Positioned(
                      top: height * 0.01,
                      left: width * 0.02,
                      child: Container(
                        padding: EdgeInsets.symmetric(
                            horizontal: width * 0.025,
                            vertical: height * 0.005),
                        decoration: BoxDecoration(
                          color: const Color(0xFFBDFFAB),
                          borderRadius: BorderRadius.circular(width * 0.015),
                        ),
                        child: Text(
                          category,
                          style: GoogleFonts.poppins(
                            fontSize: width * 0.03,
                            color: primaryGreen,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                // Title
                Padding(
                  padding: EdgeInsets.symmetric(
                      horizontal: width * 0.03, vertical: height * 0.01),
                  child: Text(
                    title,
                    style: GoogleFonts.poppins(
                      fontSize: width * 0.04,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),

                // Location, Date, Time, Share
                Padding(
                  padding: EdgeInsets.only(
                      left: width * 0.03,
                      right: width * 0.03,
                      bottom: height * 0.012),
                  child: Wrap(
                    spacing: width * 0.025,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      const Icon(Icons.location_on_outlined, size: 16),
                      Text(location,
                          style: GoogleFonts.poppins(fontSize: width * 0.03)),
                      const Icon(Icons.calendar_today_outlined, size: 16),
                      Text(date,
                          style: GoogleFonts.poppins(fontSize: width * 0.03)),
                      const Icon(Icons.access_time, size: 16),
                      Text(time,
                          style: GoogleFonts.poppins(fontSize: width * 0.03)),
                      const Icon(Icons.share_outlined, size: 16),
                      Text('Share', style: TextStyle(fontSize: width * 0.03)),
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
    final width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Top bar
            Padding(
              padding: EdgeInsets.symmetric(
                  horizontal: width * 0.04, vertical: width * 0.035),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Icon(Icons.arrow_back,
                        color: primaryGreen, size: width * 0.06),
                  ),
                  SizedBox(width: width * 0.03),
                  Expanded(
                    child: Text(
                      "Event Attended",
                      style: GoogleFonts.sansita(
                        fontSize: width * 0.065,
                        color: primaryGreen,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  SizedBox(width: width * 0.08),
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
        padding: EdgeInsets.only(top: width * 0.025),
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
          selectedFontSize: width * 0.03,
          unselectedFontSize: width * 0.03,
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
