import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:letz_go/home/dropdownCustomResponse.dart';
import 'package:letz_go/home/interestedFriendScreen.dart';
import 'package:letz_go/home/keepersScreen.dart';

import 'package:google_fonts/google_fonts.dart';

class InviteEventDetailsScreen extends StatefulWidget {
  const InviteEventDetailsScreen({super.key});

  @override
  State<InviteEventDetailsScreen> createState() =>
      _InviteEventDetailsScreenState();
}

class _InviteEventDetailsScreenState extends State<InviteEventDetailsScreen> {
  int _selectedIndex = 0;
  String respondNotSure = 'Not Sure';
  String respondCant = 'I Can’t';

  void _onItemTapped(int index) {
    if (index == _selectedIndex) return;
    setState(() {
      _selectedIndex = index;
    });
    if (index == 2) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => KeepersScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final paddingHorizontal = width * 0.04;

    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Divider(
              endIndent: 13,
              thickness: 2,
              indent: 13,
              color: const Color(0xFFBDFFAB)),
          Padding(
            padding:
                EdgeInsets.fromLTRB(paddingHorizontal, 8, paddingHorizontal, 0),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Respond To Emma",
                style: GoogleFonts.poppins(
                    fontSize: width * 0.045, fontWeight: FontWeight.w600),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(
                horizontal: paddingHorizontal, vertical: 8),
            child: Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                     Navigator.push(context, MaterialPageRoute(builder: (context) => CustomResponseScreen()));
                    },
                    style: ElevatedButton.styleFrom(
                      foregroundColor: Colors.green,
                      backgroundColor: Colors.white,
                      side: BorderSide(color: Colors.green),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      padding: EdgeInsets.symmetric(vertical: width * 0.035),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Text(
                          'Not Sure',
                          style: TextStyle(
                            fontSize: width * 0.038,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Icon(
                          Icons.keyboard_arrow_down_outlined,
                          color: Colors.green,
                          size: 25,
                        )
                      ],
                    ),
                  ),
                ),
                SizedBox(width: width * 0.03),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      // Handle "I Can’t" tap
                    },
                    style: ElevatedButton.styleFrom(
                      foregroundColor: Colors.red,
                      backgroundColor: Colors.white,
                      side: BorderSide(color: Colors.red),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      padding: EdgeInsets.symmetric(vertical: width * 0.035),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Text(
                          'I Can’t',
                          style: TextStyle(
                            fontSize: width * 0.038,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Icon(
                          Icons.keyboard_arrow_down_outlined,
                          color: Colors.red,
                          size: 25,
                        )
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: width * 0.03),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: paddingHorizontal),
            child: Container(
              height: width * 0.13,
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                    colors: [Color(0xFF6DEB5E), Color(0xFF14B23D)]),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Let’z Go!",
                      style: GoogleFonts.poppins(
                          fontSize: width * 0.05,
                          fontWeight: FontWeight.bold,
                          color: Colors.white),
                    ),
                     Icon(
                          Icons.keyboard_arrow_down_outlined,
                          color: Colors.white,
                          size: 25,
                        )
                
                  ],
                ),
              ),
            ),
          ),
          SizedBox(height: width * 0.04),
          Container(
            padding: EdgeInsets.only(top: width * 0.025),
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
                    icon: buildNavItem(
                        'assets/messagesquare.png', 'Chat', 4, width),
                    label: ''),
              ],
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            _buildAppBar(width),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    _buildGreenHeader(width),
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.only(
                          left: paddingHorizontal, top: width * 0.02),
                      child: Text(
                        'Today 24/07/2025 | 12:00',
                        style: GoogleFonts.poppins(
                            fontSize: width * 0.034,
                            color: Colors.green,
                            fontWeight: FontWeight.w500),
                      ),
                    ),
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.only(
                          left: paddingHorizontal, top: width * 0.02),
                      child: Text(
                        'Emma Stone Invited You To Event',
                        style: GoogleFonts.sansita(
                            fontSize: width * 0.055,
                            color: Colors.black,
                            fontWeight: FontWeight.w500),
                      ),
                    ),
                    Padding(
                      padding:
                          EdgeInsets.symmetric(horizontal: paddingHorizontal),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: width * 0.04),
                          buildMainImageSection(width),
                          SizedBox(height: width * 0.03),
                          Text(
                            'Lorem Ipsum Text Dummy Event Title',
                            style: GoogleFonts.poppins(
                                fontSize: width * 0.05,
                                fontWeight: FontWeight.w600),
                          ),
                          SizedBox(height: width * 0.02),
                          Wrap(
                            spacing: width * 0.02,
                            runSpacing: width * 0.025,
                            children: [
                              _buildTagNoIcon('Bars & Lounges', width),
                              _buildTag(Icons.calendar_today, '20 Aug', width),
                              _buildTag(Icons.access_time, '12:00', width),
                            ],
                          ),
                          SizedBox(height: width * 0.025),
                          buildFriendsInterestedBox(width),
                          SizedBox(height: width * 0.04),
                          buildSection('Overview', width),
                          SizedBox(height: width * 0.015),
                          Text(
                            'Lorem Ipsum ... Read More',
                            style: GoogleFonts.poppins(
                                fontSize: width * 0.035,
                                color: Colors.grey[700]),
                          ),
                          SizedBox(height: width * 0.04),
                          buildSection('Location', width),
                          SizedBox(height: width * 0.015),
                          buildLocationBox(width),
                          SizedBox(height: width * 0.04),
                          buildSection('View On Map', width),
                          SizedBox(height: width * 0.02),
                          buildMapPreview(width),
                          SizedBox(height: width * 0.05),
                          buildSection('Organized By', width),
                          SizedBox(height: width * 0.03),
                          buildOrganizerRow(width),
                          SizedBox(height: width * 0.04),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDropdown(String value, List<String> options, Color borderColor,
      ValueChanged<String?> onChanged, double width) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: borderColor),
        borderRadius: BorderRadius.circular(10),
      ),
      padding: EdgeInsets.symmetric(horizontal: width * 0.03),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          icon: Icon(Icons.keyboard_arrow_down, color: borderColor),
          style: TextStyle(color: borderColor, fontSize: width * 0.035),
          items: options
              .map((e) => DropdownMenuItem(child: Text(e), value: e))
              .toList(),
          onChanged: onChanged,
        ),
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
          Text(label,
              style: TextStyle(
                fontSize: width * 0.03,
                color: _selectedIndex == index
                    ? const Color(0xFF21A800)
                    : Colors.black,
              )),
        ],
      ),
    );
  }

  Widget _buildAppBar(double width) {
    return Container(
      padding: EdgeInsets.symmetric(
          horizontal: width * 0.04, vertical: width * 0.03),
      color: Colors.white,
      child: Row(
        children: [
          Icon(Icons.arrow_back, color: Colors.green, size: width * 0.065),
          SizedBox(width: width * 0.15),
          Text('Event Details',
              style: GoogleFonts.sansita(
                  fontSize: width * 0.075, color: const Color(0xFF21A800))),
          const Spacer(),
          Icon(Icons.favorite_outline_sharp,
              color: Colors.black, size: width * 0.065),
          SizedBox(width: width * 0.04),
          Icon(Icons.share_outlined, color: Colors.black, size: width * 0.065),
        ],
      ),
    );
  }

  Widget _buildGreenHeader(double width) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xFFBDFFAB),
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(50),
          topRight: Radius.circular(50),
          bottomLeft: Radius.circular(0),
          bottomRight: Radius.circular(0),
        ),
      ),
      padding: EdgeInsets.symmetric(
        horizontal: width * 0.15,
        vertical: width * 0.05,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircleAvatar(
                radius: width * 0.08,
                backgroundColor: const Color(0xFF21A800),
                child: ClipOval(
                  child: Image.asset(
                    'assets/icon.png',
                    fit: BoxFit.cover,
                    width: width * 0.1,
                    height: width * 0.1,
                  ),
                ),
              ),
              SizedBox(height: width * 0.01),
              Text(
                'Betty AI',
                style: GoogleFonts.poppins(
                  fontSize: width * 0.035,
                  fontWeight: FontWeight.w500,
                  color: const Color(0xFF21A800),
                ),
              ),
            ],
          ),
          SizedBox(width: width * 0.04),
          Expanded(
            child: Align(
              alignment: Alignment.centerLeft,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Emma thinks this',
                    style: GoogleFonts.sansita(
                      fontSize: width * 0.06,
                      color: Colors.black,
                    ),
                  ),
                  Text(
                    'will be super fun!',
                    style: GoogleFonts.sansita(
                      fontSize: width * 0.06,
                      color: Colors.black,
                    ),
                  ),
                  Text(
                    'Wanna Go?',
                    style: GoogleFonts.sansita(
                      fontSize: width * 0.055,
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildMainImageSection(double width) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Stack(children: [
        Image.asset('assets/Rectangle1.png',
            height: width * 0.45, width: double.infinity, fit: BoxFit.cover),
        Positioned(
          top: width * 0.02,
          left: width * 0.02,
          child: Container(
            padding: EdgeInsets.symmetric(
                horizontal: width * 0.02, vertical: width * 0.006),
            decoration: BoxDecoration(
              color: const Color(0xFFBDFFAB),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text('Music & Nightlife',
                style: TextStyle(color: Colors.black, fontSize: width * 0.03)),
          ),
        ),
      ]),
    );
  }

  Widget buildFriendsInterestedBox(double width) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
            context, MaterialPageRoute(builder: (_) => InterestedFriendScreen()));
      },
      child: Container(
        height: width * 0.15,
        width: double.infinity,
        padding: EdgeInsets.symmetric(horizontal: width * 0.03),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.green)),
        child: Row(
          children: [
          SizedBox(
            width: width * 0.23,
            height: width * 0.1,
            child: Stack(children: [
              Positioned(
                  left: 0,
                  child: CircleAvatar(
                      radius: width * 0.05,
                      backgroundImage: AssetImage('assets/Ellipse 12.png'))),
              Positioned(
                  left: width * 0.07,
                  child: CircleAvatar(
                      radius: width * 0.05,
                      backgroundImage: AssetImage('assets/Ellipse 13.png'))),
              Positioned(
                  left: width * 0.14,
                  child: CircleAvatar(
                      radius: width * 0.05,
                      backgroundImage: AssetImage('assets/Ellipse 14.png'))),
            ]),
          ),
          SizedBox(width: width * 0.03),
          Expanded(
            child: Text("5 Friends are Interested",
                style: TextStyle(fontSize: width * 0.04, color: Colors.green)),
          ),
          Icon(Icons.remove_red_eye_outlined,
              color: Colors.green, size: width * 0.065),
        ]),
      ),
    );
  }

  Widget buildSection(String title, double width) {
    return Text(title, style: GoogleFonts.sansita(fontSize: width * 0.06));
  }

  Widget buildLocationBox(double width) {
    return Container(
      height: width * 0.10,
      width: double.infinity,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.green)),
      child: Padding(
        padding: EdgeInsets.all(width * 0.02),
        child: Row(
          children: [
            Icon(Icons.location_on_outlined,
                color: Color(0xFF21A800), size: width * 0.06),
            SizedBox(width: width * 0.01),
            Text(
              '124 Lorem Ipsum Nashville',
              style:
                  TextStyle(color: Color(0xFF21A800), fontSize: width * 0.045),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildMapPreview(double width) {
    return Container(
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: Colors.green)),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(5),
        child: Stack(children: [
          Image.asset('assets/Rectangle7.png',
              height: width * 0.4, width: double.infinity, fit: BoxFit.cover),
          Positioned(
              top: width * 0.11,
              left: width * 0.5,
              child: Image.asset('assets/map.png',
                  width: width * 0.1, height: width * 0.1)),
        ]),
      ),
    );
  }

  Widget buildOrganizerRow(double width) {
    return Row(children: [
      CircleAvatar(
        radius: width * 0.07,
        backgroundImage: AssetImage('assets/Ellipse 15.png'),
      ),
      SizedBox(width: width * 0.03),
      Text('Lorem Ipsum Dummy Text',
          style: GoogleFonts.poppins(
              fontSize: width * 0.045, fontWeight: FontWeight.w600)),
    ]);
  }

  Widget buildSuggestedEventCard(double width) {
    return Container(
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12), color: Colors.grey.shade100),
      child: Stack(clipBehavior: Clip.none, children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Image.asset('assets/Rectangle4.png',
              height: width * 0.45, width: double.infinity, fit: BoxFit.cover),
        ),
        Positioned(
          top: width * 0.025,
          left: width * 0.025,
          child: Container(
            padding: EdgeInsets.symmetric(
                horizontal: width * 0.03, vertical: width * 0.01),
            decoration: BoxDecoration(
                color: Color(0xFFBDFFAB),
                borderRadius: BorderRadius.circular(6)),
            child: Text('Live Music',
                style: TextStyle(color: Colors.black, fontSize: width * 0.035)),
          ),
        ),
        Positioned(
          top: -width * 0.05,
          right: width * 0.03,
          child: GestureDetector(
            onTap: () {},
            child: Container(
              width: width * 0.12,
              height: width * 0.12,
              decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                        color: Colors.black.withOpacity(0.1), blurRadius: 5)
                  ]),
              child: Icon(Icons.favorite_border,
                  color: Colors.green, size: width * 0.08),
            ),
          ),
        ),
      ]),
    );
  }

  Widget _buildTag(IconData icon, String label, double width) {
    return Container(
      height: width * 0.11,
      padding: EdgeInsets.symmetric(
          horizontal: width * 0.03, vertical: width * 0.02),
      decoration: BoxDecoration(
          border: Border.all(color: Colors.green),
          borderRadius: BorderRadius.circular(10)),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        Icon(icon, size: width * 0.06, color: Colors.green),
        SizedBox(width: width * 0.015),
        Text(label,
            style: TextStyle(fontSize: width * 0.035, color: Colors.green)),
      ]),
    );
  }

  Widget _buildTagNoIcon(String label, double width) {
    return Container(
      height: width * 0.11,
      width: width * 0.38,
      padding: EdgeInsets.symmetric(
          horizontal: width * 0.03, vertical: width * 0.02),
      decoration: BoxDecoration(
          border: Border.all(color: Colors.green),
          borderRadius: BorderRadius.circular(10)),
      child: Center(
        child: Text(label,
            style: TextStyle(fontSize: width * 0.035, color: Colors.green)),
      ),
    );
  }
}
