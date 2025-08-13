import 'package:flutter/material.dart';
import 'package:letz_go/accounts/myAccountScreen.dart';
import 'package:letz_go/home/categoriesScreen.dart';
import 'package:letz_go/home/eventDetailScreen.dart';
import 'package:letz_go/home/keepersScreen.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:letz_go/providers/favouriteProvider.dart';
import 'package:provider/provider.dart';

class MyMixzHome extends StatefulWidget {
  @override
  _MyMixzHomeState createState() => _MyMixzHomeState();
}

class _MyMixzHomeState extends State<MyMixzHome> {
  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    if (index == _selectedIndex) return;
    setState(() => _selectedIndex = index);
    if (index == 2) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => KeepersScreen()),
      );
    }
  }

  void _showFilterPopup(BuildContext context, int tabIndex) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => CategoiresScreen(initialTabIndex: tabIndex),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => FavoritesProvider(),
      child: Scaffold(
        backgroundColor: Colors.white,
        bottomNavigationBar: _buildBottomNavBar(),
        body: MyMixzHomee(showFilterPopup: _showFilterPopup),
      ),
    );
  }

  Widget _buildBottomNavBar() {
    final items = [
      {'icon': 'home.png', 'label': 'My Mixz'},
      {'icon': 'buzz.png', 'label': 'The Buzz'},
      {'icon': 'heart.png', 'label': 'Keeperz'},
      {'icon': 'nounhistory.png', 'label': 'Flashbackz'},
      {'icon': 'messagesquare.png', 'label': 'Chat'},
    ];
    return BottomNavigationBar(
      currentIndex: _selectedIndex,
      onTap: _onItemTapped,
      type: BottomNavigationBarType.fixed,
      backgroundColor: Colors.white,
      selectedItemColor: Color(0xFF21A800),
      unselectedItemColor: Colors.black,
      selectedFontSize: 12,
      unselectedFontSize: 12,
      items: items.map((item) {
        int index = items.indexOf(item);
        return BottomNavigationBarItem(
          icon: Column(
            children: [
              Image.asset('assets/${item['icon']}',
                  height: 26,
                  color: _selectedIndex == index
                      ? Color(0xFF21A800)
                      : Colors.black),
              SizedBox(height: 4),
              Text(item['label']!,
                  style: TextStyle(
                      fontSize: 12,
                      color: _selectedIndex == index
                          ? Color(0xFF21A800)
                          : Colors.black))
            ],
          ),
          label: '',
        );
      }).toList(),
    );
  }
}

