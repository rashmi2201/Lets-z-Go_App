import 'package:flutter/material.dart';
import 'package:letz_go/home/filterEventScreen.dart';
import 'package:google_fonts/google_fonts.dart';

class CategoiresScreen extends StatefulWidget {
  final int initialTabIndex;

  CategoiresScreen({this.initialTabIndex = 0});

  @override
  _CategoiresScreenState createState() => _CategoiresScreenState();
}

class _CategoiresScreenState extends State<CategoiresScreen> {
  late int selectedTab;
  DateTime? startDate;
  DateTime? endDate;

  double sliderDistance = 0;
  final Map<String, bool> distanceOptions = {
    "< 5 Miles": false,
    "< 10 Miles": false,
    "< 15 Miles": false,
    "< 25 Miles": false,
    "< 50 Miles": false,
  };

  Map<String, bool> selectedDateFilters = {
    "Today": false,
    "Tomorrow": false,
    "This Week": false,
    "Next Week": false,
    "This Month": false,
  };

  final List<String> tabs = ["Categories", "Date", "Distance"];
  final List<String> filters = [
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

  final Map<String, List<String>> subCategories = {
    "Music & Nightlife": [
      "Live Music",
      "Bars & Lounges",
      "Club Events ",
      "Open Mic / Karaoke",
      "Comedy",
      "Silent Discos ",
      "Rooftop Vibes"
    ],
    "Food & Drink": [
      "Food Festivals ",
      "Happy Hour ",
      "Brunch Plans ",
      "Wine & Whiskey Tastings ",
      "Food Truck Rallies ",
      "Date Night Spots "
    ],
    "Chill & Self-Care": [
      "Yoga in the Park ",
      "Spa Pop-Ups ",
      "Wellness Workshops ",
      "Sound Baths ",
      "Book Clubs ",
      "Candlelight Concerts ",
      "Shape "
    ],
    "Arts & Culture": [
      "Gallery Openings ",
      "Street Art Tours ",
      "Poetry Slams ",
      "Local Theater ",
      "Museum Nights ",
      "Cultural Festivals "
    ],
    "Church & Faith-Based": [
      "Sunday Services Traditional, contemporary, and non-denominational options.",
      "Midweek Gatherings Bible studies, small groups, or worship nights. ",
      "Youth & College Nights High-energy gatherings for teens, young adults, and college ministries.",
      "Women's Ministry Events Conferences, brunches, prayer groups, or book circles. ",
      "Men's Fellowship Breakfast meetups, prayer huddles, and mentorship nights. ",
      "Faith + Fitness Walks, hikes, or workouts with a devotional twist. ",
      "Christian Concerts & Worship Nights From big-name Christian artists to local praise events. ",
      "Volunteer & Outreach Serve days, mission meetups, food drives, or prayer walks. ",
      "Family-Friendly Church Events VBS, movie nights, trunk-or-treats, fall festivals, etc. ",
      "Interfaith & Community Unity Events Bringing people together across different faiths for shared causes.",
    ],
    "Local & Outdoorsy": [
      "Farmers Markets",
      "Hiking Meetups",
      "Dog-Friendly Hangouts",
      "Bike RidesSunset Spots",
      "Picnic Pop-Ups"
    ],
    "Markets & Makers": [
      "Pop-Up Shops",
      "Vintage Markets",
      "Craft Fairs",
      "Sneaker Drops",
      "Record Swaps",
      "Maker Events"
    ],
    "Fun & Random": [
      "Trivia Nights",
      "Board Game Cafes",
      "Escape Rooms",
      "Paint & Sip",
      "Roller Discos",
      "Drag Bingo"
    ],
    "Big Dealz": [
      "Concerts & Tours",
      "Festivals",
      "Pro Sports Games",
      "Conventions",
      "Holiday Events",
      "Firework Nights",
      "Shape"
    ],
    "Social & Shared": [
      "Speed Friending",
      "Singles Mixers ",
      "Coworking Meetups ",
      "Group Workouts",
      "Creative Collabs",
      "LGBTQ+ Hangouts"
    ],
  };

  Set<String> expandedFilters = {};
  Map<String, bool> selectedMainFilters = {};
  Map<String, bool> selectedSubFilters = {};

  void _clearAll() {
    setState(() {
      selectedMainFilters.updateAll((key, _) => false);
      selectedSubFilters.updateAll((key, _) => false);
      selectedDateFilters.updateAll((key, _) => false);
      startDate = null;
      endDate = null;
      sliderDistance = 0;
      distanceOptions.updateAll((key, value) => false);
      expandedFilters.clear();
    });
  }

  void _toggleExpansion(String filter) {
    if (subCategories.containsKey(filter)) {
      setState(() {
        if (expandedFilters.contains(filter)) {
          expandedFilters.remove(filter);
        } else {
          expandedFilters.add(filter);
        }
      });
    }
  }

  Future<void> _selectDate(bool isStart) async {
    DateTime now = DateTime.now();
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: DateTime(now.year - 5),
      lastDate: DateTime(now.year + 5),
    );
    if (picked != null) {
      setState(() {
        if (isStart) {
          startDate = picked;
        } else {
          endDate = picked;
        }
      });
    }
  }

