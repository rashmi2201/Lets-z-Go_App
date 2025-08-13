import 'package:flutter/material.dart';
import 'package:letz_go/home/categoriesScreen.dart';
import 'package:letz_go/home/eventDetailScreen.dart';
import 'package:google_fonts/google_fonts.dart';
import 'myMixzHomeScreen.dart';

class KeepersScreen extends StatefulWidget {
  const KeepersScreen({super.key});

  @override
  State<KeepersScreen> createState() => _KeepersScreenState();
}

class _KeepersScreenState extends State<KeepersScreen> {
  int _selectedIndex = 2;
  final ScrollController _scrollController = ScrollController();

  void _onItemTapped(int index) {
    if (index == _selectedIndex) return;
    setState(() {
      _selectedIndex = index;
    });

    if (index == 0) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => MyMixzHome()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: const Color(0xFFA9F786),
      bottomNavigationBar: Container(
        padding: EdgeInsets.symmetric(vertical: height * 0.01),
        decoration: const BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 6,
              offset: Offset(0, -1),
            ),
          ],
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
            _bottomItem('assets/home.png', 'My Mixz', 0, width),
            _bottomItem('assets/buzz.png', 'The Buzz', 1, width),
            _bottomItem('assets/heart.png', 'Keeperz', 2, width),
            _bottomItem('assets/nounhistory.png', 'Flashbackz', 3, width),
            _bottomItem('assets/messagesquare.png', 'Chat', 4, width),
          ],
        ),
      ),
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(height * 0.05),
        child: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          automaticallyImplyLeading: false,
          flexibleSpace: SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: width * 0.04),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(1),
                    decoration: const BoxDecoration(
                      color: Color(0xFF21A800),
                      shape: BoxShape.circle,
                    ),
                    child: const CircleAvatar(
                      backgroundImage: AssetImage('assets/Ellipse11.png'),
                      radius: 20,
                    ),
                  ),
                  SizedBox(width: width * 0.25),
                  Text(
                    'Keeperz',
                    style: GoogleFonts.sansita(
                      fontSize: width * 0.065,
                      color: const Color(0xFF21A800),
                    ),
                  ),
                  const Spacer(),
                  GestureDetector(
                    onTap: () {
                      showModalBottomSheet(
                        context: context,
                        isScrollControlled: true,
                        backgroundColor: Colors.transparent,
                        builder: (context) => FractionallySizedBox(
                          heightFactor: 0.9, // Adjust height as needed
                          child: ClipRRect(
                            borderRadius: const BorderRadius.vertical(
                                top: Radius.circular(20)),
                            child: CategoiresScreen(),
                          ),
                        ),
                      );
                    },
                    child: Container(
                      padding: EdgeInsets.all(width * 0.025),
                      decoration: BoxDecoration(
                        color: const Color(0xFF21A800),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Image.asset(
                        'assets/nounfilter.png',
                        width: width * 0.06,
                        height: width * 0.045,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      body: Container(
        color: Colors.white,
        padding: EdgeInsets.symmetric(
          horizontal: width * 0.017,
          vertical: height * 0.03,
        ),
        child: RawScrollbar(
          controller: _scrollController,
          thumbColor: const Color(0xFF21A800),
          radius: const Radius.circular(10),
          thickness: 5,
          trackVisibility: true,
          thumbVisibility: true,
          child: SingleChildScrollView(
            controller: _scrollController,
            child: Column(
              children: const [
                SizedBox(
                  height: 20,
                ),
                EventCard(
                  image: 'assets/Rectangle1.png',
                  category: "Music & Nightlife",
                  title: "Lorem Ipsum Text Dummy Event Title",
                  location: "Nashville",
                  date: "20 Aug",
                  time: "12:00",
                  share: "Share",
                ),
                SizedBox(height: 20),
                EventCard(
                  image: 'assets/Rectangle2.png',
                  category: "Food & Drink",
                  title: "Lorem Ipsum Text Dummy Event Title",
                  location: "Nashville",
                  date: "21 Aug",
                  time: "18:30",
                  share: "Share",
                ),
                SizedBox(height: 20),
                EventCard(
                  image: 'assets/Rectangle6.png',
                  category: "Arts & Culture",
                  title: "Lorem Ipsum Text Dummy Event Title",
                  location: "Nashville",
                  date: "22 Aug",
                  time: "15:45",
                  share: "Share",
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  BottomNavigationBarItem _bottomItem(
      String iconPath, String label, int index, double width) {
    return BottomNavigationBarItem(
      icon: GestureDetector(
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
      ),
      label: '',
    );
  }
}

// EVENT CARD with TOGGLE FAVORITE
class EventCard extends StatefulWidget {
  final String image, category, title, location, date, time, share;

  const EventCard({
    super.key,
    required this.image,
    required this.category,
    required this.title,
    required this.location,
    required this.date,
    required this.time,
    required this.share,
  });

  @override
  State<EventCard> createState() => _EventCardState();
}

class _EventCardState extends State<EventCard> {
  bool isFavorite = true;

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        GestureDetector(
          onTap: () {
            Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => EventDetailsScreen(),
                ));
          },
          child: Container(
            height: 270,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 6)],
            ),
            child: Column(
              children: [
                ClipRRect(
                  borderRadius:
                      const BorderRadius.vertical(top: Radius.circular(16)),
                  child: Image.asset(
                    widget.image,
                    height: 180,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.title,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          const Icon(Icons.location_on_outlined,
                              size: 20, color: Colors.black),
                          Text(widget.location),
                          SizedBox(
                            width: 6,
                          ),
                          const Icon(Icons.calendar_today_outlined,
                              size: 16, color: Colors.black),
                          Text(widget.date),
                          SizedBox(
                            width: 6,
                          ),
                          const Icon(Icons.access_time,
                              size: 16, color: Colors.black),
                          Text(widget.time),
                          SizedBox(
                            width: 6,
                          ),
                          const Icon(Icons.share_outlined,
                              size: 16, color: Colors.black),
                          Text(widget.share),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        Positioned(
          top: -20,
          right: 16,
          child: GestureDetector(
            onTap: () {
              setState(() {
                isFavorite = !isFavorite;
              });
            },
            child: Container(
              height: 40,
              width: 30,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 4,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: Icon(
                isFavorite ? Icons.favorite : Icons.favorite_border,
                color: Colors.green,
                size: 20,
              ),
            ),
          ),
        ),
        Positioned(
          top: 12,
          left: 12,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: const Color(0xFFBDFFAB),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              widget.category,
              style: const TextStyle(color: Colors.black, fontSize: 12),
            ),
          ),
        ),
      ],
    );
  }
}
