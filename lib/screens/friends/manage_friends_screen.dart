import 'package:flutter/material.dart';
import 'package:letz_go/screens/friends/find_new_friends_screen.dart';

enum FollowStatus { following, notFollowing, notFollowedBack }

class ManageFriendsScreen extends StatefulWidget {
  const ManageFriendsScreen({super.key});

  @override
  State<ManageFriendsScreen> createState() => _ManageFriendsScreenState();
}

class _ManageFriendsScreenState extends State<ManageFriendsScreen> {
  final primaryTitleColor = const Color(0xFF21A800);
  final gradient = const LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFF70D752), Color(0xFF21A800)],
  );

  final tempData = [
    {
      "name": "Sneha Reddy",
      "status": FollowStatus.following,
      "profile_url":
          "https://images.pexels.com/photos/1485031/pexels-photo-1485031.jpeg?cs=srgb&dl=pexels-harsh-raj-gond-218020-1485031.jpg&fm=jpg",
    },
    {
      "name": "Ravi Kumar",
      "status": FollowStatus.following,
      "profile_url":
          "https://static.vecteezy.com/system/resources/thumbnails/002/010/315/small_2x/asian-handsome-man-with-a-mustache-smiling-on-white-background-free-photo.jpg",
    },
    {
      "name": "Aisha Mehra",
      "status": FollowStatus.following,
      "profile_url":
          "https://i.pinimg.com/736x/fb/ff/fa/fbfffa4d0f25196020914a07852a0990.jpg",
    },
    {
      "name": "Anjali Sharma",
      "status": FollowStatus.notFollowing,
      "profile_url":
          "https://www.shutterstock.com/image-photo/beautiful-smiling-woman-long-wavy-260nw-1831638373.jpg",
    },
    {
      "name": "Priya Desai",
      "status": FollowStatus.notFollowedBack,
      "profile_url":
          "https://assets.vogue.in/photos/5d288836e2f0130008fa5d30/1:1/w_1080,h_1080,c_limit/model%20nidhi%20sunil.jpg",
    },
    {
      "name": "Karan Malhotra",
      "status": FollowStatus.following,
      "profile_url":
          "https://media.istockphoto.com/id/906808234/photo/handsome-man.jpg?s=612x612&w=0&k=20&c=Ec8IY-ETslaS56vmO77BJyEOpPM1hzJlLbs6xeKRoAc=",
    },
    {
      "name": "Mehul Sinha",
      "status": FollowStatus.notFollowedBack,
      "profile_url":
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTXTApEUY9cmiO0zcR9StohD5WtmM6LzsL-bZcLfvSDI3ngO0ipOtPMYsCnhCaYHej_oMM&usqp=CAU",
    },
    {
      "name": "Nikhil Joshi",
      "status": FollowStatus.notFollowing,
      "profile_url":
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRlpzidNsZYAbLtgfnxspSPVCyove9m8NOPYGGBHiekMRSqVz82t5c2kc-yUajxCAua2iY&usqp=CAU",
    },
    {
      "name": "Ritika Kapoor",
      "status": FollowStatus.following,
      "profile_url":
          "https://t4.ftcdn.net/jpg/04/19/94/59/360_F_419945971_YNfDJMmW1nrXi63PGJ6zTqvWwS2RviKK.jpg",
    },
    {
      "name": "Aman Verma",
      "status": FollowStatus.following,
      "profile_url":
          "https://thumbs.dreamstime.com/b/decent-young-man-sky-blue-shirt-computer-glasses-stands-pink-background-student-businessman-employee-year-both-165245938.jpg",
    },
  ];
  int tabIndex = 0;
  final borderColor = Color(0xFF6CD551);
  final TextEditingController _searchController = TextEditingController();
  late var filterList;
  bool isLoading = false;
  void filterText(String query) {
    filterList =
        tempData
            .where(
              (user) => (user['name'] as String).toLowerCase().startsWith(
                query.toLowerCase(),
              ),
            )
            .toList();
  }

  final ScrollController _scrollControllerFollowing = ScrollController();
  final ScrollController _scrollControllerFollwers = ScrollController();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    filterList = tempData;
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    PageController pageController = PageController();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        title: Text(
          "Friends",
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w400,
            color: primaryTitleColor,
          ),
        ),
        leading: Icon(Icons.arrow_back, color: primaryTitleColor, size: 32),
        elevation: 1,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(2),
          child: Container(color: const Color(0xFFBDFFAB), height: 1),
        ),
        actions: [
          Stack(
            children: [
              IconButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    PageRouteBuilder(
                      transitionDuration: Duration(milliseconds: 500),
                      pageBuilder:
                          (context, animation, secondaryAnimation) =>
                              FindNewFriendsScreen(),
                      transitionsBuilder: (
                        context,
                        animation,
                        secondaryAnimation,
                        child,
                      ) {
                        // Define a curved animation
                        final curvedAnimation = CurvedAnimation(
                          parent: animation,
                          curve: Curves.easeInOut,
                        );

                        // Use ScaleTransition with top-right alignment
                        return ScaleTransition(
                          scale: curvedAnimation,
                          alignment: Alignment.topRight,
                          child: child,
                        );
                      },
                    ),
                  );
                },

                icon: Image.asset(
                  "assets/user-plus.png",
                  height: 24,
                  width: 24,
                ),
              ),
              const Positioned(
                bottom: 0,
                child: Text(
                  "Find New",
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w400,
                    color: Color(0xFF21A800),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          SizedBox(height: 14),
          Container(
            margin: EdgeInsets.symmetric(horizontal: size.width * 15 / 393),
            padding: EdgeInsets.all(5),
            decoration: BoxDecoration(
              border: Border.all(color: borderColor),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              children: [
                Expanded(
                  child: filterButton(
                    text: "Following",
                    onClick: () {
                      setState(() {
                        setState(() {
                          tabIndex = 0;
                          pageController.animateToPage(
                            0,
                            duration: Duration(milliseconds: 300),
                            curve: Curves.ease,
                          );
                        });
                      });
                    },
                    isActive: tabIndex == 0,
                  ),
                ),
                Expanded(
                  child: filterButton(
                    text: "Followers",
                    onClick: () {
                      setState(() {
                        tabIndex = 1;
                        pageController.animateToPage(
                          1,
                          duration: Duration(milliseconds: 300),
                          curve: Curves.ease,
                        );
                      });
                    },
                    isActive: tabIndex == 1,
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: 30),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: size.width * 13 / 393),
            child: searchBar(_searchController, () async {
              setState(() {
                isLoading = true;
              });

              filterText(_searchController.text);

              setState(() {
                isLoading = false;
              });
            }, () {}),
          ),
          SizedBox(height: 14),
          Expanded(
            child: PageView(
              controller: pageController,
              onPageChanged: (index) {
                setState(() {
                  tabIndex = index;
                });
              },
              children: [
                // Page 0 - Following
                isLoading
                    ? Center(
                      child: CircularProgressIndicator(
                        color: primaryTitleColor,
                      ),
                    )
                    : (filterList != null && filterList!.isEmpty)
                    ? Center(child: Text("No user found"))
                    : Scrollbar(
                      controller: _scrollControllerFollowing,
                      thumbVisibility: true,
                      thickness: 3,
                      radius: Radius.circular(4),
                      trackVisibility: false,
                      interactive: true,
                      scrollbarOrientation: ScrollbarOrientation.right,
                      child: ListView.builder(
                        controller: _scrollControllerFollowing,
                        itemCount: (filterList ?? tempData).length,
                        itemBuilder: (context, index) {
                          final item = (filterList ?? tempData)[index];
                          return userCard(
                            name: item["name"] as String,
                            url: item["profile_url"] as String,
                            buttonText: "Unfollow",
                            onButtonTap: () {},
                            isFilled: true,
                          );
                        },
                      ),
                    ),

                // Page 1 - Not Following Back
                isLoading
                    ? Center(
                      child: CircularProgressIndicator(
                        color: primaryTitleColor,
                      ),
                    )
                    : (filterList != null && filterList!.isEmpty)
                    ? Center(child: Text("No user found"))
                    : Scrollbar(
                      controller: _scrollControllerFollwers,
                      thumbVisibility: true,
                      thickness: 3,
                      radius: Radius.circular(4),
                      trackVisibility: false,
                      interactive: true,
                      scrollbarOrientation: ScrollbarOrientation.right,
                      child: ListView.builder(
                        controller: _scrollControllerFollwers,
                        itemCount: (filterList ?? tempData).length,
                        itemBuilder: (context, index) {
                          final item = (filterList ?? tempData)[index];
                          return userCard(
                            name: item["name"] as String,
                            url: item["profile_url"] as String,
                            buttonText: "Follow Back",
                            onButtonTap: () {},
                            isFilled: true,
                          );
                        },
                      ),
                    ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget userCard({
    required String name,
    required String url,
    required String buttonText,
    required VoidCallback onButtonTap,
    required bool isFilled,
  }) {
    final size = MediaQuery.of(context).size;

    return Container(
      height: 60,
      padding: const EdgeInsets.all(8),
      child: Row(
        children: [
          SizedBox(width: size.width * 20 / 393),
          CircleAvatar(
            radius: size.width * 0.07,
            backgroundImage: NetworkImage(url),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              name,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w400),
            ),
          ),
          GestureDetector(
            onTap: onButtonTap,
            child: Container(
              height: 34,
              width: size.width * 100 / 393,
              decoration: BoxDecoration(
                gradient: isFilled ? gradient : null,
                color: isFilled ? null : Colors.transparent,
                borderRadius: BorderRadius.circular(10),
                border:
                    isFilled
                        ? null
                        : Border.all(
                          color: const Color(0xFF21A800), // ✅ green border
                          width: 1.5,
                        ),
              ),
              child: Center(
                child: Text(
                  buttonText,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: isFilled ? Colors.white : const Color(0xFF21A800),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget searchBar(
    TextEditingController controller,
    VoidCallback onChange,
    VoidCallback onSearch,
  ) {
    return Container(
      height: 40,
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFF6CD551)),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: TextField(
              controller: controller,
              onChanged: (_) => onChange(),
              cursorColor: const Color(0xFF21A800),
              decoration: InputDecoration(
                hintText: "Search here",
                border: InputBorder.none,
                isCollapsed: true,
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                hintStyle: TextStyle(
                  fontSize: 14,
                  color: Color(0xFFA2A2A2),
                  fontWeight: FontWeight.w400,
                ),
              ),
              style: const TextStyle(fontSize: 14), // optional
            ),
          ),
          GestureDetector(
            onTap: onSearch,
            child: Container(
              width: 48,
              height:
                  48, // or double.infinity if wrapped in fixed-height parent
              decoration: const BoxDecoration(
                color: Color(0xFF21A800),
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(10),
                  bottomRight: Radius.circular(10),
                ),
              ),
              child: const Icon(Icons.search, color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  Widget filterButton({
    required String text,
    required VoidCallback onClick,
    bool isActive = false,
  }) {
    return GestureDetector(
      onTap: onClick,
      child: Container(
        height: 40,
        decoration: BoxDecoration(
          color: isActive ? primaryTitleColor : Colors.white,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: isActive ? Colors.white : Colors.black,
            ),
          ),
        ),
      ),
    );
  }
}
