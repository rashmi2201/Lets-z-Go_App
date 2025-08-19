import 'package:flutter/material.dart';
import 'package:letz_go/accounts/myAccountScreen.dart';
import 'package:letz_go/home/categoriesScreen.dart';
import 'package:letz_go/home/eventDetailScreen.dart';
import 'package:letz_go/home/keepersScreen.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:letz_go/model/events_model.dart';
import 'package:letz_go/providers/favouriteProvider.dart';
import 'package:letz_go/screens/home_screen/home_screen_mixz_view_model.dart';
import 'package:letz_go/widget/custom_format_date.dart';
import 'package:letz_go/widget/custom_format_time.dart';
import 'package:provider/provider.dart';

class MyMixzHome extends StatefulWidget {
  @override
  _MyMixzHomeState createState() => _MyMixzHomeState();
}

class _MyMixzHomeState extends State<MyMixzHome> {
  HomeScreenMixzViewModel? mViewModel;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      mViewModel = Provider.of<HomeScreenMixzViewModel>(context, listen: false);
      mViewModel?.init(context);
    });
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
    mViewModel = Provider.of<HomeScreenMixzViewModel>(context);
    return ChangeNotifierProvider(
      create: (_) => FavoritesProvider(),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: mViewModel?.loading == true
            ? Center(child: CircularProgressIndicator())
            : SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Column(
              children: [
                SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => MyAccountScreen(),
                            ));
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
                ),
                SizedBox(height: 20),
                Padding(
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
                ),
                SizedBox(height: 20),
                Container(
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
                            onTap: () => _showFilterPopup(context, 0),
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
                              width: 90, child: _filterChip(context, 'Categories', 0)),
                          SizedBox(width: 70, child: _filterChip(context, 'Date', 1)),
                          SizedBox(
                              width: 90, child: _filterChip(context, 'Distance', 2)),
                        ],
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20),
                ListView.builder(
                    itemCount: mViewModel?.events?.length ?? 0,
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      final event = mViewModel?.events?[index];
                      final imageUrl = event?.images?.isNotEmpty == true
                          ? event!.images![0].url as String
                          : '';
                      return EventCard(
                          image: imageUrl,
                          category: event?.maxParent ?? "",
                          title: event?.title ?? "",
                          location: event?.city ?? "",
                          date: customFormatDate(event?.date ?? ""),
                          time: customFormatTime(event?.time ?? ""),
                          share: "Share");
                    }),
              ],
            ),
          ),
        ),
      ),
    );
  }
  Widget _filterChip(BuildContext context, String label, int tabIndex) =>
      FilterChip(
        label: Text(label,
            style: GoogleFonts.poppins(fontSize: 12),
            overflow: TextOverflow.ellipsis),
        onSelected: (_) => _showFilterPopup(context, tabIndex),
        backgroundColor: Colors.white,
      );
}

