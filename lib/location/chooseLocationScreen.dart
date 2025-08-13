import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:http/http.dart' as http;
import 'package:letz_go/home/myMixzHomeScreen.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';

class ChooseLocationScreen extends StatefulWidget {
  @override
  _ChooseLocationScreenState createState() => _ChooseLocationScreenState();
}

class _ChooseLocationScreenState extends State<ChooseLocationScreen> {
  final TextEditingController _cityController = TextEditingController();

  final List<Map<String, String>> _allLocations = [
    {'city': 'Nashville', 'country': 'Tennessee', 'postcode': 'B1'},
    {'city': 'Memphis', 'country': 'Tennessee', 'postcode': 'M1'},
    {'city': 'Knoxville', 'country': 'Tennessee', 'postcode': 'L1'},
    {'city': 'Gattinburg', 'country': 'Tennessee', 'postcode': 'BS1'},
  ];

  List<Map<String, String>> _suggestedLocations = [];
  List<Map<String, String>> _submittedResults = [];
  bool _showNearbyCities = false;
  double? currentLat;
  double? currentLong;
  bool _isLoading = false;

  static const String baseUrl = "https://letzgo.sdssoftltd.co.uk/api";
  static const String _authToken =
      '31|SR8IIQN0ifa7GYumf52iOwfT5IZMlQnsU3wsss8P1e3db628';
  static const String _cookie = "XSRF-TOKEN=eyJpdiI6IjV1bkxCWEJYeFpCVDFjSXlBTDJhNEE9PSIsInZhbHVlIjoiQlQ3cmVteWY4QWJrTzRYRmxVWUZXZXBoUzlOellnTHd2enFWdlhZbG44bXozdFlkYmFHV0hiTWc5M2M2VzUweTNlWm4xbFBJeXFiUy8yMG9YRlZyTkZsVkZscEloVFBXMDJkU2JYcEhodzR1SUgveFk0RGdWREY3R1ppQ1R0MG0iLCJtYWMiOiJlMTEzMDgzY2MwZmUwN2NjZjQyMjU4YTc0MzA5NzgzN2VjMTE3ZWYwMjY1YmMxYjdiYjJjNWNjMWViMzIzOGVkIiwidGFnIjoiIn0%3D; letzgo_session=eyJpdiI6Ind0Wm9yalQ1di81bnRaRzk1cXlwaHc9PSIsInZhbHVlIjoiLzhlZ0R4Wk5SOWtXNjRaWXRPVlN3Z0llemVwVHg5MWNqK2paQk4rU3d3N2lrUVBVdEZmV2RzQ1YwdStobHB0bTRORjdSU0xWcHVUL0tweGUxRVVJcnQ5YTRURDlOR1dKVjdTTmlsRkhFcytwcUhDWDhSS1JscUZxNFdEK1lOY2MiLCJtYWMiOiIyZTc0Njg5YWQzNzdjNmFjNWQ3NTk2M2JjNGRkNzIyYTA4ZTcxMTg1NTQ1NGRhNzdlMGFmMWJmMmM5OWQyZDJjIiwidGFnIjoiIn0%3D"; // shortened

  @override
  void initState() {
    super.initState();
    _cityController.addListener(_filterLocations);
  }

  Future<bool> requestLocationPermission() async {
    var status = await Permission.location.request();
    if (status.isGranted) {
      return true;
    } else if (status.isDenied) {
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Location permission denied")));
    } else if (status.isPermanentlyDenied) {
      openAppSettings();
    }
    return false;
  }

  // Future<void> _getCurrentLocation() async {
  //   bool granted = await requestLocationPermission();
  //   if (!granted) return;

  //   bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
  //   if (!serviceEnabled) {
  //     ScaffoldMessenger.of(context).showSnackBar(
  //         SnackBar(content: Text("Enable location services")));
  //     return;
  //   }

  //   Position position = await Geolocator.getCurrentPosition(
  //       desiredAccuracy: LocationAccuracy.high);

  //   setState(() {
  //     currentLat = position.latitude;
  //     currentLong = position.longitude;
  //   });

  //   List<Placemark> placemarks =
  //       await placemarkFromCoordinates(currentLat!, currentLong!);
  //   if (placemarks.isNotEmpty) {
  //     String city = placemarks.first.locality ?? '';
  //     String country = placemarks.first.country ?? '';
  //     setState(() {
  //       _cityController.text = "$city, $country";
  //     });
  //   }
  // }

  void _filterLocations() {
    final input = _cityController.text.toLowerCase();
    setState(() {
      if (input.isNotEmpty) {
        _suggestedLocations = _allLocations.where((loc) {
          final city = loc['city']!.toLowerCase();
          final country = loc['country']!.toLowerCase();
          final postcode = loc['postcode']!.toLowerCase();
          return city.contains(input) ||
              country.contains(input) ||
              postcode.contains(input);
        }).toList();
      } else {
        _suggestedLocations = [];
      }
    });
  }

  void _selectCity(Map<String, String> city) {
    setState(() {
      _cityController.text = city['city'] ?? '';
      _submittedResults = [city];
      _showNearbyCities = true;
      _suggestedLocations.clear();
    });
  }

  // Future<void> _updateExtraApi() async {
  //   try {
  //     if (currentLat == null || currentLong == null) {
  //       await _getCurrentLocation();
  //       if (currentLat == null || currentLong == null) {
  //         ScaffoldMessenger.of(context).showSnackBar(
  //           SnackBar(content: Text("Unable to fetch location")),
  //         );
  //         return;
  //       }
  //     }

  //     setState(() => _isLoading = true);

  //     var headers = {
  //       "Authorization": _authToken,
  //       "Cookie": _cookie,
  //     };

