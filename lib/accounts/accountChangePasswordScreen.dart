import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:letz_go/home/keepersScreen.dart';

class AccountChangePasswordScreen extends StatefulWidget {
  const AccountChangePasswordScreen({super.key});

  @override
  State<AccountChangePasswordScreen> createState() =>
      _AccountChangePasswordScreenState();
}

class _AccountChangePasswordScreenState
    extends State<AccountChangePasswordScreen> {
  final Color primaryGreen = const Color(0xFF21A800);
  int _selectedIndex = 0;

  bool _obscureOld = true;
  bool _obscureNew = true;
  bool _obscureConfirm = true;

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

  Widget buildPasswordField(
      String hintText, bool obscureText, VoidCallback toggleVisibility) {
    return TextField(
      obscureText: obscureText,
      decoration: InputDecoration(
        prefixIcon: Padding(
          padding: const EdgeInsets.all(12),
          child: Image.asset(
            "assets/lock.png",
            width: 20,
            height: 20,
            fit: BoxFit.contain,
            color: primaryGreen,
          ),
        ),
        suffixIcon: IconButton(
          icon: Icon(
            obscureText ? Icons.visibility_off : Icons.visibility,
            color: primaryGreen,
          ),
          onPressed: toggleVisibility,
        ),
        hintText: hintText,
        hintStyle: GoogleFonts.poppins(
          fontSize: 14,
          color: Colors.grey, // Changed to grey
        ),
        contentPadding:
            const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: primaryGreen, width: 1),
          borderRadius: BorderRadius.circular(8),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: primaryGreen, width: 1.5),
          borderRadius: BorderRadius.circular(8),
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

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size; // Screen size for responsiveness

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Top bar
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: size.width * 0.04,
                vertical: size.height * 0.015,
              ),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Icon(Icons.arrow_back, color: primaryGreen),
                  ),
                  SizedBox(width: size.width * 0.03),
                  Expanded(
                    child: Text(
                      "Change Password",
                      style: GoogleFonts.sansita(
                        fontSize: size.width * 0.06,
                        color: primaryGreen,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  SizedBox(width: size.width * 0.08),
                ],
              ),
            ),

            SizedBox(height: size.height * 0.02),

            // Center Image (Bee in circle)
            Container(
              height: 160,
              width: 110,
              decoration: BoxDecoration(
                color: Color(0xFFBDFFAB),
                shape: BoxShape.circle,
              ),
              child: OverflowBox(
                maxHeight: 210,
                maxWidth: 220,
                alignment: Alignment.center,
                child: ClipOval(
                  child: Image.asset(
                    'assets/icon.png',
                    width: 130,
                    height: 100,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),

            SizedBox(height: size.height * 0.03),

            // Password fields
            Padding(
              padding: EdgeInsets.symmetric(horizontal: size.width * 0.05),
              child: Column(
                children: [
                  buildPasswordField("Old Password*", _obscureOld, () {
                    setState(() => _obscureOld = !_obscureOld);
                  }),
                  SizedBox(height: size.height * 0.015),
                  buildPasswordField("New Password*", _obscureNew, () {
                    setState(() => _obscureNew = !_obscureNew);
                  }),
                  SizedBox(height: size.height * 0.015),
                  buildPasswordField("Confirm New Password*", _obscureConfirm,
                      () {
                    setState(() => _obscureConfirm = !_obscureConfirm);
                  }),
                  SizedBox(height: size.height * 0.160),

                  // Change Password Button
                  Container(
                    width: double.infinity,
                    height: 50,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      gradient: const LinearGradient(
                        colors: [
                          Color(0xFF70D752),
                          Color(0xFF21A800),
                        ],
                      ),
                    ),
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.transparent,
                        shadowColor: Colors.transparent,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        "Change Password",
                        style: TextStyle(
                          fontSize: 19,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  )
                ],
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
