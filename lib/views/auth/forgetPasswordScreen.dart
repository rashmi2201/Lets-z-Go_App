import 'package:flutter/material.dart';
import 'package:letz_go/views/auth/emailVerificationScreen.dart';

import 'package:google_fonts/google_fonts.dart';

class ForgotPasswordScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFA9F786),
      body: Stack(
        children: [
          Column(
            children: [
              SizedBox(height: 150),
              Expanded(
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius:
                        BorderRadius.vertical(top: Radius.circular(40)),
                  ),
                  padding: EdgeInsets.symmetric(horizontal: 24, vertical: 20),
                  child: Column(
                    children: [
                      SizedBox(height: 40),
                      Text(
                        'Forgot Password',
                        style: GoogleFonts.sansita(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF21A800),
                        ),
                      ),
                      SizedBox(height: 30),
                      SizedBox(height: 16),
                      _buildInputField(
                        imagePath: 'assets/mail.png',
                        hintText: 'Phone Number*',
                      ),
                      SizedBox(height: 30),
                      Container(
                        width: double.infinity,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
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
                            minimumSize: Size(double.infinity, 50),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          onPressed: () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      EmailVerificationScreen(),
                                ));
                          },
                          child: Text(
                            ' Send OTP',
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
            ],
          ),

          // Overlapping Bee Image
          Positioned(
            top: 50,
            left: 0,
            right: 0,
            child: Center(
              child: Image.asset(
                'assets/icon.png',
                height: 150,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInputField({
    required String imagePath,
    required String hintText,
    bool isPassword = false,
  }) {
    return TextField(
      obscureText: isPassword,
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
        suffixIcon: isPassword
            ? Icon(
                Icons.visibility_off_outlined,
                color: Color(0xFF21A800),
              )
            : null,
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: Color(0xFF21A800),
          ),
          borderRadius: BorderRadius.circular(10),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Color(0xFF21A800), width: 2),
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    );
  }
}
