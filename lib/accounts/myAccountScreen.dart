import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:letz_go/accounts/accountChangePasswordScreen.dart';
import 'package:letz_go/accounts/eventAttendedScreen.dart';
import 'package:letz_go/accounts/manageNotificationsScreen.dart';
import 'package:letz_go/accounts/modelEventCategories.dart';
import 'package:letz_go/accounts/profileEditScreen.dart';
import 'package:letz_go/accounts/wannaGoScreen.dart';
import 'package:letz_go/home/keepersScreen.dart';

// ------------------ PLACEHOLDER SCREENS ------------------
class ManageEventCategoriesScreen extends StatelessWidget {
  const ManageEventCategoriesScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Manage Event Categories")),
      body: const Center(child: Text("Manage Event Categories Page")),
    );
  }
}

class ContactUsScreen extends StatelessWidget {
  const ContactUsScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Contact Us")),
      body: const Center(child: Text("Contact Us Page")),
    );
  }
}

class TermsConditionsScreen extends StatelessWidget {
  const TermsConditionsScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Terms & Conditions")),
      body: const Center(child: Text("Terms & Conditions Page")),
    );
  }
}

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Privacy Policy")),
      body: const Center(child: Text("Privacy Policy Page")),
    );
  }
}
// ----------------------------------------------------------

class MyAccountScreen extends StatefulWidget {
  const MyAccountScreen({super.key});

  @override
  State<MyAccountScreen> createState() => _MyAccountScreenState();
}

class _MyAccountScreenState extends State<MyAccountScreen> {
  int _selectedIndex = 0;
  final Color primaryGreen = const Color(0xFF21A800);
  final Color lightGreen = const Color(0xFFBDFFAB); // updated light green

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

  Widget buildStatCard(String number, String label, {double? width}) {
    return Container(
      width: width,
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(
        border: Border.all(color: primaryGreen),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          Text(
            number,
            style: GoogleFonts.sansita(
              fontSize: 26,
              fontWeight: FontWeight.w700,
              color: primaryGreen,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: GoogleFonts.poppins(
              fontSize: 14,
              color: primaryGreen,
              fontWeight: FontWeight.w500,
            ),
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

  Widget buildMenuList(List<String> items) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: primaryGreen, width: 1),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          children: List.generate(items.length, (index) {
            return InkWell(
              onTap: () {
                // Navigation logic for specific menu items
                if (items[index] == "Change Password") {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => const AccountChangePasswordScreen()),
                  );
                } else if (items[index] == "Manage Event Categories") {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => const ManageEventCategories()),
                  );
                } else if (items[index] == "Manage Notifications") {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => const ManageNotificationScreen()),
                  );
                } else if (items[index] == "Contact Us") {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const ContactUsScreen()),
                  );
                } else if (items[index] == "Terms & Conditions") {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => const TermsConditionsScreen()),
                  );
                } else if (items[index] == "Privacy Policy") {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => const PrivacyPolicyScreen()),
                  );
                }
              },
              child: Container(
                padding:
                    const EdgeInsets.symmetric(vertical: 14, horizontal: 14),
                decoration: BoxDecoration(
                  border: index != items.length - 1
                      ? Border(
                          bottom: BorderSide(color: primaryGreen, width: 1),
                        )
                      : null,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(items[index],
                        style: GoogleFonts.poppins(fontSize: 15)),
                    Icon(Icons.arrow_forward_ios,
                        size: 14, color: Colors.black),
                  ],
                ),
              ),
            );
          }),
        ),
      ),
    );
  }

  Widget buildProfileHeader() {
    return Stack(
      children: [
        Container(
          height: 140,
          decoration: BoxDecoration(
            color: const Color(0xFFD8FAD4),
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(50),
              topRight: Radius.circular(50),
            ),
          ),
          padding: const EdgeInsets.only(left: 80, right: 16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(width: 60),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      " Richard Lewis",
                      style: GoogleFonts.sansita(
                        color: Colors.black,
                        fontSize: 27,
                      ),
                    ),
                    Row(
                      children: [
                        Icon(Icons.location_on_outlined,
                            size: 20, color: Colors.black),
                        const SizedBox(width: 2),
                        Text(
                          "Nashville, Tennessee",
                          style: GoogleFonts.sansita(
                            fontSize: 17,
                            color: Colors.black87,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Text(
                          "14 Following",
                          style: GoogleFonts.sansita(fontSize: 15),
                        ),
                        const SizedBox(width: 15),
                        Text(
                          "08 Followers",
                          style: GoogleFonts.sansita(fontSize: 15),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Icon(Icons.edit_square, color: Colors.black),
            ],
          ),
        ),
        Positioned(
          left: 36,
          top: 30,
          child: GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ProfileEditScreen()),
              );
            },
            child: Container(
              padding: const EdgeInsets.all(3),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: const Color(0xFF21A800),
                  width: 2,
                ),
              ),
              child: const CircleAvatar(
                radius: 40,
                backgroundImage: AssetImage("assets/Ellipse 11 (2).png"),
              ),
            ),
          ),
        )
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Fixed Top Bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              child: Row(
                children: [
                  const SizedBox(width: 20),
                  Expanded(
                    child: Text(
                      "My Account",
                      style: GoogleFonts.sansita(
                        fontSize: 26,
                        color: primaryGreen,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(width: 32),
                ],
              ),
            ),
            // Scrollable content
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    buildProfileHeader(),
                    Padding(
                      padding: const EdgeInsets.all(15.0),
                      child: Text(
                        'Your Events',
                        style: GoogleFonts.sansita(
                          fontSize: 28,
                          color: Colors.black,
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(15.0),
                      child: Row(
                        children: [
                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (_) => const WannaGoScreen()),
                              );
                            },
                            child: buildStatCard("02", "Wanna Go?", width: size.width / 2 - 20),
                          ),
                          const SizedBox(width: 10),
                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (_) =>
                                        const EventAttendedScreen()),
                              );
                            },
                            child: buildStatCard("12", "Event Attended",
                                width: size.width / 2 - 20),
                          ),
                        ],
                      ),
                    ),
                    buildMenuList([
                      "Invitations",
                      "Friends",
                      "Manage Event Categories",
                      "Change Password",
                      "Manage Notifications",
                      "Contact Us",
                      "Terms & Conditions",
                      "Privacy Policy",
                    ]),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      // Fixed Bottom Navigation Bar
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