class MyMixzHomee extends StatelessWidget {
  final Function(BuildContext, int) showFilterPopup;
  const MyMixzHomee({required this.showFilterPopup});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Column(
            children: [
              SizedBox(height: 16),
              _buildHeader(context),
              SizedBox(height: 20),
              _buildIntro(),
              SizedBox(height: 20),
              _buildSearchAndFilters(context),
              SizedBox(height: 20),
              EventCard(
                image: 'assets/Rectangle1.png',
                category: 'Music & Nightlife',
                title: 'Lorem Ipsum Text Dummy Event Title',
                location: 'Nashville',
                date: '20 Aug',
                time: '12:00',
                share: 'Share',
              ),
              SizedBox(height: 20),
              EventCard(
                image: 'assets/Rectangle2.png',
                category: 'Food & Drink',
                title: 'Lorem Ipsum Text Dummy Event Title',
                location: 'Nashville',
                date: '21 Aug',
                time: '18:30',
                share: 'Share',
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(context) => Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          GestureDetector(
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => MyAccountScreen(),));
            },
            child: CircleAvatar(
              backgroundColor: Color(0xFF21A800),
              radius: 21,
              child: CircleAvatar(
                backgroundImage: AssetImage('assets/Ellipse11.png'),
                radius: 20,
              ),
            ),
          ),
          Text('My Mixz',
              style:
                  GoogleFonts.sansita(fontSize: 26, color: Color(0xFF21A800))),
          Stack(
            children: [
              Icon(Icons.notifications_none, size: 28),
              Positioned(
                top: 0,
                right: 0,
                child: Container(
                  padding: EdgeInsets.all(4),
                  decoration:
                      BoxDecoration(color: Colors.red, shape: BoxShape.circle),
                  child: Text('5',
                      style: TextStyle(fontSize: 10, color: Colors.white)),
                ),
              )
            ],
          )
        ],
      );

  Widget _buildIntro() => Padding(
        padding: const EdgeInsets.only(left: 45),
        child: Row(
          children: [
            Column(
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundColor: Color(0xFF21A800),
                  child: ClipOval(
                    child: Image.asset('assets/icon.png',
                        fit: BoxFit.cover, width: 50, height: 50),
                  ),
                ),
                SizedBox(height: 4),
                Text('Betty AI',
                    style: GoogleFonts.sansita(
                        fontSize: 17, color: Color(0xFF21A800))),
              ],
            ),
            SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Look what I found \nfor you today!',
                      style: GoogleFonts.sansita(fontSize: 24)),
                ],
              ),
            )
          ],
        ),
      );

  Widget _buildSearchAndFilters(BuildContext context) => Container(
        decoration: BoxDecoration(
          color: Color(0xFFD8FAD4),
          borderRadius: BorderRadius.vertical(top: Radius.circular(15)),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.symmetric(vertical: 8, horizontal: 12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(38),
                  bottomRight: Radius.circular(36),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Image(image: AssetImage('assets/mappin.png')),
                  SizedBox(width: 4),
                  Text('Nashville,Tennessee', style: TextStyle(fontSize: 15)),
                  SizedBox(width: 20),
                  Icon(Icons.keyboard_arrow_down_outlined, size: 20)
                ],
              ),
            ),
            SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: Container(
                    height: 50,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Color(0xFF21A800)),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: TextField(
                              decoration: InputDecoration(
                                hintText: "Search here",
                                hintStyle:
                                    TextStyle(fontSize: 17, color: Colors.grey),
                                border: InputBorder.none,
                              ),
                            ),
                          ),
                        ),
                        Container(
                          width: 55,
                          height: 50,
                          decoration: BoxDecoration(
                            color: Color(0xFF21A800),
                            borderRadius: BorderRadius.only(
                              topRight: Radius.circular(10),
                              bottomRight: Radius.circular(10),
                            ),
                          ),
                          child:
                              Icon(Icons.search, color: Colors.white, size: 25),
                        )
                      ],
                    ),
                  ),
                )
              ],
            ),
            SizedBox(height: 14),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                  onTap: () => showFilterPopup(context, 0),
                  child: Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                        color: Color(0xFF21A800),
                        borderRadius: BorderRadius.circular(8)),
                    child: Center(
                      child: Image.asset('assets/nounfilter.png',
                          width: 24,
                          height: 24,
                          fit: BoxFit.contain,
                          color: Colors.white),
                    ),
                  ),
                ),
                SizedBox(
                    width: 120, child: _filterChip(context, 'Categories', 0)),
                SizedBox(width: 80, child: _filterChip(context, 'Date', 1)),
                SizedBox(width: 100, child: _filterChip(context, 'Distance', 2)),
              ],
            ),
          ],
        ),
      );

  Widget _filterChip(BuildContext context, String label, int tabIndex) =>
      FilterChip(
        label: Text(label,
            style: GoogleFonts.poppins(fontSize: 12),
            overflow: TextOverflow.ellipsis),
        onSelected: (_) => showFilterPopup(context, tabIndex),
        backgroundColor: Colors.white,
      );
}

// EventCard class
class EventCard extends StatefulWidget {
  final String image, category, title, location, date, time, share;
  const EventCard(
      {required this.image,
      required this.category,
      required this.title,
      required this.location,
      required this.date,
      required this.time,
      required this.share});

  @override
  _EventCardState createState() => _EventCardState();
}

class _EventCardState extends State<EventCard> {
  bool isFavorite = false;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(context,
            MaterialPageRoute(builder: (context) => EventDetailsScreen()));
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
            Stack(
              clipBehavior: Clip.none,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
                  child: Image.asset(widget.image,
                      height: 180, width: double.infinity, fit: BoxFit.cover),
                ),
                Positioned(
                  top: -25,
                  right: 15,
                  child: GestureDetector(
                    onTap: () => setState(() => isFavorite = !isFavorite),
                    child: Container(
                      height: 60,
                      padding: EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        isFavorite ? Icons.favorite : Icons.favorite_border,
                        color: Colors.green,
                        size: 22,
                      ),
                    ),
                  ),
                ),
                Positioned(
                  top: 10,
                  left: 10,
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: Color(0xFFBDFFAB),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(widget.category,
                        style: TextStyle(color: Colors.black, fontSize: 12)),
                  ),
                )
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(widget.title,
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.location_on_outlined,
                          size: 20, color: Colors.black),
                      Text(widget.location),
                      SizedBox(width: 8),
                      const Icon(Icons.calendar_today_outlined,
                          size: 16, color: Colors.black),
                      Text(widget.date),
                      SizedBox(width: 8),
                      const Icon(Icons.access_time,
                          size: 16, color: Colors.black),
                      Text(widget.time),
                      SizedBox(width: 8),
                      const Icon(Icons.share_outlined,
                          size: 16, color: Colors.black),
                      Text(widget.share),
                    ],
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
