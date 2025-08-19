import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:letz_go/screens/login/login_view_model.dart';
import 'package:letz_go/screens/signup/create_account_screen.dart';
import 'package:letz_go/views/auth/forgetPasswordScreen.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatefulWidget {
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool _isPasswordVisible = false;
  LoginViewModel? mViewModel;

  @override
  void initState() {
    super.initState();
    mViewModel = Provider.of<LoginViewModel>(context, listen: false);
    mViewModel?.init(context);
  }

  void showCustomSnackbar(String message, {bool isError = true}) {
    final snackBar = SnackBar(
      content: Row(
        children: [
          Icon(
            isError ? Icons.error_outline : Icons.check_circle_outline,
            color: Colors.white,
            size: 24,
          ),
          SizedBox(width: 12),
          Expanded(
            child: Text(
              message,
              style: TextStyle(
                fontSize: 15,
                color: Colors.white,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
      backgroundColor: isError ? Color(0xFFD32F2F) : Color(0xFF388E3C),
      behavior: SnackBarBehavior.floating,
      elevation: 14,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
      ),
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      duration: Duration(seconds: 2),
    );

    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }

  // Future<void> fetchApiData(String email, String password) async {
  //   try {
  //     final response = await http.post(
  //       Uri.parse("https://letzgo.sdssoftltd.co.uk/api/login"),
  //       body: {'email': email, 'password': password},
  //     );
  //
  //     print("Login button clicked");
  //
  //     if (response.statusCode == 200) {
  //       final data = jsonDecode(response.body);
  //       print('Login successful: $data');
  //
  //       if (data['success'] == true) {
  //         showCustomSnackbar("Login successful!", isError: false);
  //
  //         Future.delayed(Duration(seconds: 2), () {
  //           Navigator.push(
  //             context,
  //             MaterialPageRoute(builder: (context) => ChooseCategoriesScreen()),
  //           );
  //         });
  //       } else {
  //         showCustomSnackbar(data['message'] ?? "Login failed.");
  //       }
  //     } else {
  //       print('Login failed with status: ${response.statusCode}');
  //       print('Body: ${response.body}');
  //       showCustomSnackbar("Id and Password is wrong.");
  //     }
  //   } catch (e) {
  //     print('Error occurred: $e');
  //     showCustomSnackbar("Something went wrong. Please check your internet.");
  //   }
  // }



  @override
  Widget build(BuildContext context) {
    mViewModel = Provider.of<LoginViewModel>(context, listen: false);
    return Scaffold(
      backgroundColor: Color(0xFFA9F786),
      body: Stack(
        children: [
          Column(
            children: [
              SizedBox(height: 130),
              Expanded(
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius:
                        BorderRadius.vertical(top: Radius.circular(40)),
                  ),
                  padding: EdgeInsets.symmetric(horizontal: 24, vertical: 20),
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        SizedBox(height: 40),
                        Text(
                          'Log In ',
                          style: GoogleFonts.sansita(
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF21A800),
                          ),
                        ),
                        SizedBox(height: 30),
                        _buildInputField(
                          imagePath: 'assets/mail.png',
                          hintText: 'Email Address*',
                          controller: _emailController,
                        ),
                        SizedBox(height: 16),
                        _buildInputField(
                          imagePath: 'assets/lock.png',
                          hintText: 'Password*',
                          isPassword: true,
                          controller: _passwordController,
                        ),
                        SizedBox(height: 8),
                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => ForgotPasswordScreen(),
                              ),
                            );
                          },
                          child: Align(
                            alignment: Alignment.centerRight,
                            child: Padding(
                              padding: const EdgeInsets.only(right: 8.0),
                              child: Text(
                                'Forgot Password*',
                                style: TextStyle(color: Color(0xFF21A800)),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 30),
                        Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [Color(0xFF70D752), Color(0xFF21A800)],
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
                              // ✅ FIXED VALIDATION
                              final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
                              if (_emailController.text.isEmpty ||
                                  _passwordController.text.isEmpty) {
                                Fluttertoast.showToast(msg: "Email and Password are required");
                                return;
                              }
                              if (!emailRegex.hasMatch(_emailController.text!)) {
                                Fluttertoast.showToast(msg: 'Please enter a valid email address');
                                return;
                              }
                              if(_passwordController.text.length < 6){
                                Fluttertoast.showToast(msg: 'The password field must be at least 6 characters');
                                return;
                              }

                              mViewModel?.onLoginTap(
                                _emailController.text.trim(),
                                _passwordController.text.trim(),
                              );
                            },
                            child: Text(
                              'Log In',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 20),
                        Text(
                          'Or Login With',
                          style: TextStyle(color: Colors.black, fontSize: 15),
                        ),
                        SizedBox(height: 16),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            _buildSocialButton('assets/google.png'),
                            _buildSocialButton('assets/facebook.png'),
                          ],
                        ),
                        SizedBox(height: 30),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text('Don\'t Have An Account? ',
                                style: TextStyle(color: Colors.black)),
                            GestureDetector(
                              onTap: () {
                                Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          CreateAccountScreen(),
                                    ));
                              },
                              child: Text('Sign up',
                                  style: TextStyle(color: Colors.green)),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          Positioned(
            top: 40,
            left: 0,
            right: 0,
            child: Image.asset(
              'assets/icon.png',
              height: 140,
              fit: BoxFit.contain,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInputField({
    required String imagePath,
    required String hintText,
    required TextEditingController controller,
    bool isPassword = false,
    TextInputType keyboardType = TextInputType.text,
    List<TextInputFormatter>? inputFormatters,
  }) {
    return TextField(
      controller: controller,
      obscureText: isPassword ? !_isPasswordVisible : false,
      keyboardType: keyboardType,
      inputFormatters: inputFormatters,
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
            ? IconButton(
                icon: Icon(
                  _isPasswordVisible
                      ? Icons.visibility
                      : Icons.visibility_off_outlined,
                  color: Color(0xFF21A800),
                ),
                onPressed: () {
                  setState(() {
                    _isPasswordVisible = !_isPasswordVisible;
                  });
                },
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

  Widget _buildSocialButton(String assetPath) {
    return Container(
      height: 50,
      width: 150,
      padding: EdgeInsets.all(8),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(12),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade200,
            blurRadius: 5,
            offset: Offset(2, 2),
          ),
        ],
      ),
      child: Image.asset(assetPath),
    );
  }
}
