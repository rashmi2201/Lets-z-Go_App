// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:ui';

import 'package:flutter/material.dart';

class BuzzScreen extends StatefulWidget {
  const BuzzScreen({super.key});

  @override
  State<BuzzScreen> createState() => _BuzzScreenState();
}

class _BuzzScreenState extends State<BuzzScreen> {
  Color primaryColor = const Color(0xFF21A800);
  final gradient = const LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFF70D752), Color(0xFF21A800)],
  );
  final Color borderColor = const Color(0xFF6CD551);
  final Color filterSelectedColor = const Color(0xFFE6FFDF);

  int selectedTabIndex = 0;
  int selectedFilterIndex = 0;

  List<String> tabsName = ["Discover", "Photos", "Videos"];
  List<String> filterName = ["Latest", "Following", "For You"];
  TextEditingController commentTextEditingController = TextEditingController();

  List<bool> expanded = [];

  List<Map<String, dynamic>> tempPosts = [
    {
      "userName": "James Oliver",
      "userProfileUrl": "https://i.pravatar.cc/150?img=12",
      "postDescription": "Enjoying the concert vibes tonight 🎶🔥",
      "time": "10 Minutes ago",
      "isFollowing": false,
      "images": [
        "https://images.unsplash.com/photo-1549924231-f129b911e442?w=800",
        "https://images.unsplash.com/photo-1549924231-f129b911e442?w=800",
      ],
      "likes": 12,
      "comments": 6,
    },
    {
      "userName": "Allen John",
      "userProfileUrl": "https://i.pravatar.cc/150?img=30",
      "postDescription":
          "Lorem Ipsum is simply dummy text of the printing and typesetting industry.",
      "time": "20 Minutes ago",
      "isFollowing": true,
      "images": [
        "https://images.unsplash.com/photo-1492684223066-81342ee5ff30?w=800",
        "https://images.unsplash.com/photo-1549924231-f129b911e442?w=800",
        "https://images.unsplash.com/photo-1549924231-f129b911e442?w=800",
      ],
      "likes": 34,
      "comments": 15,
    },
    {
      "userName": "Sophia Miller",
      "userProfileUrl": "https://i.pravatar.cc/150?img=47",
      "postDescription": "Beach day with the squad 🏖️🌊",
      "time": "45 Minutes ago",
      "isFollowing": false,
      "images": [
        "https://images.unsplash.com/photo-1507525428034-b723cf961d3e?w=800",
      ],
      "likes": 89,
      "comments": 22,
    },
    {
      "userName": "Liam Smith",
      "userProfileUrl": "https://i.pravatar.cc/150?img=56",
      "postDescription": "Captured this stunning sunset 🌅",
      "time": "1 Hour ago",
      "isFollowing": true,
      "images": [
        "https://images.unsplash.com/photo-1501973801540-537f08ccae7b?w=800",
      ],
      "likes": 102,
      "comments": 40,
    },
    {
      "userName": "Emma Wilson",
      "userProfileUrl": "https://i.pravatar.cc/150?img=68",
      "postDescription": "Weekend hiking adventure 🥾⛰️",
      "time": "2 Hours ago",
      "isFollowing": false,
      "images": [
        "https://images.unsplash.com/photo-1500530855697-b586d89ba3ee?w=800",
      ],
      "likes": 76,
      "comments": 18,
    },
  ];

  bool showUploadOptions = false;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    expanded = List.generate(tempPosts.length, (_) => false);
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    return SafeArea(
      child: Scaffold(
        body: Stack(
          children: [
            // ===== Main Body =====
            Column(
              children: [
                _appbar(),
                _tabBar(),
                _filterBar(),
                Expanded(
                  child: ListView.builder(
                    itemCount: tempPosts.length,
                    itemBuilder: (context, index) {
                      final post = tempPosts[index];
                      return _postCard(
                        userName: post['userName'],
                        userProfileUrl: post['userProfileUrl'],
                        postDescription: post['postDescription'],
                        time: post['time'],
                        images: List<String>.from(post['images']),
                        likes: post['likes'],
                        commentsCount: post['comments'],
                        showComments: expanded[index],
                        onClickComment: () {
                          setState(() {
                            // make all false
                            for (int i = 0; i < expanded.length; i++) {
                              expanded[i] = false;
                            }
                            // make only current true
                            expanded[index] = true;
                          });
                        },
                        onClickLike: () {},
                      );
                    },
                  ),
                ),
              ],
            ),

            // ===== Upload Options Overlay =====
            if (showUploadOptions) ...[
  // Blur & block touches
  Positioned.fill(
    child: GestureDetector(
      onTap: () {
        setState(() => showUploadOptions = false);
      },
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
        child: Container(
          color: Colors.black.withOpacity(0.3),
        ),
      ),
    ),
  ),

  // Close button (aligned top-right above popup)
  
  // Popup
  Align(
    alignment: Alignment.bottomCenter,
    child: Material(
      elevation: 12,
      borderRadius: const BorderRadius.only(
        topLeft: Radius.circular(20),
        topRight: Radius.circular(20),
      ),
      child: Container(
        width: size.width,
        padding: const EdgeInsets.all(16),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            
            
            const SizedBox(height: 16),

            const Text(
              "Upload Moments",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    border: Border.all(color: borderColor),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    children: [
                      Image.asset("assets/camera.png", height: 48, width: 48,color: borderColor,),
                      const SizedBox(height: 8),
                      const Text("Photos"),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    border: Border.all(color: borderColor),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    children: [
                      Image.asset("assets/video.png", height: 48, width: 48),
                      const SizedBox(height: 8),
                      const Text("Videos"),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    ),
  ),
  Positioned(
    top: 600,
    right: 20,
    child: IconButton(
      onPressed: () => setState(() => showUploadOptions = false),
      icon:  Container(decoration: BoxDecoration(color: Colors.white,shape: BoxShape.circle),child: Icon(Icons.close, color: Colors.black, size: 28)),
    ),
  ),

]

          ],
        ),
      ),
    );
  }

  Widget _appbar() {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          const CircleAvatar(
            backgroundImage: NetworkImage(
              "https://i.pravatar.cc/150?img=12",
            ), // demo avatar
            radius: 20,
          ),
          const Spacer(),
          Text(
            "The Buzz",
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: primaryColor,
            ),
          ),
          const Spacer(),
          GestureDetector(
            onTap: () {
              setState(() {
                showUploadOptions = true;
              });
            },
            child: Container(
              decoration: BoxDecoration(
                color: primaryColor,
                borderRadius: BorderRadius.circular(10),
              ),
              padding: const EdgeInsets.all(6),
              child: Image.asset("assets/camera.png", height: 24, width: 24),
            ),
          ),
        ],
      ),
    );
  }

  Widget _tabBar() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12),
      padding: EdgeInsets.all(8),
      decoration: BoxDecoration(
        border: Border.all(color: primaryColor, width: 1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: List.generate(tabsName.length, (index) {
          bool isSelected = selectedTabIndex == index;
          return Expanded(
            child: GestureDetector(
              onTap: () {
                setState(() {
                  selectedTabIndex = index;
                });
              },
              child: Container(
                padding: EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: isSelected ? primaryColor : Colors.transparent,
                  borderRadius: BorderRadius.all(Radius.circular(12)),
                ),
                child: Text(
                  tabsName[index],
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    color: isSelected ? Colors.white : Colors.black,
                    fontWeight:
                        isSelected ? FontWeight.bold : FontWeight.normal,
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _filterBar() {
    return Container(
      margin: const EdgeInsets.only(top: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(filterName.length, (index) {
          bool isSelected = selectedFilterIndex == index;
          return GestureDetector(
            onTap: () {
              setState(() {
                selectedFilterIndex = index;
              });
            },
            child: Container(
              width: 100,
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
              decoration: BoxDecoration(
                color: isSelected ? filterSelectedColor : Colors.transparent,
                border: Border(
                  bottom: BorderSide(
                    color: isSelected ? primaryColor : Colors.transparent,
                    width: 2,
                  ),
                ),
              ),
              child: Center(
                child: Text(
                  filterName[index],
                  style: TextStyle(
                    fontWeight:
                        isSelected ? FontWeight.bold : FontWeight.normal,
                    color: isSelected ? primaryColor : Colors.black87,
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _postCard({
    required String userName,
    required String userProfileUrl,
    String? postDescription,
    required String time,
    bool isFollowing = false,
    List<String>? images,
    String? video, // ✅ fixed (semicolon removed)
    required int likes,
    required int commentsCount,
    bool showComments = false,
    List<Comment>? comments,
    required VoidCallback onClickComment,
    required VoidCallback onClickLike,
  }) {
    return Card(
      color: Colors.white,
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- USER ROW ---
            Row(
              children: [
                CircleAvatar(
                  backgroundImage: NetworkImage(userProfileUrl),
                  radius: 20,
                ),
                const SizedBox(width: 8),
                Text(
                  userName,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const Spacer(),
                Container(
                  width: 74,
                  height: 34,
                  decoration: BoxDecoration(
                    gradient: isFollowing ? null : gradient,
                    color: isFollowing ? Colors.grey[300] : null,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Center(
                    child: Text(
                      isFollowing ? "Following" : "Follow",
                      style: TextStyle(
                        color: isFollowing ? Colors.black : Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                PopupMenuButton<String>(
                  padding: EdgeInsets.zero,
                  icon: Image.asset(
                    "assets/more-vertical.png",
                    height: 20,
                    width: 20,
                  ),
                  onSelected: (value) {
                    if (value == "delete") {
                      // handle delete logic here
                    }
                  },
                  itemBuilder: (context) => [
                    PopupMenuItem(
                      value: "share",
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Image.asset(
                            "assets/share-2.png",
                            height: 24,
                            width: 24,
                          ),
                          Text(" Share"),
                        ],
                      ),
                    ),
                    PopupMenuItem(
                      value: "delete",
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Image.asset(
                            "assets/delete.png",
                            height: 24,
                            width: 24,
                          ),
                          Text(" Delete"),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),

            // --- POST DESCRIPTION ---
            if (postDescription != null) ...[
              const SizedBox(height: 8),
              Text(postDescription),
            ],

            // --- POST IMAGES ---
            if (images != null && images.isNotEmpty) ...[
              const SizedBox(height: 8),
              if (images.length == 1)
                SizedBox(
                  height: 166,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.network(images[0], fit: BoxFit.fitHeight),
                  ),
                )
              else if (images.length == 2)
                Row(
                  children: [
                    SizedBox(
                      width: MediaQuery.of(context).size.width * 0.45,
                      height:
                          166, // fixed height for row (you can calculate dynamically too)
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Image.network(images[0], fit: BoxFit.cover),
                      ),
                    ),
                    const SizedBox(width: 6),
                    SizedBox(
                      width: MediaQuery.of(context).size.width * 0.40,
                      height:
                          166, // fixed height for row (you can calculate dynamically too)
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Image.network(images[0], fit: BoxFit.cover),
                      ),
                    ),
                  ],
                )
              else if (images.length > 2)
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // First image -> Half of screen width
                    SizedBox(
                      width: MediaQuery.of(context).size.width * 0.5,
                      height:
                          166, // fixed height for row (you can calculate dynamically too)
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Image.network(images[0], fit: BoxFit.cover),
                      ),
                    ),
                    const SizedBox(width: 6),
                    // Second image -> 1/4 of screen width
                    SizedBox(
                      width: MediaQuery.of(context).size.width * 0.25 - 30,
                      height: 166, // same height as first
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Image.network(images[1], fit: BoxFit.cover),
                      ),
                    ),
                    const SizedBox(width: 6),
                    // Third image -> 1/4 of screen width with overlay
                    SizedBox(
                      width: MediaQuery.of(context).size.width * 0.25 - 30,
                      height: 166, // same height as first
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: Image.network(images[2], fit: BoxFit.cover),
                          ),
                          Container(
                            decoration: BoxDecoration(
                              color: Colors.black54,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              "+${images.length - 2}",
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
            ],

            const SizedBox(height: 8),

            // --- ACTION ROW ---
            Row(
              children: [
                Row(
                  children: [
                    IconButton(
                      onPressed: () {},
                      icon: Image.asset(
                        "assets/thumbs-up.png",
                        height: 22,
                        width: 22,
                      ),
                    ),
                    Text("$likes"),
                  ],
                ),
                const SizedBox(width: 16),
                Row(
                  children: [
                    IconButton(
                      onPressed: onClickComment,
                      icon: Image.asset(
                        "assets/message-square.png",
                        height: 22,
                        width: 22,
                      ),
                    ),
                    Text("$commentsCount"),
                  ],
                ),
                const Spacer(),
                Text(
                  time,
                  style: const TextStyle(color: Colors.black54, fontSize: 12),
                ),
              ],
            ),

            if (showComments)
              Column(
                children: [
                  TextField(
                    controller: commentTextEditingController,
                    decoration: InputDecoration(
                      hintText: "Add a comment...",
                      filled: true,
                      fillColor: Colors.white, // background color
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(color: borderColor),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(color: borderColor),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide:
                            BorderSide(color: primaryColor), // color on focus
                      ),
                      suffixIcon: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Image.asset(
                          "assets/send.png",
                          height: 24,
                          width: 24,
                        ),
                      ),
                    ),
                  ),
                  // if (comments != null && comments.isNotEmpty)
                  CommentTile(
                    Comment(
                        text:
                            "Lorem Ipsum is simply dummy text of the printing and typesetting industry.",
                        createdAt: DateTime.now()
                            .subtract(const Duration(minutes: 45)),
                        userProfileUrl: userProfileUrl,
                        userName: userName,
                        replies: [
                          Comment(
                            text:
                                "Lorem Ipsum is simply dummy text of the printing and typesetting industry.",
                            createdAt: DateTime.now()
                                .subtract(const Duration(minutes: 45)),
                            userProfileUrl: userProfileUrl,
                            userName: userName,
                          ),
                        ]),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}

Widget CommentTile(Comment? comment) {
  if (comment == null) return const SizedBox.shrink();

  // format relative time
  final Duration diff = DateTime.now().difference(comment.createdAt);
  String formattedTime = diff.inMinutes < 60
      ? "${diff.inMinutes}m ago"
      : diff.inHours < 24
          ? "${diff.inHours}h ago"
          : "${diff.inDays}d ago";

  return Padding(
    padding: comment.replies != null && comment.replies!.isNotEmpty
        ? EdgeInsets.symmetric(vertical: 8, horizontal: 12)
        : EdgeInsets.symmetric(vertical: 8, horizontal: 0),
    child: Stack(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Profile Avatar
            Column(
              children: [
                CircleAvatar(
                  radius: 18,
                  backgroundImage: NetworkImage(comment.userProfileUrl),
                ),
              ],
            ),
            const SizedBox(width: 10),

            // Comment Content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Text(
                          comment.userName,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      PopupMenuButton<String>(
                        padding: EdgeInsets.zero,
                        icon: Image.asset(
                          "assets/more-vertical.png",
                          height: 20,
                          width: 20,
                        ),
                        onSelected: (value) {
                          if (value == "delete") {
                            // handle delete logic here
                          }
                        },
                        itemBuilder: (context) => [
                          PopupMenuItem(
                            value: "delete",
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Image.asset(
                                  "assets/delete.png",
                                  height: 24,
                                  width: 24,
                                ),
                                Text("Delete"),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),

                  // Comment Text
                  Padding(
                    padding: const EdgeInsets.only(top: 2, bottom: 4),
                    child: Text(
                      comment.text,
                      style: const TextStyle(fontSize: 14),
                    ),
                  ),

                  // Time + Reply
                  Row(
                    children: [
                      Text(
                        formattedTime,
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey[600],
                        ),
                      ),
                      const SizedBox(width: 16),
                      TextButton(
                        onPressed: () {},
                        style: TextButton.styleFrom(
                          padding: EdgeInsets.zero,
                          minimumSize: const Size(50, 20),
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        ),
                        child: const Text(
                          "Reply",
                          style: TextStyle(fontSize: 13),
                        ),
                      ),
                    ],
                  ),

                  // 🔽 Recursive rendering of replies
                  if (comment.replies != null && comment.replies!.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(
                          left: 0, right: 0), // indentation
                      child: Column(
                        children: comment.replies!
                            .map((reply) => CommentTile(reply))
                            .toList(),
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
        if (comment.replies != null && comment.replies!.isNotEmpty)
          Positioned(
            top: 40,
            left: 20,
            child: CustomPaint(
              size: Size(40, 100),
              painter: CommentThreadPainter(
                  color: Colors.green,
                  thickness: 2,
                  verticalLength: 100,
                  horizontalLength: 30),
            ),
          ),
      ],
    ),
  );
}

class Comment {
  String text;
  List<Comment>? replies;
  DateTime createdAt;
  String userProfileUrl;
  String userName;
  Comment({
    required this.text,
    this.replies,
    required this.createdAt,
    required this.userProfileUrl,
    required this.userName,
  });
}

class CommentThreadPainter extends CustomPainter {
  final Color color;
  final double thickness;
  final double verticalLength;
  final double horizontalLength;
  final double radius; // curve radius

  CommentThreadPainter({
    required this.color,
    required this.thickness,
    required this.verticalLength,
    required this.horizontalLength,
    this.radius = 12.0, // default curve radius
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = thickness
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final double startX = thickness / 2;
    final double topY = 0;

    final path = Path();
    path.moveTo(startX, topY);

    // vertical part (till before curve)
    path.lineTo(startX, verticalLength - radius);

    // curve corner
    if (horizontalLength >= 0) {
      // curve to right
      path.quadraticBezierTo(
        startX, verticalLength, // control point
        startX + radius, verticalLength, // curve end
      );

      // horizontal line
      path.lineTo(startX + horizontalLength, verticalLength);
    } else {
      // curve to left
      path.quadraticBezierTo(
        startX, verticalLength, // control point
        startX - radius, verticalLength, // curve end
      );

      // horizontal line
      path.lineTo(startX + horizontalLength, verticalLength);
    }

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CommentThreadPainter old) {
    return old.color != color ||
        old.thickness != thickness ||
        old.verticalLength != verticalLength ||
        old.horizontalLength != horizontalLength ||
        old.radius != radius;
  }
}
