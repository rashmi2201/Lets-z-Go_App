import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:letz_go/home/keepersScreen.dart';

class ManageNotificationScreen extends StatefulWidget {
  const ManageNotificationScreen({super.key});

  @override
  State<ManageNotificationScreen> createState() =>
      _ManageNotificationScreenState();
}

class _ManageNotificationScreenState extends State<ManageNotificationScreen> {
  final Color primaryGreen = const Color(0xFF21A800);
  int _selectedIndex = 0;

  bool _toggle1 = true;
  bool _toggle2 = false;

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
                      "Manage Notifications",
                      style: GoogleFonts.sansita(
                        fontSize: width * 0.065,
                        color: primaryGreen,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  SizedBox(width: width * 0.09),
                ],
              ),
            ),

            // ------------------- TOGGLE ROWS -------------------
            Padding(
              padding:
                  EdgeInsets.symmetric(horizontal: width * 0.04, vertical: 20),
              child: Column(
                children: [
                  // Row 1
                  Container(
                    padding: EdgeInsets.symmetric(
                        vertical: width * 0.025, horizontal: width * 0.04),
                    decoration: BoxDecoration(
                      border: Border.all(color: primaryGreen, width: 1),
                      borderRadius: BorderRadius.circular(width * 0.02),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Push Notifications For All Events",
                          style: GoogleFonts.poppins(
                            fontSize: width * 0.03,
                          ),
                        ),
                        Row(
                          children: [
                            Text(
                              _toggle1 ? "On" : "Off",
                              style: GoogleFonts.poppins(
                                fontSize: width * 0.03,
                                fontWeight: FontWeight.w500,
                                color: _toggle1 ? primaryGreen : Colors.red,
                              ),
                            ),
                            Transform.scale(
                              scale: 0.8,
                              child: Switch(
                                value: _toggle1,
                                activeColor: primaryGreen,
                                onChanged: (val) {
                                  setState(() => _toggle1 = val);
                                },
                              ),
                            ),
                          ],
                        )
                      ],
                    ),
                  ),
                  SizedBox(height: width * 0.06),

                  // Row 2
                  Container(
                    padding: EdgeInsets.symmetric(
                        vertical: width * 0.025, horizontal: width * 0.04),
                    decoration: BoxDecoration(
                      border: Border.all(color: primaryGreen, width: 1),
                      borderRadius: BorderRadius.circular(width * 0.02),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("Email Alerts For All Events",
                            style: GoogleFonts.poppins(
                              fontSize: width * 0.04,
                            )),
                        Row(
                          children: [
                            Text(
                              _toggle2 ? "On" : "Off",
                              style: GoogleFonts.poppins(
                                fontSize: width * 0.03,
                                fontWeight: FontWeight.w500,
                                color: _toggle2 ? primaryGreen : Colors.red,
                              ),
                            ),
                            Transform.scale(
                              scale: 0.8,
                              child: Switch(
                                value: _toggle2,
                                activeColor: primaryGreen,
                                onChanged: (val) {
                                  setState(() => _toggle2 = val);
                                },
                              ),
                            ),
                          ],
                        )
                      ],
                    ),
                  ),
                ],
              ),
            ),
            // ----------------------------------------------------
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
