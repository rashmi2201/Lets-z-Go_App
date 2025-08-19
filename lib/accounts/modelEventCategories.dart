import 'package:flutter/material.dart';
import 'package:letz_go/home/keepersScreen.dart';

class ManageEventCategories extends StatefulWidget {
  const ManageEventCategories({super.key});

  @override
  State<ManageEventCategories> createState() => _ManageEventCategoriesState();
}

class _ManageEventCategoriesState extends State<ManageEventCategories> {
  List<int> selectedEvent = [0, 1, 4, 9];
  int _selectedIndex = 0;

  final Color primaryGreen = const Color(0xFF21A800);

  List<String> eventList = [
    "Music & Nightlife",
    "Food & Drink",
    "Chill & Self-Care",
    "Arts & Culture",
    "Church & Faith-Based",
    "Local & Outdoorsy",
    "Markets & Makers",
    "Fun & Random",
    "Big Dealz",
    "Social & Shared",
  ];

  // Maps category names to asset image paths
  String getCategoryImage(String name) {
    final Map<String, String> categoryImages = {
      "Music & Nightlife": "assets/musicnightlife.png",
      "Food & Drink": "assets/food&drink.png",
      "Chill & Self-Care": "assets/chillselfcare.png",
      "Arts & Culture": "assets/Arts&Culture.png",
      "Church & Faith-Based": "assets/ChurchFaithbased.png",
      "Social & Shared": "assets/SocialShared.png",
    };

    return categoryImages[name] ?? "assets/default_category.png";
  }

  // Bottom nav bar navigation handler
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

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final gradient = const LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [Color(0xFF70D752), Color(0xFF21A800)],
    );

    final primaryTitleColor = const Color(0xFF21A800);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text(
          "Manage Event Categories",
          style: TextStyle(
            fontSize: size.width * 0.058,
            fontWeight: FontWeight.w400,
            color: primaryTitleColor,
          ),
        ),
        leading: Icon(Icons.arrow_back, color: primaryTitleColor, size: 32),
        elevation: 1,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(2),
          child: Container(
            color: const Color(0xFFBDFFAB),
            height: 1,
          ),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: GridView.builder(
                itemCount: selectedEvent.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 1,
                ),
                itemBuilder: (context, index) {
                  final categoryName = eventList[selectedEvent[index]];
                  return EventCard(
                    title: categoryName,
                    gradient: gradient,
                    image: getCategoryImage(categoryName),
                    isSelected: true,
                  );
                },
              ),
            ),
          ),
          // const SizedBox(height: 42),
          Container(
            margin: EdgeInsets.symmetric(horizontal: 16, vertical: 20),
            width: double.infinity,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xFF70D752),
                  Color(0xFF21A800),
                ],
              ),
              borderRadius: BorderRadius.circular(10),
            ),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.transparent,
                shadowColor: Colors.transparent,
                minimumSize: Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              onPressed: () {
                // Navigator.push(
                //     context,
                //     MaterialPageRoute(
                //       builder: (context) => MyMixzHome(),
                //     ));
              },
              child: Text(
                'Manage',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),

      // ✅ Custom Styled Bottom Navigation Bar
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

  Widget EventCard({
    required String title,
    required Gradient gradient,
    String image = "assets/music_nightlife.png",
    bool isSelected = false,
  }) {
    final Color primaryColor = const Color(0xFF21A800);

    return Container(
      height: 160,
      decoration: BoxDecoration(
        color: isSelected ? null : Colors.white,
        gradient: isSelected ? gradient : null,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: primaryColor, width: 1),
      ),
      padding: const EdgeInsets.all(12),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            image,
            fit: BoxFit.contain,
            height: 72,
            width: 72,
            color: !isSelected ? primaryColor : null,
          ),
          const SizedBox(height: 18),
          Text(
            title,
            softWrap: true,
            style: TextStyle(
              fontSize: 16,
              color: isSelected ? Colors.white : Colors.black,
              fontWeight: isSelected ? FontWeight.w500 : FontWeight.w400,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  // ✅ Helper for custom nav item
  Widget buildNavItem(String iconPath, String label, int index) {
    return Column(
      mainAxisSize: MainAxisSize.min,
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
    );
  }
}
