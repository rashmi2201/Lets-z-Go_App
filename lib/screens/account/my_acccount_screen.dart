import 'package:flutter/material.dart';

class MyAcccountScreen extends StatefulWidget {
  const MyAcccountScreen({super.key});

  @override
  State<MyAcccountScreen> createState() => _MyAcccountScreenState();
}

class _MyAcccountScreenState extends State<MyAcccountScreen> {
  Color primaryColor = const Color(0xFF21A800);
  final gradient = const LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFF70D752), Color(0xFF21A800)],
  );
  final Color borderColor = const Color(0xFF6CD551);
  final Color filterSelectedColor = const Color(0xFFE6FFDF);
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
          centerTitle: true,
          title: Text(
            "My Account",
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w400,
              color: primaryColor,
            ),
            textAlign: TextAlign.center,
          ),
          leading: Icon(Icons.arrow_back, color: primaryColor, size: 32),
          elevation: 1,
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(
              2,
            ), // height of the bottom line
            child: Container(
              color: const Color(0xFFBDFFAB), // your green color
              height: 1,
            ),
          ),
        ),
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ✅ Profile Card
              Container(
                height: 132,
                decoration: const BoxDecoration(
                  color: Color(0xFFBDFFAB),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(50),
                    topRight: Radius.circular(50),
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 20,
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // Profile Image
                      Container(
                        height: 92,
                        width: 92,
                        padding: const EdgeInsets.all(2),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: primaryColor),
                        ),
                        child: const CircleAvatar(
                          foregroundImage: NetworkImage(
                            "https://i.pravatar.cc/150?img=12",
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),

                      // Profile Info
                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              "Richard Lewis",
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 20,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                Image.asset(
                                  "assets/map-pin.png",
                                  height: 14,
                                  width: 14,
                                ),
                                const SizedBox(width: 6),
                                const Text(
                                  "Nashville, Tennessee",
                                  style: TextStyle(
                                    fontWeight: FontWeight.w400,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: const [
                                Text(
                                  "14 Following",
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                                SizedBox(width: 21),
                                Text(
                                  "08 Followers",
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      // Edit Button
                      Align(
                        alignment: Alignment.topRight,
                        child: Image.asset(
                          "assets/edit (1).png",
                          height: 24,
                          width: 24,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              Column(
                children: [
                  // ✅ List Section
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Your Events",
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        const SizedBox(height: 16),

                        // ✅ Stats Row
                        Row(
                          children: [
                            Expanded(
                              child: Container(
                                height: 80,
                                padding: const EdgeInsets.symmetric(
                                  
                                  horizontal: 12,
                                ),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(color: borderColor),
                                ),
                                child: Column(
                                  children: [
                                    Text(
                                      "02",
                                      style: TextStyle(
                                        fontSize: 32,
                                        fontWeight: FontWeight.w600,
                                        color: primaryColor,
                                      ),
                                    ),
                                    Text(
                                      "Wanna Go?",
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500,
                                        color: primaryColor,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Container(
                                height: 80,
                                padding: const EdgeInsets.symmetric(
                                  
                                  horizontal: 12,
                                ),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(color: borderColor),
                                ),
                                child: Column(
                                  children: [
                                    Text(
                                      "12",
                                      style: TextStyle(
                                        fontSize: 32,
                                        fontWeight: FontWeight.w600,
                                        color: primaryColor,
                                      ),
                                    ),
                                    Text(
                                      "Events Attended",
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500,
                                        color: primaryColor,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 24),
                        // Invitations
                        actionTile(
                          title: "Invitations",
                          position: "start",
                          onTap: () {},
                          borderColor: borderColor,
                        ),
                        actionTile(
                          title: "Friends",
                          position: "mid",
                          onTap: () {},
                          borderColor: borderColor,
                        ),
                        actionTile(
                          title: "Photos",
                          position: "mid",
                          onTap: () {},
                          borderColor: borderColor,
                        ),
                        actionTile(
                          title: "Videos",
                          position: "mid",
                          onTap: () {},
                          borderColor: borderColor,
                        ),
                        actionTile(
                          title: "Manage Event Categories",
                          position: "mid",
                          onTap: () {},
                          borderColor: borderColor,
                        ),
                        actionTile(
                          title: "Change Password",
                          position: "mid",
                          onTap: () {},
                          borderColor: borderColor,
                        ),
                        actionTile(
                          title: "Manage Notifications",
                          position: "mid",
                          onTap: () {},
                          borderColor: borderColor,
                        ),
                        actionTile(
                          title: "Contact Us",
                          position: "mid",
                          onTap: () {},
                          borderColor: borderColor,
                        ),
                        actionTile(
                          title: "Terms & Conditions",
                          position: "mid",
                          onTap: () {},
                          borderColor: borderColor,
                        ),

                        actionTile(
                          title: "Privacy Policy",
                          position: "end",
                          onTap: () {},
                          borderColor: borderColor,
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              // ✅ Section Title
            ],
          ),
        ),
      ),
    );
  }

 Widget actionTile({
  required String title,
  required String position, // "start", "mid", "end"
  required VoidCallback onTap,
  Color borderColor = Colors.grey,
}) {
  BorderRadius getBorderRadius() {
    switch (position) {
      case "start":
        return const BorderRadius.only(
          topLeft: Radius.circular(10),
          topRight: Radius.circular(10),
        );
      case "end":
        return const BorderRadius.only(
          bottomLeft: Radius.circular(10),
          bottomRight: Radius.circular(10),
        );
      default: // "mid"
        return BorderRadius.zero;
    }
  }

  Border getBorder() {
    switch (position) {
      case "start":
        return Border(
          top: BorderSide(color: borderColor, width: 1),
          left: BorderSide(color: borderColor, width: 1),
          right: BorderSide(color: borderColor, width: 1),
          bottom: BorderSide(color: borderColor, width: 1),
        );
      case "mid":
        return Border(
          left: BorderSide(color: borderColor, width: 1),
          right: BorderSide(color: borderColor, width: 1),
          bottom: BorderSide(color: borderColor, width: 1),
        );
      case "end":
        return Border(
          bottom: BorderSide(color: borderColor, width: 1),
          left: BorderSide(color: borderColor, width: 1),
          right: BorderSide(color: borderColor, width: 1),
        );
      default:
        return Border.all(color: borderColor, width: 1);
    }
  }

  return InkWell(
    onTap: onTap,
    child: Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
      decoration: BoxDecoration(
        borderRadius: getBorderRadius(),
        border: getBorder(),
      ),
      child: Row(
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w400),
          ),
          const Spacer(),
          Image.asset("assets/chevron-right.png", height: 24, width: 24),
        ],
      ),
    ),
  );
}

}
