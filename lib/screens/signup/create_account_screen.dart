import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:letz_go/screens/login/login_screen.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:http/http.dart' as http;
import 'package:letz_go/screens/signup/signup_view_model.dart';
import 'package:provider/provider.dart';

class CreateAccountScreen extends StatefulWidget {
  @override
  State<CreateAccountScreen> createState() => _CreateAccountScreenState();
}

class _CreateAccountScreenState extends State<CreateAccountScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _passwordConfirmationController =
      TextEditingController();
  final TextEditingController _mobileController = TextEditingController();

  bool _isPasswordVisible = false;
  bool _isConfirmPasswordVisible = false;
  SignupViewModel? mViewModel;

  @override
  void initState() {
    super.initState();
    mViewModel = Provider.of<SignupViewModel>(context, listen: false);
    mViewModel?.init(context);
  }

  void showCustomSnackbar(String message, {bool isError = true}) {
    final snackBar = SnackBar(
      content: Text(
        message,
        style: TextStyle(color: Colors.white),
      ),
      backgroundColor: isError ? Colors.red : Colors.green,
      duration: Duration(seconds: 3),
      behavior: SnackBarBehavior.floating,
      margin: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      elevation: 10,
    );

    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }

  // Future<void> fetchApiData(String email, String password, String name,
  //     String passwordConfirmation, String mobileNumber) async {
  //   try {
  //     final response = await http.post(
  //       Uri.parse("https://letzgo.sdssoftltd.co.uk/api/register"),
  //       headers: {
  //         'Accept': 'application/json',
  //       },
  //       body: {
  //         'name': name,
  //         'email': email,
  //         'password': password,
  //         'password_confirmation': passwordConfirmation,
  //         'mobile_number': mobileNumber,
  //       },
  //     );
  //
  //     if (response.statusCode == 200) {
  //       final data = jsonDecode(response.body);
  //       if (data['success'] == true) {
  //         showCustomSnackbar("Account created successfully!", isError: false);
  //         Future.delayed(Duration(seconds: 2), () {
  //           Navigator.pushReplacement(
  //             context,
  //             MaterialPageRoute(builder: (_) => LoginScreen()),
  //           );
  //         });
  //       } else {
  //         showCustomSnackbar(data['message'] ?? "Registration failed.");
  //       }
  //     } else if (response.statusCode == 422) {
  //       final data = jsonDecode(response.body);
  //       if (data['errors'] != null) {
  //         final firstError = data['errors'].entries.first.value.first;
  //         showCustomSnackbar(firstError);
  //       } else {
  //         showCustomSnackbar("Invalid input data.");
  //       }
  //     } else {
  //       showCustomSnackbar("Something went wrong. Please try again.");
  //     }
  //   } catch (e) {
  //     showCustomSnackbar("Network error. Please try again.");
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    mViewModel = Provider.of<SignupViewModel>(context);
    return Scaffold(
      backgroundColor: Color(0xFFA9F786),
      body: Stack(
        children: [
          Column(
            children: [
              SizedBox(height: 110),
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
                        SizedBox(height: 60),
                        Text(
                          'Create Account',
                          style: GoogleFonts.sansita(
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF21A800),
                          ),
                        ),
                        SizedBox(height: 30),
                        _buildInputField(
                          imagePath: 'assets/lastname.png',
                          hintText: 'Full Name*',
                          controller: _nameController,
                        ),
                        SizedBox(height: 16),
                        _buildInputField(
                          imagePath: 'assets/mail.png',
                          hintText: 'Email Address*',
                          controller: _emailController,
                        ),
                        SizedBox(height: 16),
                        _buildInputField(
                          imagePath: 'assets/phone-number.png',
                          hintText: 'Phone Number*',
                          controller: _mobileController,
                          inputType: TextInputType.number,
                          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                        ),
                        SizedBox(height: 16),
                        _buildInputField(
                          imagePath: 'assets/lock.png',
                          hintText: 'Password*',
                          isPassword: true,
                          controller: _passwordController,
                        ),
                        SizedBox(height: 16),
                        _buildInputField(
                          imagePath: 'assets/lock.png',
                          hintText: 'Confirm Password*',
                          isPassword: true,
                          controller: _passwordConfirmationController,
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
                              final name = _nameController.text.trim();
                              final email = _emailController.text.trim();
                              final mobile = _mobileController.text.trim();
                              final password = _passwordController.text.trim();
                              final confirmPassword =
                                  _passwordConfirmationController.text.trim();

                              if (name.isEmpty ||
                                  email.isEmpty ||
                                  mobile.isEmpty ||
                                  password.isEmpty ||
                                  confirmPassword.isEmpty) {
                                Fluttertoast.showToast(msg: "Please fill all fields.");
                                return;
                              }
                              final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
                              if (!emailRegex.hasMatch(_emailController.text!)) {
                                Fluttertoast.showToast(msg: 'Please enter a valid email address');
                                return;
                              }

                              if (!RegExp(r'^[0-9]+$').hasMatch(mobile)) {
                                Fluttertoast.showToast(msg:
                                "Mobile number must contain only digits.");
                                return;
                              }

                              if (password != confirmPassword) {
                                Fluttertoast.showToast(msg: "Passwords do not match.");
                                return;
                              }

                              mViewModel?.onSignUpTap(
                                name,
                                email,
                                mobile,
                                password,
                                confirmPassword,
                              );
                            },
                            child: Text(
                              'Create Account',
                              style: TextStyle(
                                fontSize: 18,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 20),
                        Text(
                          'Or Sign In With',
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
                            Text(
                              'Already Have An Account? ',
                              style: TextStyle(color: Colors.black),
                            ),
                            GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) => LoginScreen()),
                                );
                              },
                              child: Text(
                                'Log In',
                                style: TextStyle(
                                  color: Colors.green,
                                ),
                              ),
                            )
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
            top: 30,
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
    required TextEditingController controller,
    bool isPassword = false,
    TextInputType inputType = TextInputType.text,
    List<TextInputFormatter>? inputFormatters,
  }) {
    bool isMainPassword = controller == _passwordController;
    bool isConfirmPassword = controller == _passwordConfirmationController;

    return TextField(
      controller: controller,
      obscureText: isPassword
          ? isMainPassword
              ? !_isPasswordVisible
              : !_isConfirmPasswordVisible
          : false,
      keyboardType: inputType,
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
                  (isMainPassword
                          ? _isPasswordVisible
                          : _isConfirmPasswordVisible)
                      ? Icons.visibility
                      : Icons.visibility_off_outlined,
                  color: Color(0xFF21A800),
                ),
                onPressed: () {
                  setState(() {
                    if (isMainPassword) {
                      _isPasswordVisible = !_isPasswordVisible;
                    } else if (isConfirmPassword) {
                      _isConfirmPasswordVisible = !_isConfirmPasswordVisible;
                    }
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