// class MyMixzHomee extends StatelessWidget {
//   final Function(BuildContext, int) showFilterPopup;
//   final List<Data>? events;
//   const MyMixzHomee({required this.showFilterPopup, required this.events});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: SafeArea(
//         child: SingleChildScrollView(
//           padding: const EdgeInsets.symmetric(horizontal: 10),
//           child: Column(
//             children: [
//               SizedBox(height: 16),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   GestureDetector(
//                     onTap: () {
//                       Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (context) => MyAccountScreen(),
//                           ));
//                     },
//                     child: CircleAvatar(
//                       backgroundColor: Color(0xFF21A800),
//                       radius: 21,
//                       child: CircleAvatar(
//                         backgroundImage: AssetImage('assets/Ellipse11.png'),
//                         radius: 20,
//                       ),
//                     ),
//                   ),
//                   Text('My Mixz',
//                       style:
//                       GoogleFonts.sansita(fontSize: 26, color: Color(0xFF21A800))),
//                   Stack(
//                     children: [
//                       Icon(Icons.notifications_none, size: 28),
//                       Positioned(
//                         top: 0,
//                         right: 0,
//                         child: Container(
//                           padding: EdgeInsets.all(4),
//                           decoration:
//                           BoxDecoration(color: Colors.red, shape: BoxShape.circle),
//                           child: Text('5',
//                               style: TextStyle(fontSize: 10, color: Colors.white)),
//                         ),
//                       )
//                     ],
//                   )
//                 ],
//               ),
//               SizedBox(height: 20),
//               Padding(
//                 padding: const EdgeInsets.only(left: 45),
//                 child: Row(
//                   children: [
//                     Column(
//                       children: [
//                         CircleAvatar(
//                           radius: 30,
//                           backgroundColor: Color(0xFF21A800),
//                           child: ClipOval(
//                             child: Image.asset('assets/icon.png',
//                                 fit: BoxFit.cover, width: 50, height: 50),
//                           ),
//                         ),
//                         SizedBox(height: 4),
//                         Text('Betty AI',
//                             style: GoogleFonts.sansita(
//                                 fontSize: 17, color: Color(0xFF21A800))),
//                       ],
//                     ),
//                     SizedBox(width: 12),
//                     Expanded(
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text('Look what I found \nfor you today!',
//                               style: GoogleFonts.sansita(fontSize: 24)),
//                         ],
//                       ),
//                     )
//                   ],
//                 ),
//               ),
//               SizedBox(height: 20),
//               Container(
//                 decoration: BoxDecoration(
//                   color: Color(0xFFD8FAD4),
//                   borderRadius: BorderRadius.vertical(top: Radius.circular(15)),
//                 ),
//                 padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
//                 child: Column(
//                   children: [
//                     Container(
//                       padding: EdgeInsets.symmetric(vertical: 8, horizontal: 12),
//                       decoration: BoxDecoration(
//                         color: Colors.white,
//                         borderRadius: BorderRadius.only(
//                           bottomLeft: Radius.circular(38),
//                           bottomRight: Radius.circular(36),
//                         ),
//                       ),
//                       child: Row(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: const [
//                           Image(image: AssetImage('assets/mappin.png')),
//                           SizedBox(width: 4),
//                           Text('Nashville,Tennessee', style: TextStyle(fontSize: 15)),
//                           SizedBox(width: 20),
//                           Icon(Icons.keyboard_arrow_down_outlined, size: 20)
//                         ],
//                       ),
//                     ),
//                     SizedBox(height: 14),
//                     Row(
//                       children: [
//                         Expanded(
//                           child: Container(
//                             height: 50,
//                             decoration: BoxDecoration(
//                               color: Colors.white,
//                               borderRadius: BorderRadius.circular(12),
//                               border: Border.all(color: Color(0xFF21A800)),
//                             ),
//                             child: Row(
//                               children: [
//                                 Expanded(
//                                   child: Padding(
//                                     padding: const EdgeInsets.symmetric(horizontal: 16),
//                                     child: TextField(
//                                       decoration: InputDecoration(
//                                         hintText: "Search here",
//                                         hintStyle:
//                                         TextStyle(fontSize: 17, color: Colors.grey),
//                                         border: InputBorder.none,
//                                       ),
//                                     ),
//                                   ),
//                                 ),
//                                 Container(
//                                   width: 55,
//                                   height: 50,
//                                   decoration: BoxDecoration(
//                                     color: Color(0xFF21A800),
//                                     borderRadius: BorderRadius.only(
//                                       topRight: Radius.circular(10),
//                                       bottomRight: Radius.circular(10),
//                                     ),
//                                   ),
//                                   child:
//                                   Icon(Icons.search, color: Colors.white, size: 25),
//                                 )
//                               ],
//                             ),
//                           ),
//                         )
//                       ],
//                     ),
//                     SizedBox(height: 14),
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         GestureDetector(
//                           onTap: () => showFilterPopup(context, 0),
//                           child: Container(
//                             width: 38,
//                             height: 38,
//                             decoration: BoxDecoration(
//                                 color: Color(0xFF21A800),
//                                 borderRadius: BorderRadius.circular(8)),
//                             child: Center(
//                               child: Image.asset('assets/nounfilter.png',
//                                   width: 24,
//                                   height: 24,
//                                   fit: BoxFit.contain,
//                                   color: Colors.white),
//                             ),
//                           ),
//                         ),
//                         SizedBox(
//                             width: 90, child: _filterChip(context, 'Categories', 0)),
//                         SizedBox(width: 70, child: _filterChip(context, 'Date', 1)),
//                         SizedBox(
//                             width: 90, child: _filterChip(context, 'Distance', 2)),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//               SizedBox(height: 20),
//               ListView.builder(
//                   itemCount: events?.length ?? 0,
//                   shrinkWrap: true,
//                   physics: NeverScrollableScrollPhysics(),
//                   itemBuilder: (context, index) {
//                     final event = events?[index];
//                     final imageUrl = event?.images?.isNotEmpty == true
//                         ? event!.images![0].url as String
//                         : '';
//                     return EventCard(
//                         image: imageUrl,
//                         category: event?.maxParent ?? "",
//                         title: event?.title ?? "",
//                         location: event?.city ?? "",
//                         date: customFormatDate(event?.date ?? ""),
//                         time: customFormatTime(event?.time ?? ""),
//                         share: "Share");
//                   }),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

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
      child: Column(
        children: [
          Container(
            margin: EdgeInsets.symmetric(vertical: 4),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 6)],
            ),
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.network(
                    widget.image,
                    height: 180,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress == null) return child;
                      return Container(
                        height: 180,
                        child: Center(
                          child: CircularProgressIndicator(
                            value: loadingProgress.expectedTotalBytes != null
                                ? loadingProgress.cumulativeBytesLoaded /
                                    loadingProgress.expectedTotalBytes!
                                : null,
                          ),
                        ),
                      );
                    },
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        height: 180,
                        color: Colors.grey[300],
                        child: Icon(Icons.error, color: Colors.red),
                      );
                    },
                  ),
                ),
                Positioned(
                  top: -30,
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
                        size: 26,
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
          ),
          Padding(
            padding: const EdgeInsets.all(10.0),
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
                    SizedBox(width: 4),
                    Text(widget.date),
                    SizedBox(width: 8),
                    const Icon(Icons.access_time,
                        size: 16, color: Colors.black),
                    SizedBox(width: 4),
                    Text(widget.time),
                    SizedBox(width: 8),
                    const Icon(Icons.share_outlined,
                        size: 16, color: Colors.black),
                    SizedBox(width: 4),
                    Text(widget.share),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
