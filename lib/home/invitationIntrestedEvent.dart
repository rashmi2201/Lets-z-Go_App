import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:letz_go/home/inviteEventDetails.dart';
import 'package:letz_go/home/invitationScreen.dart';
import 'package:letz_go/home/invitationWannaGoEvent.dart';
import 'package:letz_go/home/keepersScreen.dart';

class InvitationInterestedEventScreen extends StatefulWidget {
  final int initialTab;

  const InvitationInterestedEventScreen({super.key, this.initialTab = 0});

  @override
  State<InvitationInterestedEventScreen> createState() =>
      _InvitationInterestedEventScreenState();
}

class _InvitationInterestedEventScreenState
    extends State<InvitationInterestedEventScreen> {
  int _selectedIndex = 0;
  late int _activeTabIndex;

  @override
  void initState() {
    super.initState();
    _activeTabIndex = widget.initialTab;
  }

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

  Widget buildCategoryTabs() {
    List<String> tabs = ['Invites', 'Not Sure', 'Let’z Go!'];
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.green),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: List.generate(tabs.length, (index) {
          final isSelected = _activeTabIndex == index;
          return Expanded(
            child: GestureDetector(
              onTap: () {
                if (index == _activeTabIndex) return;

                setState(() => _activeTabIndex = index);

                if (index == 0) {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                        builder: (_) => const InvitationScreen(initialTab: 0)),
                  );
                } else if (index == 1) {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                        builder: (_) =>
                            const InvitationInterestedEventScreen(initialTab: 1)),
                  );
                } else if (index == 2) {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                        builder: (_) =>
                            const InvitationWannaGoEventScreen(initialTab: 2)),
                  );
                }
              },
              child: Container(
                height: 40,
                decoration: BoxDecoration(
                  color:
                      isSelected ? const Color(0xFF21A800) : Colors.transparent,
                  borderRadius: BorderRadius.circular(6),
                ),
                alignment: Alignment.center,
                child: Text(
                  tabs[index],
                  style: GoogleFonts.poppins(
                    color: isSelected ? Colors.white : Colors.black,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget buildEventCard({
    required String tag,
    required String image,
    required String inviter,
    required String eventTitle,
    required String dateInfo,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                dateInfo,
                style: GoogleFonts.sansita(
                  color: Colors.green,
                  fontWeight: FontWeight.w500,
                  fontSize: 15,
                ),
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: Colors.yellow[700],
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Text(
                  "Not Sure",
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            "$inviter Invited You To Event",
            style:
                GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Stack(
              children: [
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => InviteEventDetailsScreen(),
                      ),
                    );
                  },
                  child: SizedBox(
                    height: 170,
                    child: Image.asset(image, fit: BoxFit.cover),
                  ),
                ),
                Positioned(
                  top: 8,
                  left: 8,
                  child: Container(
                    height: 30,
                    width: 100,
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: const Color(0xFFBDFFAB),
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: Center(
                      child: Text(
                        tag,
                        style: GoogleFonts.poppins(
                          color: Colors.black87,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Text(
            eventTitle,
            style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              const Icon(Icons.location_on, size: 18),
              const SizedBox(width: 4),
              Text("Nashville", style: GoogleFonts.poppins(fontSize: 13)),
              const SizedBox(width: 12),
              const Icon(Icons.calendar_today, size: 16),
              const SizedBox(width: 4),
              Text("20 Aug", style: GoogleFonts.poppins(fontSize: 13)),
              const SizedBox(width: 12),
              const Icon(Icons.access_time, size: 16),
              const SizedBox(width: 4),
              Text("12:00", style: GoogleFonts.poppins(fontSize: 13)),
              const SizedBox(width: 8),
              const Icon(Icons.share, size: 16),
              const SizedBox(width: 4),
              Text("Share", style: GoogleFonts.poppins(fontSize: 13)),
            ],
          )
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
            'Invitations',
            style: GoogleFonts.sansita(
              fontSize: 28,
              color: const Color(0xFF21A800),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFBDFFAB),
      body: SafeArea(
        child: RawScrollbar(
          thumbVisibility: true,
          thickness: 4,
          radius: const Radius.circular(8),
          thumbColor: Colors.green,
          child: SingleChildScrollView(
            child: Column(
              children: [
                _buildAppBar(),
                const SizedBox(height: 4),
                Container(
                  padding: const EdgeInsets.all(3),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 8,
                        spreadRadius: 1,
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      buildCategoryTabs(),
                      buildEventCard(
                        tag: "Live Music",
                        image: "assets/Rectangle3.png",
                        inviter: "Emma Stone",
                        eventTitle: "Lorem Ipsum Text Dummy Event Title",
                        dateInfo: "Today 24/07/2025 | 12:00",
                      ),
                      buildEventCard(
                        tag: "Food & Drink",
                        image: "assets/Rectangle2.png",
                        inviter: "Dion Johnson",
                        eventTitle: "Lorem Ipsum Text Dummy Event Title",
                        dateInfo: "3 Days Ago | 21/07/2025 | 12:00",
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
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
    );
  }
}
