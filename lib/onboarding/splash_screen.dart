import 'dart:math';
import 'package:flutter/material.dart';
import 'welcome_screen.dart';

class SplashScreen extends StatefulWidget {
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _slideController;
  late Animation<Offset> _offsetAnimation;

  late AnimationController _wingController;
  late Animation<double> _wingAnimation;

  late AnimationController _flutterController;
  late Animation<Offset> _flutterAnimation;

  bool _hasLanded = false;
  bool _isFlutterDone = false;
  bool _showWings = true;

  @override
  void initState() {
    super.initState();

    Future.delayed(Duration(seconds: 7), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => WelcomeScreen()),
      );
    });

    final random = Random();
    final directions = [
      Offset(-2.0, -2.0),
      Offset(2.0, -2.0),
      Offset(-2.0, 2.0),
      Offset(2.0, 2.0),
      Offset(0.0, -3.0),
      Offset(3.0, 0.0),
      Offset(0.0, 3.0),
      Offset(-3.0, 0.0),
    ];

    final beginOffset = directions[random.nextInt(directions.length)];

    _slideController = AnimationController(
      vsync: this,
      duration: Duration(seconds: 3),
    );

    _offsetAnimation = Tween<Offset>(
      begin: beginOffset,
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _slideController,
      curve: Curves.easeInOut,
    ));

    _slideController.forward();

    _slideController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        setState(() => _hasLanded = true);
        _flutterController.forward();
      }
    });

    _wingController = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 400),
    )..repeat(reverse: true);

    _wingAnimation = Tween<double>(begin: -0.3, end: 0.3).animate(
      CurvedAnimation(parent: _wingController, curve: Curves.easeInOut),
    );

    _flutterController = AnimationController(
      vsync: this,
      duration: Duration(seconds: 1),
    );

    _flutterAnimation = Tween<Offset>(
      begin: Offset.zero,
      end: Offset(0.1, -0.1),
    ).animate(CurvedAnimation(
      parent: _flutterController,
      curve: Curves.easeInOut,
    ));

    _flutterController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        setState(() => _isFlutterDone = true);

        //wings duration
        Future.delayed(Duration(seconds: 2), () {
          if (mounted) {
            _wingController.stop();
            setState(() => _showWings = false);
          }
        });
      }
    });
  }

  @override
  void dispose() {
    _slideController.dispose();
    _wingController.dispose();
    _flutterController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFBDFFAB),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                Image.asset('assets/logo1.png', height: 270),
                SlideTransition(
                  position: _offsetAnimation,
                  child: AnimatedBuilder(
                    animation: _flutterAnimation,
                    builder: (_, __) {
                      final flutterOffset = (_hasLanded && !_isFlutterDone)
                          ? _flutterAnimation.value
                          : Offset.zero;

                      return Transform.translate(
                        offset: Offset(
                          flutterOffset.dx * 38,
                          flutterOffset.dy * 30,
                        ),
                        child: SizedBox(
                          height: 138,
                          width: 150,
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              if (_showWings) ...[
                                // Left Wing

                                Align(
                                  alignment: _isFlutterDone
                                      ? Alignment(-0.40, 0.40)
                                      : Alignment(-0.37, -0.35),
                                  child: AnimatedBuilder(
                                    animation: _wingAnimation,
                                    builder: (_, __) {
                                      return Transform.rotate(
                                        angle: _wingAnimation.value,
                                        alignment: Alignment.topRight,
                                        child: Image.asset(
                                          'assets/wingLeft.png',
                                          height: _isFlutterDone ? 45 : 55,
                                          width: _isFlutterDone ? 45 : null,
                                        ),
                                      );
                                    },
                                  ),
                                ),

                                //  Right Wing
                                Align(
                                  alignment: _isFlutterDone
                                      ? Alignment(0.40, 0.40)
                                      : Alignment(0.28, -0.35),
                                  child: AnimatedBuilder(
                                    animation: _wingAnimation,
                                    builder: (_, __) {
                                      return Transform.rotate(
                                        angle: -_wingAnimation.value,
                                        alignment: Alignment.topLeft,
                                        child: Image.asset(
                                          'assets/wingRight.png',
                                          height: _isFlutterDone ? 45 : 55,
                                          width: _isFlutterDone ? 45 : null,
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ],

                              // Bee Image
                              if (!_isFlutterDone)
                                Image.asset('assets/honeyBeeStanding.png',
                                    height: 150),
                              if (_isFlutterDone)
                                Image.asset('assets/icon2.png', height: 150),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
            SizedBox(height: 100),
          ],
        ),
      ),
    );
  }
}
