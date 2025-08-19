import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:http/http.dart' as http;
import 'package:letz_go/screens/bottom_bar.dart';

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
  List<LocationData> _searchResults = [];
  bool _isLoading = false;
  String _errorMessage = '';
  bool isCitySelected = false;

  // static const String baseUrl = "https://letzgo.sdssoftltd.co.uk/api";
  // static const String _authToken =
  //     '31|SR8IIQN0ifa7GYumf52iOwfT5IZMlQnsU3wsss8P1e3db628';
  // static const String _cookie = "XSRF-TOKEN=eyJpdiI6IjV1bkxCWEJYeFpCVDFjSXlBTDJhNEE9PSIsInZhbHVlIjoiQlQ3cmVteWY4QWJrTzRYRmxVWUZXZXBoUzlOellnTHd2enFWdlhZbG44bXozdFlkYmFHV0hiTWc5M2M2VzUweTNlWm4xbFBJeXFiUy8yMG9YRlZyTkZsVkZscEloVFBXMDJkU2JYcEhodzR1SUgveFk0RGdWREY3R1ppQ1R0MG0iLCJtYWMiOiJlMTEzMDgzY2MwZmUwN2NjZjQyMjU4YTc0MzA5NzgzN2VjMTE3ZWYwMjY1YmMxYjdiYjJjNWNjMWViMzIzOGVkIiwidGFnIjoiIn0%3D; letzgo_session=eyJpdiI6Ind0Wm9yalQ1di81bnRaRzk1cXlwaHc9PSIsInZhbHVlIjoiLzhlZ0R4Wk5SOWtXNjRaWXRPVlN3Z0llemVwVHg5MWNqK2paQk4rU3d3N2lrUVBVdEZmV2RzQ1YwdStobHB0bTRORjdSU0xWcHVUL0tweGUxRVVJcnQ5YTRURDlOR1dKVjdTTmlsRkhFcytwcUhDWDhSS1JscUZxNFdEK1lOY2MiLCJtYWMiOiIyZTc0Njg5YWQzNzdjNmFjNWQ3NTk2M2JjNGRkNzIyYTA4ZTcxMTg1NTQ1NGRhNzdlMGFmMWJmMmM5OWQyZDJjIiwidGFnIjoiIn0%3D"; // shortened

  @override
  void initState() {
    super.initState();
  }

  final String _apiKey = 'AIzaSyAcGiA4vau6ExbLMEM8NIdC-lMQDNmCBG8';

  Future<bool> getCurrentLocationAndSet(
      TextEditingController controller, BuildContext context) async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return false;
    }
    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return false;
      }
    }
    if (permission == LocationPermission.deniedForever) {
      return false;
    }

    setState(() {
      _isLoading = true;
    });
    try {
      print("1");
      Position position = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high);
      print("2");
      List<Placemark> placemarks =
          await placemarkFromCoordinates(position.latitude, position.longitude);
      if (placemarks.isNotEmpty) {
        Placemark place = placemarks.first;
        String city = place.locality ?? '';
        String postal = place.country ?? '';
        controller.text = (city.isNotEmpty && postal.isNotEmpty)
            ? "$city, $postal"
            : city.isNotEmpty
                ? city
                : postal;
        print("place : $place");
        setState(() {
          isCitySelected = true;
        });

      }
      print("done");
      return true;
    } catch (e) {
      print("Error getting location: $e");
      Fluttertoast.showToast(msg: "$e");
      return false;
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  Future<void> fetchAddresses(String query) async {
    if (query.length < 3) {
      setState(() {
        _searchResults = [];
      });
      return;
    }

    setState(() {
      _isLoading = true;
      _errorMessage = '';
    });

    try {
      final response = await http.get(
        Uri.parse(
          "https://maps.googleapis.com/maps/api/place/autocomplete/json?input=${Uri.encodeComponent(query)}&key=$_apiKey&types=geocode&components=country:in", // Added India filter
        ),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);

        if (data['predictions'] != null && data['predictions'].isNotEmpty) {
          List<LocationData> results = [];

          for (var prediction in data['predictions']) {
            final placeDetails = await getPlaceDetails(prediction['place_id']);
            if (placeDetails != null) {
              results.add(placeDetails);
            }
          }

          setState(() {
            _searchResults = results;
            _isLoading = false;
          });
        } else {
          setState(() {
            _searchResults = [];
            _errorMessage = 'Location not found';
            _isLoading = false;
          });
        }
      } else {
        setState(() {
          _searchResults = [];
          _errorMessage = 'API Error: ${response.statusCode}';
          _isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        _searchResults = [];
        _errorMessage = 'Network error: $e';
        _isLoading = false;
      });
    }
  }

  Future<LocationData?> getPlaceDetails(String placeId) async {
    try {
      final response = await http.get(
        Uri.parse(
          "https://maps.googleapis.com/maps/api/place/details/json?place_id=$placeId&fields=name,formatted_address,geometry,address_components&key=$_apiKey",
        ),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final result = data['result'];
        print(result);

        if (result != null) {
          String postcode = '';
          String city = '';
          String country = '';

          if (result['address_components'] != null) {
            for (var component in result['address_components']) {
              List<String> types = List<String>.from(component['types']);

              if (types.contains('postal_code')) {
                postcode = component['long_name'];
              } else if (types.contains('locality') ||
                  types.contains('administrative_area_level_2')) {
                city = component['long_name'];
              } else if (types.contains('country')) {
                country = component['long_name'];
              }
            }
          }

          return LocationData(
            name: result['formatted_address'] ?? 'Unknown',
            latitude: result['geometry']['location']['lat'].toDouble(),
            longitude: result['geometry']['location']['lng'].toDouble(),
            postcode: postcode.isNotEmpty ? postcode : 'N/A',
            city: city.isNotEmpty ? city : result['name'] ?? '',
            country: country.isNotEmpty ? country : 'India',
          );
        }
      }
    } catch (e) {
      print('Place details error: $e');
    }
    return null;
  }

  // Future<bool> requestLocationPermission() async {
  //   var status = await Permission.location.request();
  //   if (status.isGranted) {
  //     return true;
  //   } else if (status.isDenied) {
  //     ScaffoldMessenger.of(context).showSnackBar(
  //         SnackBar(content: Text("Location permission denied")));
  //   } else if (status.isPermanentlyDenied) {
  //     openAppSettings();
  //   }
  //   return false;
  // }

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
      backgroundColor: Colors.white,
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
          Container(
            color: Color(0xFFA9F786),
            height: 5,
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 16),
                  _buildInputField(
                    onTap: () {
                      getCurrentLocationAndSet(_cityController, context);
                    },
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
                      suffixIcon: _isLoading
                          ? Padding(
                              padding: EdgeInsets.all(12),
                              child: SizedBox(
                                width: 20,
                                height: 20,
                                child:
                                    CircularProgressIndicator(strokeWidth: 2),
                              ),
                            )
                          : null,
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Color(0xFF21A800)),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide:
                            BorderSide(color: Color(0xFF21A800), width: 2),
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    onChanged: (value) {
                      Future.delayed(Duration(milliseconds: 800), () {
                        if (_cityController.text == value) {
                          fetchAddresses(value);
                        }
                      });
                    },
                  ),
                  SizedBox(height: 8),
                  _searchResults.isEmpty && !_isLoading && _errorMessage.isEmpty
                      ? SizedBox()
                      : Text(
                          "Nearby Cities",
                          style: GoogleFonts.sansita(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                  _searchResults.isEmpty && !_isLoading && _errorMessage.isEmpty
                      ? SizedBox()
                      : _errorMessage.isNotEmpty
                          ? Padding(
                              padding: const EdgeInsets.only(top: 10),
                              child: Center(child: Text(_errorMessage)),
                            )
                          : ListView.builder(
                              itemCount: _searchResults.length,
                              shrinkWrap: true,
                              physics: NeverScrollableScrollPhysics(),
                              itemBuilder: (context, index) {
                                final location = _searchResults[index];
                                return GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      _cityController.text =
                                          "${location.city},${location.country}";
                                      isCitySelected = true;
                                      _searchResults = [];
                                    });
                                  },
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        location.city,
                                        style: GoogleFonts.poppins(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ),
                                      Text(
                                        location.name,
                                        style: GoogleFonts.poppins(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ),
                                      SizedBox(height: 17),
                                    ],
                                  ),
                                );
                              },
                            ),
                  SizedBox(height: 16),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        margin: EdgeInsets.symmetric(horizontal: 16, vertical: 20),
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
          onPressed: () {
            if (!isCitySelected) {
              Fluttertoast.showToast(msg: "Please select city");
              return;
            }
            _isLoading
                ? null
                : Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => BottomBarScreen(),
                    ));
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
    );
  }
}

Widget _buildInputField({
  required String imagePath,
  required String hintText,
  String? trailingImagePath,
  VoidCallback? onTap,
}) {
  return TextField(
    readOnly: true,
    onTap: onTap,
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

class LocationData {
  final String name;
  final double latitude;
  final double longitude;
  final String postcode;
  final String city;
  final String country;

  LocationData({
    required this.name,
    required this.latitude,
    required this.longitude,
    required this.postcode,
    required this.city,
    required this.country,
  });
}
