import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:letz_go/home/keepersScreen.dart';
import 'package:letz_go/home/inviteFriendsScreen.dart';
import 'package:google_fonts/google_fonts.dart';

class EventDetailsScreen extends StatefulWidget {
  const EventDetailsScreen({super.key});

  @override
  State<EventDetailsScreen> createState() => _EventDetailsScreenState();
}

class _EventDetailsScreenState extends State<EventDetailsScreen> {
  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    if (index == _selectedIndex) return;
    setState(() {
      _selectedIndex = index;
    });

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
      backgroundColor: Colors.white,
      bottomNavigationBar: Container(
        padding: EdgeInsets.only(top: 10),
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
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              children: [
                _buildAppBar(),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 16),
                        buildMainImageSection(),
                        const SizedBox(height: 12),
                        Text(
                          'Lorem Ipsum Text Dummy Event Title',
                          style: GoogleFonts.poppins(
                              fontSize: 19, fontWeight: FontWeight.w600),
                        ),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 12,
                          runSpacing: 10,
                          children: [
                            _buildTagNoIcon('Bars & Lounges'),
                            _buildTag(Icons.calendar_today, '20 Aug'),
                            _buildTag(Icons.access_time, '12:00'),
                          ],
                        ),
                        const SizedBox(height: 10),
                        buildFriendsInterestedBox(),
                        const SizedBox(height: 16),
                        buildSection('Overview'),
                        const SizedBox(height: 6),
                        Text(
                          'Lorem Ipsum is simply dummy text of the printing and typesetting industry. '
                          'Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s...'
                          'Read More',
                          style: GoogleFonts.poppins(
                              fontSize: 14, color: Colors.grey[700]),
                        ),
                        const SizedBox(height: 16),
                        buildSection('Location'),
                        const SizedBox(height: 6),
                        buildLocationBox(),
                        const SizedBox(height: 16),
                        buildSection('View On Map'),
                        const SizedBox(height: 8),
                        buildMapPreview(),
                        const SizedBox(height: 20),
                        buildSection('Organized By'),
                        const SizedBox(height: 12),
                        buildOrganizerRow(),
                        const SizedBox(height: 16),
                        Divider(thickness: 2, color: Color(0xFFBDFFAB)),
                        const SizedBox(height: 16),
                        buildSection('Events You May Like'),
                        const SizedBox(height: 12),
                        buildSuggestedEventCard(),
                        const SizedBox(height: 100),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            /// ✅ Bottom Fixed Buttons with Blur
            Positioned(
              bottom: 20,
              left: 16,
              right: 16,
              child: ClipRRect(
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                  child: Container(
                    height: 100,
                    child: Row(
                      children: [
                        Flexible(
                          flex: 2,
                          child: Container(
                            height: 60,
                            margin: const EdgeInsets.only(right: 10),
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [
                                  Color(0xFF6DEB5E),
                                  Color(0xFF14B23D),
                                ],
                              ),
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Center(
                              child: Text(
                                'Wanna Go?',
                                style: GoogleFonts.poppins(
                                  fontSize: 17,
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ),
                        Flexible(
                          flex: 1,
                          child: Container(
                            height: 58,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(color: Color(0xFF14B23D)),
                              color: Colors.white,
                            ),
                            child: Center(
                              child: Text(
                                'Share',
                                style: GoogleFonts.poppins(
                                  fontSize: 17,
                                  color: const Color(0xFF21A800),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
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
            color: _selectedIndex == index ? Color(0xFF21A800) : Colors.black,
          ),
          SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: _selectedIndex == index ? Color(0xFF21A800) : Colors.black,
            ),
          ),
        ],
      ),
    );
  }

  Widget buildMainImageSection() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Stack(
        children: [
          Image.asset(
            'assets/Rectangle1.png',
            height: 200,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
          Positioned(
            top: 8,
            left: 8,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: Color(0xFFBDFFAB),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(
                'Music & Nightlife',
                style: const TextStyle(color: Colors.black, fontSize: 12),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildFriendsInterestedBox() {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => InviteFriendScreen()),
        );
      },
      child: Container(
        height: 60,
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.green),
        ),
        child: Row(
          children: [
            SizedBox(
              width: 70,
              height: 40,
              child: Stack(
                children: [
                  Positioned(
                    left: 0,
                    child: CircleAvatar(
                      radius: 16,
                      backgroundImage: AssetImage('assets/Ellipse 12.png'),
                    ),
                  ),
                  Positioned(
                    left: 22,
                    child: CircleAvatar(
                      radius: 16,
                      backgroundImage: AssetImage('assets/Ellipse 13.png'),
                    ),
                  ),
                  Positioned(
                    left: 44,
                    child: CircleAvatar(
                      radius: 16,
                      backgroundImage: AssetImage('assets/Ellipse 14.png'),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                "5 Friends are Interested",
                style: TextStyle(fontSize: 15, color: Colors.green),
              ),
            ),
            Icon(
              Icons.remove_red_eye_outlined,
              color: Colors.green,
              size: 20,
            ),
          ],
        ),
      ),
    );
  }

  Widget buildSection(String title) {
    return Text(title, style: GoogleFonts.sansita(fontSize: 22));
  }

  Widget buildLocationBox() {
    return Container(
      height: 50,
      width: 360,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.green),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          children: [
            Icon(
              Icons.location_on_outlined,
              color: Color(0xFF21A800),
            ),
            SizedBox(width: 3),
            Text(
              '124 Lorem Ipsum Nashville',
              style: TextStyle(color: Color(0xFF21A800)),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildMapPreview() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: Colors.green, // Green border
          width: 1, // Thickness of the border
        ),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(5),
        child: Stack(
          children: [
            Image.asset(
              'assets/Rectangle7.png',
              height: 180,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
            Positioned(
              top: 50,
              left: 178,
              child: Image.asset(
                'assets/map.png',
                width: 40,
                height: 40,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildOrganizerRow() {
    return Row(
      children: [
        CircleAvatar(
          radius: 24,
          backgroundImage: AssetImage('assets/Ellipse 15.png'),
        ),
        const SizedBox(width: 12),
        Text(
          'Lorem Ipsum Dummy Text',
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w600,
            fontSize: 16,
          ),
        ),
      ],
    );
  }

  Widget buildSuggestedEventCard() {
    return Column(
      children: [
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: Colors.grey.shade100,
          ),
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  'assets/Rectangle4.png',
                  height: 160,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
              Positioned(
                top: 10,
                left: 10,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: Color(0xFFBDFFAB),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: const Text(
                    'Live Music',
                    style: TextStyle(color: Colors.black, fontSize: 12),
                  ),
                ),
              ),
              Positioned(
                top: -20,
                right: 10,
                child: GestureDetector(
                  onTap: () {
                    // Handle favorite toggle
                  },
                  child: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 5,
                        )
                      ],
                    ),
                    child: Icon(
                      Icons.favorite_border,
                      color: Colors.green,
                      size: 27,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildAppBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      color: Colors.white,
      child: Row(
        children: [
          GestureDetector(
              onTap: (){
                Navigator.pop(context);
              },
              child: const Icon(Icons.arrow_back, color: Colors.green)),
          const SizedBox(width: 70),
          Text(
            'Event Details',
            style: GoogleFonts.sansita(
              fontSize: 25,
              color: const Color(0xFF21A800),
            ),
          ),
          const Spacer(),
          const Icon(Icons.favorite_outline_sharp, color: Colors.black),
          const SizedBox(width: 16),
          const Icon(Icons.share_outlined, color: Colors.black),
        ],
      ),
    );
  }

  Widget _buildTag(IconData icon, String label) {
    return Container(
      height: 40,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.green),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 20, color: Colors.green),
          const SizedBox(width: 6),
          Text(label,
              style: const TextStyle(fontSize: 14, color: Colors.green)),
        ],
      ),
    );
  }

  Widget _buildTagNoIcon(String label) {
    return Container(
      height: 40,
      width: 163,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.green),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Center(
        child: Text(label,
            style: const TextStyle(fontSize: 14, color: Colors.green)),
      ),
    );
  }
}
