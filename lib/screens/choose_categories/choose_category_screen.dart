import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:letz_go/screens/location/choose_location_screen.dart';
import 'package:letz_go/screens/choose_categories/choose_categories_view_model.dart';
import 'package:provider/provider.dart';

class ChooseCategoriesScreen extends StatefulWidget {
  @override
  _ChooseCategoriesScreenState createState() => _ChooseCategoriesScreenState();
}

class _ChooseCategoriesScreenState extends State<ChooseCategoriesScreen> {

  // List<Categories> categories = [];
  Set<int> selectedIndexes = {};
  // bool isLoading = false;

  ChooseCategoriesViewModel? mViewModel;

  @override
  void initState() {
    super.initState();
    // _fetchCategories();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      mViewModel = Provider.of<ChooseCategoriesViewModel>(context,listen: false);
      mViewModel?.init(context);
    });

  }
  //
  // Future<void> _fetchCategories() async {
  //   try {
  //     final data = await _networkServices.getParentCategories();
  //     setState(() {
  //       categories = data;
  //       isLoading = false;
  //     });
  //   } catch (e) {
  //     debugPrint("Error fetching categories: $e");
  //     setState(() {
  //       isLoading = false;
  //     });
  //   }
  // }

  void toggleSelection(int index) {
    setState(() {
      if (selectedIndexes.contains(index)) {
        selectedIndexes.remove(index);
      } else {
        selectedIndexes.add(index);
      }
    });
  }

  void goToNextScreen() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ChooseLocationScreen(),
      ),
    );
  }

  String getCategoryImage(String name) {
    final Map<String, String> categoryImages = {
      'Music & Nightlife': 'assets/musicnightlife.png',
      'Food & Drink': 'assets/food&drink.png',
      'Chill & Self-Care': 'assets/chillselfcare.png',
      'Arts & Culture': 'assets/Arts&Culture.png',
      'Church & Faith-Based': 'assets/ChurchFaithbased.png',
      'Local & Outdoorsy': 'assets/LocalOutdoorsy.png',
      'Markets & Makers': 'assets/marketmakers.png',
      'Fun & Random': 'assets/funrandom.png',
      'Big Dealz': 'assets/Bigdealz.png',
      'Social & Shared': 'assets/SocialShared.png',
    };

    return categoryImages[name] ?? 'assets/images/categories/default.png';
  }

  @override
  Widget build(BuildContext context) {
    mViewModel = Provider.of<ChooseCategoriesViewModel>(context);
    final size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: const Color(0xFFA9F786),
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(65),
        child: 
        AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          automaticallyImplyLeading: false,
          title: Text(
            "Choose Categories",
            style: GoogleFonts.sansita(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF21A800),
            ),
          ),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Color(0xFF21A800)),
            onPressed: () => Navigator.pop(context),
          ),
          actions: [
            Center(
              child: Padding(
                padding: const EdgeInsets.only(right: 16.0),
                child: Text(
                  "Skip",
                  style: const TextStyle(
                    color: Colors.black,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            )
          ],
        ),
      ),
      body: Stack(
        children: [
          Container(color: const Color(0xFFA9F786)),
          Column(
            children: [
              const SizedBox(height: 5),
              Expanded(
                child: Container(
                  width: double.infinity,
                  decoration: const BoxDecoration(color: Colors.white),
                  child: mViewModel?.isLoading == true
                      ? const Center(child: CircularProgressIndicator())
                      : Column(
                          children: [
                            Expanded(
                              child: GridView.builder(
                                padding: const EdgeInsets.all(16),
                                itemCount: mViewModel?.categories?.length ?? 0,
                                gridDelegate:
                                    const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 2,
                                  childAspectRatio: 0.95,
                                  crossAxisSpacing: 19,
                                  mainAxisSpacing: 18,
                                ),
                                itemBuilder: (context, index) {
                                  final item = mViewModel?.categories?[index];
                                  final isSelected =
                                      selectedIndexes.contains(index);
                                  return GestureDetector(
                                    onTap: () => toggleSelection(index),
                                    child: CategoryTile(
                                      title: item?.name ?? "",
                                      imageUrl: getCategoryImage(item?.name ?? ""),
                                      isSelected: isSelected,
                                      fontSize: size.width * 0.04,
                                    ),
                                  );
                                },
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 15),
                              child: Container(
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  gradient: const LinearGradient(
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                    colors: [
                                      Color(0xFF70D752),
                                      Color(0xFF21A800),
                                    ],
                                  ),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.transparent,
                                    shadowColor: Colors.transparent,
                                    minimumSize:
                                        const Size(double.infinity, 50),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                  ),
                                  onPressed: goToNextScreen,
                                  child: const Text(
                                    'Next',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 18,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class CategoryTile extends StatelessWidget {
  final String title;
  final String imageUrl;
  final bool isSelected;
  final double fontSize;

  const CategoryTile({
    required this.title,
    required this.imageUrl,
    required this.isSelected,
    required this. fontSize,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: isSelected
            ? const LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0xFF70D752), Color(0xFF21A800)],
              )
            : null,
        color: isSelected ? null : Colors.white,
        border: Border.all(color: const Color(0xFF4CD744), width: 1.5),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              imageUrl,
              height: 70,
              width: 70,
              color: isSelected ? Colors.white : const Color(0xFF21A800),
            ),
            const SizedBox(height: 10),
            Text(
              title,
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                fontSize: fontSize ?? 16,
                color: isSelected ? Colors.white : Colors.black87,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
