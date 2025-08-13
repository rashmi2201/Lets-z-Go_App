import 'dart:async';
import 'package:flutter/material.dart';
import 'package:letz_go/views/auth/newPasswordScreen.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

class EmailVerificationScreen extends StatefulWidget {
  
  
  @override
  State<EmailVerificationScreen> createState() => _EmailVerificationScreenState();
}

class _EmailVerificationScreenState extends State<EmailVerificationScreen> {
 
  late Timer _mainTimer;
  late Timer _resendTimer;

  int _mainCountdown = 3;
  int _resendCountdown = 90;
  bool _resendAvailable = false;

  String otp = "";

  @override
  void initState() {
    super.initState();
    startMainTimer();
    startResendTimer();
  }

  void startMainTimer() {
    _mainCountdown = 240;
    _mainTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_mainCountdown == 0) {
        timer.cancel();
      } else {
        setState(() {
          _mainCountdown--;
        });
      }
    });
  }

  void startResendTimer() {
    _resendCountdown = 90;
    _resendAvailable = false;

    _resendTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_resendCountdown == 0) {
        timer.cancel();
        setState(() {
          _resendAvailable = true;
        });
      } else {
        setState(() {
          _resendCountdown--;
        });
      }
    });
  }

  String formatSeconds(int seconds) {
    final m = (seconds ~/ 60).toString().padLeft(2, '0');
    final s = (seconds % 60).toString().padLeft(2, '0');
    return "$m:$s";
  }

  @override
  void dispose() {
    _mainTimer.cancel();
    _resendTimer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFA9F786),
      body: Stack(
        children: [
          Column(
            children: [
              const SizedBox(height: 140),
              Expanded(
                child: Container(
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.vertical(top: Radius.circular(40)),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        const SizedBox(height: 40),
                        Text(
                          'OTP Verification',
                          style: GoogleFonts.sansita(
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                            color: const Color(0xFF21A800),
                          ),
                        ),
                        const SizedBox(height: 12),

                        const Text(
                          "We’ve sent a code in your phone\nnumber 77********84",
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 15, color: Colors.black54),
                        ),

                        const SizedBox(height: 6),
                        Text(
                          "This code will expire in ${formatSeconds(_mainCountdown)} s",
                          style: const TextStyle(
                            color: Color(0xFF21A800),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 20),

                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: PinCodeTextField(
                            appContext: context,
                            length: 4,
                            onChanged: (value) {
                              otp = value;
                            },
                            keyboardType: TextInputType.number,
                            pinTheme: PinTheme(
                              shape: PinCodeFieldShape.box,
                              borderRadius: BorderRadius.circular(10),
                              fieldHeight: 60,
                              fieldWidth: 55,
                              activeColor: Colors.blue,
                              selectedColor: Color(0xFF21A800),
                              inactiveColor: Color(0xFF21A800),
                            ),
                          ),
                        ),

                        const SizedBox(height: 30),

                        Container(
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
                              minimumSize: const Size(double.infinity, 50),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => NewPasswordScreen(),
                                ),
                              );
                              if (otp.length == 4) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text('Verifying OTP: $otp')),
                                );
                              }
                            },
                            child: const Text(
                              'Verify Code',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 20),

                        _resendAvailable
                            ? TextButton(
                                onPressed: () {
                                  startMainTimer();
                                  startResendTimer();
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(content: Text('OTP resent!')),
                                  );
                                },
                                child: const Text(
                                  'Resend Code',
                                  style: TextStyle(
                                    color: Color(0xFF21A800),
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              )
                            : Text(
                                'Resend Code in ${formatSeconds(_resendCountdown)}',
                                style: const TextStyle(
                                  color: Colors.black54,
                                ),
                              ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),

          Positioned(
            top: 50,
            left: 0,
            right: 0,
            child: Center(
              child: Image.asset(
                'assets/icon.png',
                height: 140,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
