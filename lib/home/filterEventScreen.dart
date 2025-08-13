import 'package:flutter/material.dart';
import 'package:letz_go/home/categoriesScreen.dart';
import 'package:letz_go/home/eventDetailScreen.dart';
import 'package:letz_go/home/keepersScreen.dart';
import 'package:google_fonts/google_fonts.dart';

class FilterEventsScreen extends StatefulWidget {
  final List<String> selectedSubcategories;
  const FilterEventsScreen({Key? key, required this.selectedSubcategories}) : super(key: key);

  @override
  State<FilterEventsScreen> createState() => _FilterEventsScreenState();
}

class _FilterEventsScreenState extends State<FilterEventsScreen> {
  int _selectedIndex = 0, _selectedFilterIndex = 0;

  void _onItemTapped(int index) {
    if (index == _selectedIndex) return;
    setState(() => _selectedIndex = index);
    if (index == 2)
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => KeepersScreen()));
  }

  Widget _circleAvatar(String imagePath) => Container(
        padding: const EdgeInsets.all(1),
        decoration: const BoxDecoration(color: Color(0xFF21A800), shape: BoxShape.circle),
        child: CircleAvatar(backgroundImage: AssetImage(imagePath), radius: 20),
      );

  BottomNavigationBarItem _navBarItem(String asset, String label, int index) => BottomNavigationBarItem(
        icon: Column(
          children: [
            Image.asset(
              asset,
              height: 26,
              color: _selectedIndex == index ? Color(0xFF21A800) : Colors.black,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                color: _selectedIndex == index ? Color(0xFF21A800) : Colors.black,
              ),
            ),
          ],
        ),
        label: '',
      );

  bool isFavorite = false;

  void toggleFavorite() {
    setState(() {
      isFavorite = !isFavorite;
    });
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final subcat = widget.selectedSubcategories.isNotEmpty ? widget.selectedSubcategories.first : "Live Music";

    return Scaffold(
      body: SafeArea(
        child: RawScrollbar(
          thumbVisibility: true,
          radius: const Radius.circular(10),
          thickness: 6,
          minOverscrollLength: 10,
          thumbColor: const Color(0xFF21A800),
          child: SingleChildScrollView(
            padding: const EdgeInsets.only(bottom: 20),
            child: Column(
              children: [
                const SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _circleAvatar('assets/Ellipse11.png'),
                      Text('My Mixz', style: GoogleFonts.sansita(fontSize: size.width * 0.065, color: Color(0xFF21A800))),
                      Stack(children: [
                        const Icon(Icons.notifications_none, size: 28),
                        Positioned(
                          top: 0,
                          right: 0,
                          child: Container(
                            padding: const EdgeInsets.all(4),
                            decoration: const BoxDecoration(shape: BoxShape.circle, color: Colors.red),
                            child: const Text('5', style: TextStyle(color: Colors.white, fontSize: 10)),
                          ),
                        )
                      ])
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.only(left: 45),
                  child: Row(children: [
                    Column(children: [
                      CircleAvatar(
                        radius: 30,
                        backgroundColor: const Color(0xFF21A800),
                        child: ClipOval(
                          child: Image.asset('assets/icon.png', fit: BoxFit.cover, width: 50, height: 50),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text("Betty AI", style: GoogleFonts.sansita(fontSize: size.width * 0.045, color: Color(0xFF21A800)))
                    ]),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text("Look what I found \nfor you today!",
                          style: GoogleFonts.sansita(fontSize: size.width * 0.065, color: Colors.black)),
                    ),
                  ]),
                ),
                const SizedBox(height: 20),
                Container(
                  height: size.height * 0.19,
                  decoration: const BoxDecoration(
                    color: Color(0xFFBDFFAB),
                    borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 17),
                  child: Column(
                    children: [
                      SizedBox(height: 2,),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 25),
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(38),
                          bottomRight: Radius.circular(38),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const [
                          Image(image: AssetImage('assets/mappin.png')),
                          SizedBox(width: 4),
                          Flexible(child: Text("Nashville,Tennessee", style: TextStyle(fontSize: 16), overflow: TextOverflow.ellipsis)),
                          SizedBox(width: 10),
                          Icon(Icons.keyboard_arrow_down_outlined, size: 20)
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),
                    SizedBox(
                      height: 48,
                      child: Row(children: [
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
                                        hintStyle: TextStyle(fontSize: 17, color: Colors.grey),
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
                                  child: Icon(Icons.search, color: Colors.white, size: 25),
                                )
                              ],
                            ),
                          ),
                        ),
                      ]),
                    ),
                    const SizedBox(height: 14),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(children: [
                        Container(
                          width: 38,
                          height: 39,
                          decoration: BoxDecoration(color: Color(0xFF21A800), borderRadius: BorderRadius.circular(8)),
                          child: Center(
                            child: Image.asset('assets/nounfilter.png', width: 24, height: 24, color: Colors.white),
                          ),
                        ),
                        const SizedBox(width: 10),
                        _buildFilterChip("Music & NightLife", 0),
                        const SizedBox(width: 10),
                        _buildFilterChip("Date", 1),
                        const SizedBox(width: 10),
                        _buildFilterChip("Distance", 2),
                      ]),
                    ),
                  ]),
                ),
                Container(
                  color: Colors.white,
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 12),
                      Row(children: [
                        Flexible(
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            alignment: Alignment.centerLeft,
                            child: Text(
                              subcat,
                              style: GoogleFonts.sansita(
                                  fontSize: size.width * 0.05,
                                  color: Colors.green,
                                  fontWeight: FontWeight.bold),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Padding(
                          padding: const EdgeInsets.only(top: 12.0),
                          child: const Text("14 Events", style: TextStyle(fontSize: 14, color: Colors.black87)),
                        )
                      ]),
                      const SizedBox(height: 20),
                      const EventCard(
                          image: 'assets/Rectangle4.png',
                          category: "Live Music",
                          title: "Lorem Ipsum Text Dummy Event Title",
                          location: "Nashville",
                          date: "20 Aug",
                          time: "12:00"),
                      const SizedBox(height: 20),
                      const EventCard(
                          image: 'assets/Rectangle1.png',
                          category: "Live Music",
                          title: "Lorem Ipsum Text Dummy Event Title",
                          location: "Nashville",
                          date: "21 Aug",
                          time: "18:30"),
                      const EventCard(
                          image: 'assets/Rectangle5.png',
                          category: "Live Music",
                          title: "Lorem Ipsum Text Dummy Event Title",
                          location: "Nashville",
                          date: "21 Aug",
                          time: "18:30"),
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.black,
        onTap: _onItemTapped,
        type: BottomNavigationBarType.fixed,
        selectedFontSize: 12,
        unselectedFontSize: 12,
        items: [
          _navBarItem('assets/home.png', "My Mixz", 0),
          _navBarItem('assets/buzz.png', "The Buzz", 1),
          _navBarItem('assets/heart.png', "Keeperz", 2),
          _navBarItem('assets/nounhistory.png', "Flashbackz", 3),
          _navBarItem('assets/messagesquare.png', "Chat", 4),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label, int index) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedFilterIndex = index;
        });
        if (index != 0) {
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            backgroundColor: Colors.transparent,
            builder: (_) => CategoiresScreen(initialTabIndex: index),
          );
        }
      },
      child: Chip(
        backgroundColor: _selectedFilterIndex == index ? Color(0xFF21A800) : Colors.white,
        label: Row(children: [
          Text(label,
              style: GoogleFonts.poppins(
                  fontSize: 14,
                  color: _selectedFilterIndex == index ? Colors.white : Colors.black)),
          const SizedBox(width: 2),
          Icon(Icons.keyboard_arrow_down,
              size: 18, color: _selectedFilterIndex == index ? Colors.white : Colors.black),
        ]),
      ),
    );
  }
}

class EventCard extends StatefulWidget {
  final String image, category, title, location, date, time;
  const EventCard(
      {required this.image,
      required this.category,
      required this.title,
      required this.location,
      required this.date,
      required this.time});

  @override
  _EventCardState createState() => _EventCardState();
}

class _EventCardState extends State<EventCard> {
  bool isFavorite = false;
  @override
  Widget build(BuildContext context) {
    return 
    GestureDetector(
       onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) => EventDetailsScreen(),));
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
                      Icon(Icons.location_on, size: 16, color: Colors.grey),
                      SizedBox(width: 4),
                      Text(widget.location),
                      Spacer(),
                      Icon(Icons.calendar_today, size: 16, color: Colors.grey),
                      SizedBox(width: 4),
                      Text(widget.date),
                      SizedBox(width: 10),
                      Icon(Icons.access_time, size: 16, color: Colors.grey),
                      SizedBox(width: 4),
                      Text(widget.time)
                    ],
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}