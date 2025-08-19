// ignore_for_file: public_member_api_docs, sort_constructors_first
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

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return SafeArea(
      child: Scaffold(
        body: Column(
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
                    comments: post['comments'],
                  );
                },
              ),
            ),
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
          Container(
            decoration: BoxDecoration(
              color: primaryColor,

              borderRadius: BorderRadius.circular(10),
            ),
            padding: const EdgeInsets.all(6),
            child: Image.asset("assets/camera.png", height: 24, width: 24),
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
    required int comments,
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
                IconButton(
                  onPressed: () {},
                  icon: Image.asset(
                    "assets/more-vertical.png",
                    height: 24,
                    width: 24,
                  ),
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
                      onPressed: () {},
                      icon: Image.asset(
                        "assets/message-square.png",
                        height: 22,
                        width: 22,
                      ),
                    ),
                    Text("$comments"),
                  ],
                ),
                const Spacer(),
                Text(
                  time,
                  style: const TextStyle(color: Colors.black54, fontSize: 12),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class Comment {
  String text;
  List<Comment>? replies;
  DateTime createdAt;
  Comment({required this.text, this.replies, required this.createdAt});
}
