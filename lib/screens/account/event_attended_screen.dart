import 'package:flutter/material.dart';

class EventAttendedScreen extends StatefulWidget {
  const EventAttendedScreen({super.key});

  @override
  State<EventAttendedScreen> createState() => _EventAttendedScreenState();
}

class _EventAttendedScreenState extends State<EventAttendedScreen> {
  Color primaryColor = const Color(0xFF21A800);
  final gradient = const LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFF70D752), Color(0xFF21A800)],
  );
  final Color borderColor = const Color(0xFF6CD551);
  final Color filterSelectedColor = const Color(0xFFE6FFDF);

  Widget buildEventCard({
    required String tag,
    required String image,
    required String title,
    required String location,
    required String date,
    required String time,
    required String eventDateTime,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  eventDateTime,
                  style: TextStyle(
                      color: primaryColor,
                      fontWeight: FontWeight.bold,
                      fontSize: 16),
                ),
                Container(
                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(20),color: primaryColor,),
                  
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 5),
                    child: Text("Completed",style: TextStyle(color: Colors.white,fontSize: 10,fontWeight: FontWeight.w500),),
                  ),
                )
              ],
            ),
          ),
          const SizedBox(height: 6),
          // Image with tag
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  image,
                  height: 160,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
              Positioned(
                top: 12,
                left: 12,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Color(0xFFBDFFAB),
                    borderRadius: BorderRadius.circular(2),
                  ),
                  child: Text(
                    tag,
                    style: TextStyle(
                        color: Colors.black,
                        fontSize: 12,
                        fontWeight: FontWeight.w500),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),

          // Event Date & Time (inside card)
          

          // Title
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Text(
              title,
              style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                  color: Colors.black),
            ),
          ),
          const SizedBox(height: 6),

          // Info row
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Image.asset("assets/map-pin.png", height: 18, width: 18),
                const SizedBox(width: 6),
                Text(location, style: const TextStyle(fontSize: 12)),

                const SizedBox(width: 12),
                Image.asset("assets/calendar.png", height: 18, width: 18),
                const SizedBox(width: 6),
                Text(date, style: const TextStyle(fontSize: 12)),

                const SizedBox(width: 12),
                Image.asset("assets/clock.png", height: 18, width: 18),
                const SizedBox(width: 6),
                Text(time, style: const TextStyle(fontSize: 12)),

                const SizedBox(width: 12),
                Image.asset("assets/share-2.png", height: 18, width: 18),
                const SizedBox(width: 6),
                Text("share", style: const TextStyle(fontSize: 12)),
              ],
            ),
          ),
          const SizedBox(height: 12),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        title: Text(
          "Event Attended",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: primaryColor,
          ),
        ),
        leading: Icon(Icons.arrow_back, color: primaryColor, size: 28),
        elevation: 1,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(2),
          child: Container(
            color: const Color(0xFFBDFFAB),
            height: 1,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            buildEventCard(
              tag: "Live Music",
              image:
                  "https://images.unsplash.com/photo-1507874457470-272b3c8d8ee2",
              title: "Lorem Ipsum Text Dummy Event Title",
              location: "Nashville",
              date: "20 Aug",
              time: "12:00",
              eventDateTime: "Today 24/07/2025 | 12:00",
            ),
            buildEventCard(
              tag: "Food & Drink",
              image:
                  "https://images.unsplash.com/photo-1504674900247-0877df9cc836",
              title: "Lorem Ipsum Text Dummy Event Title",
              location: "Nashville",
              date: "20 Aug",
              time: "12:00",
              eventDateTime: "27/07/2025 | 16:00",
            ),
          ],
        ),
      ),
    );
  }
}