  //     var request = http.MultipartRequest(
  //       "POST",
  //       Uri.parse("$baseUrl/user/update-extra"),
  //     );

  //     request.headers.addAll(headers);

  //     request.fields["lat"] = currentLat.toString();
  //     request.fields["long"] = currentLong.toString();
  //     request.fields["location"] = _cityController.text;

  //     List<String> selectedCategories = ["2", "3"];
  //     for (var category in selectedCategories) {
  //       request.fields["category[]"] = category;
  //     }

  //     var response = await request.send();

  //     setState(() => _isLoading = false);

  //     if (response.statusCode == 200) {
  //       var respStr = await response.stream.bytesToString();
  //       var jsonResp = jsonDecode(respStr);
  //       debugPrint("API Success: $jsonResp");

  //       ScaffoldMessenger.of(context).showSnackBar(
  //         SnackBar(content: Text("Location updated successfully")),
  //       );

  //       Navigator.push(
  //         context,
  //         MaterialPageRoute(builder: (context) => MyMixzHome()),
  //       );
  //     } else {
  //       ScaffoldMessenger.of(context).showSnackBar(
  //         SnackBar(content: Text("Failed: ${response.statusCode}")),
  //       );
  //     }
  //   } catch (e) {
  //     setState(() => _isLoading = false);
  //     debugPrint("Exception: $e");
  //     ScaffoldMessenger.of(context)
  //         .showSnackBar(SnackBar(content: Text("Error: $e")));
  //   }
  // }

  @override
  void dispose() {
    _cityController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFA9F786),
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(65),
        child: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          automaticallyImplyLeading: false,
          title: GestureDetector(
           // onTap: _getCurrentLocation,
            child: Text(
              "Choose Your Location",
              style: GoogleFonts.sansita(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF21A800),
              ),
            ),
          ),
          leading: IconButton(
            icon: Icon(Icons.arrow_back, color: Color(0xFF21A800)),
            onPressed: () => Navigator.pop(context),
          ),
        ),
      ),
      body: Stack(
        children: [
          Container(color: Color(0xFFA9F786)),
          Column(
            children: [
              SizedBox(height: 5),
              Expanded(
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(color: Colors.white),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 16),
                        _buildInputField(
                          imagePath: 'assets/mappin.png',
                          hintText: 'Use Current Location',
                          trailingImagePath: 'assets/chevronright.png',
                         // onTap: _getCurrentLocation, // ✅ tap works now
                        ),
                        SizedBox(height: 16),
                        TextField(
                          controller: _cityController,
                          decoration: InputDecoration(
                            hintText: 'Enter City or Post Code',
                            hintStyle: TextStyle(color: Colors.grey),
                            prefixIcon: Padding(
                              padding: const EdgeInsets.all(12.0),
                              child: Image.asset(
                                'assets/mappin.png',
                                height: 24,
                                width: 24,
                                color: Color(0xFF21A800),
                              ),
                            ),
                            suffixIcon: _cityController.text.isNotEmpty
                                ? IconButton(
                                    icon: Icon(Icons.clear),
                                    onPressed: () {
                                      setState(() {
                                        _cityController.clear();
                                        _suggestedLocations.clear();
                                        _showNearbyCities = false;
                                      });
                                    },
                                  )
                                : null,
                            enabledBorder: OutlineInputBorder(
                              borderSide: BorderSide(color: Color(0xFF21A800)),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                  color: Color(0xFF21A800), width: 2),
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                        SizedBox(height: 8),
                        if (_suggestedLocations.isNotEmpty)
                          Container(
                            height: 150,
                            decoration: BoxDecoration(
                              border: Border.all(color: Color(0xFF21A800)),
                              borderRadius: BorderRadius.circular(8),
                              color: Colors.white,
                            ),
                            child: ListView.builder(
                              itemCount: _suggestedLocations.length,
                              itemBuilder: (context, index) {
                                final location = _suggestedLocations[index];
                                return ListTile(
                                  title: Text(location['city'] ?? ''),
                                  subtitle: Text(
                                      '${location['country']} (${location['postcode']})'),
                                  onTap: () => _selectCity(location),
                                );
                              },
                            ),
                          ),
                        Spacer(),
                        Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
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
                              minimumSize: Size(double.infinity, 50),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            onPressed: (){
                              Navigator.push(context, MaterialPageRoute(builder: (context) => MyMixzHome(),));
                            },
                            child: _isLoading
                                ? CircularProgressIndicator(color: Colors.white)
                                : Text(
                                    'Next',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 18,
                                      color: Colors.white,
                                    ),
                                  ),
                          ),
                        ),
                      ],
                    ),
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

Widget _buildInputField({
  required String imagePath,
  required String hintText,
  String? trailingImagePath,
  VoidCallback? onTap, // ✅ added
}) {
  return TextField(
    readOnly: true,
    onTap: onTap, // ✅ tap handled here
    decoration: InputDecoration(
      hintStyle: TextStyle(color: Colors.grey),
      hintText: hintText,
      prefixIcon: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Image.asset(
          imagePath,
          height: 24,
          width: 24,
          color: Color(0xFF21A800),
        ),
      ),
      suffixIcon: trailingImagePath != null
          ? Padding(
              padding: const EdgeInsets.all(10.0),
              child: Image.asset(
                trailingImagePath,
                height: 30,
                width: 30,
              ),
            )
          : null,
      enabledBorder: OutlineInputBorder(
        borderSide: BorderSide(color: Color(0xFF21A800)),
        borderRadius: BorderRadius.circular(10),
      ),
      focusedBorder: OutlineInputBorder(
        borderSide: BorderSide(color: Color(0xFF21A800), width: 2),
        borderRadius: BorderRadius.circular(10),
      ),
    ),
  );
}