  @override
  void initState() {
    super.initState();
    selectedTab = widget.initialTabIndex;
    for (var filter in filters) {
      selectedMainFilters[filter] = false;
      if (subCategories.containsKey(filter)) {
        for (var sub in subCategories[filter]!) {
          selectedSubFilters[sub] = false;
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      maxChildSize: 0.85,
      minChildSize: 0.5,
      initialChildSize: 0.75,
      builder: (_, controller) {
        return Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
          ),
          child: Column(
            children: [
              Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: 20, horizontal: 17),
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    // Row with "All filters" and "Clear all"
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 17),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "All filters",
                            style: GoogleFonts.sansita(
                              fontSize: 23,
                              color: Colors.black,
                            ),
                          ),
                          GestureDetector(
                            onTap: _clearAll,
                            child: Padding(
                              padding: const EdgeInsets.only(
                                  top: 6.0, right: 22),
                              child: Text(
                                "Clear all",
                                style: GoogleFonts.poppins(
                                  fontSize: 16,
                                  color: Color(0xFF21A800),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Close Button 
                    Positioned(
                      top: -10, 
                      right: 0, 
                      child: InkWell(
                        onTap: () => Navigator.pop(context),
                        child: const CircleAvatar(
                          radius: 15,
                          backgroundColor: Colors.white,
                          child: Icon(
                            Icons.close,
                            size: 20,
                            color: Colors.black,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 10),
                  decoration: BoxDecoration(
                    border: Border.all(color: const Color(0xFF21A800)),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 100,
                        decoration: const BoxDecoration(
                          color: Color(0xFFCCF5B2),
                          borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(4),
                              bottomLeft: Radius.circular(4)),
                        ),
                        child: ListView.builder(
                          itemCount: tabs.length,
                          itemBuilder: (_, i) {
                            bool isSelected = selectedTab == i;
                            return InkWell(
                              onTap: () => setState(() => selectedTab = i),
                              child: Container(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 14),
                                color: isSelected
                                    ? const Color(0xFF21A800)
                                    : Colors.transparent,
                                child: Center(
                                  child: Text(
                                    tabs[i],
                                    style: TextStyle(
                                      color: isSelected
                                          ? Colors.white
                                          : Colors.black,
                                      fontWeight: isSelected
                                          ? FontWeight.bold
                                          : FontWeight.normal,
                                    ),
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                      Expanded(
                        child: RawScrollbar(
                          controller: controller,
                          thumbVisibility: true,
                          radius: Radius.circular(30),
                          thumbColor: Color(0xFF21A800), 
                          child: selectedTab == 1
                              ? SingleChildScrollView(
                                  controller: controller,
                                  padding: const EdgeInsets.all(12),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      ...selectedDateFilters.keys.map((label) =>
                                          CheckboxListTile(
                                            value: selectedDateFilters[label],
                                            onChanged: (val) {
                                              setState(() {
                                                selectedDateFilters[label] =
                                                    val ?? false;
                                              });
                                            },
                                            title: Text(label),
                                            activeColor:
                                                const Color(0xFF21A800),
                                            controlAffinity:
                                                ListTileControlAffinity.leading,
                                          )),
                                      const SizedBox(height: 12),
                                      const Text("Select Date"),
                                      const SizedBox(height: 8),
                                      GestureDetector(
                                        onTap: () => _selectDate(true),
                                        child: AbsorbPointer(
                                          child: TextFormField(
                                            decoration: const InputDecoration(
                                              hintText: "Start Date",
                                              suffixIcon:
                                                  Icon(Icons.calendar_today),
                                              border: OutlineInputBorder(),
                                            ),
                                            controller: TextEditingController(
                                              text: startDate == null
                                                  ? ''
                                                  : "${startDate!.month}/${startDate!.day}/${startDate!.year}",
                                            ),
                                          ),
                                        ),
                                      ),
                                      const SizedBox(height: 10),
                                      GestureDetector(
                                        onTap: () => _selectDate(false),
                                        child: AbsorbPointer(
                                          child: TextFormField(
                                            decoration: const InputDecoration(
                                              hintText: "End Date",
                                              suffixIcon:
                                                  Icon(Icons.calendar_today),
                                              border: OutlineInputBorder(),
                                            ),
                                            controller: TextEditingController(
                                              text: endDate == null
                                                  ? ''
                                                  : "${endDate!.month}/${endDate!.day}/${endDate!.year}",
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                )
                              : selectedTab == 2
                                  ? SingleChildScrollView(
                                      controller: controller,
                                      padding: const EdgeInsets.all(20),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          ...distanceOptions.keys.map((option) {
                                            return Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      vertical: 4),
                                              child: Row(
                                                children: [
                                                  Checkbox(
                                                    value:
                                                        distanceOptions[option],
                                                    onChanged: (val) {
                                                      setState(() {
                                                        distanceOptions[
                                                            option] = val!;
                                                      });
                                                    },
                                                    shape:
                                                        RoundedRectangleBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              4),
                                                    ),
                                                    activeColor:
                                                        const Color(0xFF21A800),
                                                    side: const BorderSide(
                                                        color:
                                                            Color(0xFF21A800),
                                                        width: 1.5),
                                                  ),
                                                  Text(option,
                                                      style: const TextStyle(
                                                          fontSize: 16,
                                                          color: Colors.black)),
                                                ],
                                              ),
                                            );
                                          }),
                                          const SizedBox(height: 20),
                                          const Text("Set Distance",
                                              style: TextStyle(
                                                  fontSize: 16,
                                                  color: Colors.black)),
                                          const SizedBox(height: 8),
                                          Row(
                                            children: [
                                              Expanded(
                                                child: Slider(
                                                  value: sliderDistance,
                                                  min: 0,
                                                  max: 50,
                                                  divisions: 50,
                                                  activeColor:
                                                      const Color(0xFF21A800),
                                                  inactiveColor:
                                                      Colors.green.shade100,
                                                  onChanged: (val) {
                                                    setState(() {
                                                      sliderDistance = val;
                                                    });
                                                  },
                                                ),
                                              ),
                                              Text(
                                                "${sliderDistance.toInt()} Miles",
                                                style: const TextStyle(
                                                  fontWeight: FontWeight.bold,
                                                  color: Color(0xFF21A800),
                                                ),
                                              )
                                            ],
                                          ),
                                        ],
                                      ),
                                    )
                                  : ListView.builder(
                                      controller: controller,
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 12, vertical: 10),
                                      itemCount: filters.length,
                                      itemBuilder: (_, i) {
                                        String filter = filters[i];
                                        bool hasSub =
                                            subCategories.containsKey(filter);
                                        bool isExpanded =
                                            expandedFilters.contains(filter);
                                        return Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            CheckboxListTile(
                                              contentPadding: EdgeInsets.zero,
                                              title: Text(filter),
                                              value:
                                                  selectedMainFilters[filter] ??
                                                      false,
                                              onChanged: (val) {
                                                setState(() {
                                                  selectedMainFilters[filter] =
                                                      val ?? false;
                                                  if (hasSub)
                                                    _toggleExpansion(filter);
                                                });
                                              },
                                              activeColor:
                                                  const Color(0xFF21A800),
                                              controlAffinity:
                                                  ListTileControlAffinity
                                                      .leading,
                                            ),
                                            if (hasSub && isExpanded)
                                              Padding(
                                                padding: const EdgeInsets.only(
                                                    left: 32),
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: subCategories[
                                                          filter]!
                                                      .map((sub) =>
                                                          CheckboxListTile(
                                                            contentPadding:
                                                                EdgeInsets.zero,
                                                            title: Text(sub),
                                                            value:
                                                                selectedSubFilters[
                                                                        sub] ??
                                                                    false,
                                                            onChanged: (val) {
                                                              setState(() {
                                                                selectedSubFilters[
                                                                        sub] =
                                                                    val ??
                                                                        false;
                                                              });
                                                            },
                                                            activeColor:
                                                                const Color(
                                                                    0xFF21A800),
                                                            controlAffinity:
                                                                ListTileControlAffinity
                                                                    .leading,
                                                          ))
                                                      .toList(),
                                                ),
                                              )
                                          ],
                                        );
                                      },
                                    ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
              GestureDetector(
                onTap: () {
                  final selectedSubs = selectedSubFilters.entries
                      .where((entry) => entry.value)
                      .map((entry) => entry.key)
                      .toList();

                  if (selectedSubs.isNotEmpty) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => FilterEventsScreen(
                          selectedSubcategories: selectedSubs,
                        ),
                      ),
                    );
                  } else {
                    Navigator.pop(
                        context); 
                  }
                },
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 20),
                  height: 50,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Color(0xFF70D752),
                        Color(0xFF21A800),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(11),
                  ),
                  alignment: Alignment.center,
                  child: const Text(
                    "Apply",
                    style: TextStyle(color: Colors.white, fontSize: 18),
                  ),
                ),
              ),
              const SizedBox(height: 10),
            ],
          ),
        );
      },
    );
  }
}
