import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import 'package:letz_go/widget/skelaton_widget.dart';

class TermsConditionScreen extends StatefulWidget {
  const TermsConditionScreen({super.key});

  @override
  State<TermsConditionScreen> createState() => _TermsConditionScreenState();
}

class _TermsConditionScreenState extends State<TermsConditionScreen> {
         
  final primaryTitleColor = const Color(0xFF21A800);

  String content = "";

  bool isLoading = true;

  void getData() async {
    setState(() {
      isLoading = true;
    });

    try {
      final response = await http.get(
        Uri.parse("https://letzgo.sdssoftltd.co.uk/api/cms/2"),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        print(data);
        content = data['data']['description'] ?? "No privacy policy found.";
      } else {
        content =
            "Unable to fetch privacy policy at the moment.\nPlease try again later.";
      }
    } catch (e) {
      content =
          "Something went wrong while fetching the privacy policy.\nCheck your internet connection and try again.";
    }

    setState(() {
      isLoading = false;
    });
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        title: Text(
           "Terms & Conditions",
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w400,
            color: primaryTitleColor,
          ),
          textAlign: TextAlign.center,
        ),
        leading: Icon(Icons.arrow_back, color: primaryTitleColor, size: 32),
        elevation: 1,
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(2), // height of the bottom line
          child: Container(
            color: Color(0xFFBDFFAB), // your green color
            height: 1,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(27.0),
          child: isLoading
              ? const SkeletonBox(
                  height: 800,
                )
              : Column(
                  spacing: 16,
                  children: [
                    Text(
                      content,
                      softWrap: true,
                      style:
                          TextStyle(fontSize: 14, fontWeight: FontWeight.w400),
                    ),
                    // Text(
                    //   "Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ",
                    //   softWrap: true,
                    //   style: TextStyle(fontSize: 14, fontWeight: FontWeight.w400),
                    // ),
                  ],
                ),
        ),
      ),
    );
  }
}
