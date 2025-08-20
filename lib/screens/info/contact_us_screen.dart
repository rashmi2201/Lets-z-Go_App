import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:letz_go/widget/skelaton_widget.dart';

class ContactUsScreen extends StatefulWidget {
  const ContactUsScreen({super.key});

  @override
  State<ContactUsScreen> createState() => _ContactUsScreenState();
}

class _ContactUsScreenState extends State<ContactUsScreen> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final Color borderColor = const Color(0xFF6CD551);

  final phoneController = TextEditingController(text: "+91 9876543210");
  final emailController = TextEditingController(text: "support@example.com");
  final nameController = TextEditingController();
  final contactController = TextEditingController();
  final messageController = TextEditingController();
  final primaryTitleColor = const Color(0xFF21A800);
  bool isLoading = true;

  void getData() async {
    setState(() {
      isLoading = true;
    });

    final response = await http.get(
      Uri.parse("https://letzgo.sdssoftltd.co.uk/api/cms/1"),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      phoneController.text = data['data']['phone'] ?? '';
      emailController.text = data['data']['email'] ?? '';
    } else {
      // handle error if needed
      phoneController.text = '';
      emailController.text = '';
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
  void dispose() {
    phoneController.dispose();
    emailController.dispose();
    nameController.dispose();
    contactController.dispose();
    messageController.dispose();
    super.dispose();
  }

  Future onSubmit() async {
    final url = Uri.parse("");
    try {
      showCustomLoading(context, "sending message...");
      final response = await http.post(
        url,
        body: {
          "name": nameController.text.trim(),
          "phone": phoneController.text.trim(),
          "message": messageController.text.trim(),
        },
      );

      if (response.statusCode == 200) {}
      Navigator.pop(context);
    } catch (e) {
      print(e);
    }
  }

  @override
  Widget build(BuildContext context) {
    final gradient = const LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [Color(0xFF70D752), Color(0xFF21A800)],
    );

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text(
          "Contact Us",
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w400,
            color: primaryTitleColor,
          ),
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
        padding: const EdgeInsets.all(16),
        child: Form(
          key: formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Call Us",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 8),
              isLoading
    ? const SkeletonBox(height: 50)
    : CustomTextField(
        hint: "Phone",
        errorMessage: "",
        controller: phoneController,
        editable: false,
        prefix: iconPrefix("assets/user-icon.png"),
      ),
              const SizedBox(height: 20),
              const Text(
                "Email Us",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 8),
              isLoading
    ? const SkeletonBox(height: 50)
    : CustomTextField(
        hint: "Email",
        errorMessage: "Please enter your email",
        controller: emailController,
        editable: false,
        prefix: iconPrefix("assets/user-icon.png"),
      ),
              const SizedBox(height: 20),
              const Text(
                "Get In Touch",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 8),
              CustomTextField(
                hint: "Full Name",
                errorMessage: "Please enter your full name",
                controller: nameController,
                prefix: iconPrefix("assets/user-icon.png"),
              ),
              const SizedBox(height: 12),
              CustomTextField(
                hint: "Phone Number",
                errorMessage: "Please enter your phone number",
                controller: contactController,
                prefix: iconPrefix("assets/user-icon.png"),
              ),
              const SizedBox(height: 12),
              CustomTextField(
                hint: "Type your message",
                errorMessage: "Please enter your message",
                controller: messageController,
                line: 4,
                prefix: SizedBox(
                  height: 150,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [iconPrefix("assets/user-icon.png")],
                  ),
                ),
                textAlignVertical: TextAlignVertical.top,
              ),
              const SizedBox(height: 40),
              CustomButton(gradient, "Submit Your Message", () async {
                if (formKey.currentState!.validate()) {
                  await onSubmit();
                }
              }),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  /// Prefix icon for text fields
  Widget iconPrefix(String asset) {
    return Padding(
      padding: const EdgeInsets.all(18.0),
      child: Image.asset(asset, height: 24, width: 24),
    );
  }

  /// Custom text field widget
  Widget CustomTextField({
    required String hint,
    required String errorMessage,
    required TextEditingController controller,
    Widget? prefix,
    bool editable = true,
    int line = 1,
    TextAlignVertical textAlignVertical = TextAlignVertical.center,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextFormField(
          controller: controller,
          enabled: editable,
          maxLines: line,
          textAlignVertical: textAlignVertical,
          style: const TextStyle(color: Colors.black),
          validator: (value) {
            if (editable && (value == null || value.trim().isEmpty)) {
              return errorMessage;
            }
            return null;
          },
          decoration: InputDecoration(
            hintStyle: TextStyle(color: Color(0xFFA2A2A2)),
            hintText: hint,
            prefixIcon: prefix,
            prefixIconConstraints: const BoxConstraints(
              minWidth: 48,
              minHeight: 48,
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 14,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(color: borderColor),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(color: primaryTitleColor, width: 2),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(color: borderColor),
            ),
            disabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(color: borderColor.withOpacity(0.5)),
            ),
          ),
        ),
        const SizedBox(height: 4),
      ],
    );
  }

  void showCustomLoading(BuildContext context, String msg) {
    showDialog(
      context: context,
      barrierDismissible: false, // Prevent closing by tapping outside
      builder: (context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                CircularProgressIndicator(
                  color: borderColor,
                ),
                const SizedBox(width: 16),
                Flexible(
                  child: Text(msg, style: const TextStyle(fontSize: 16)),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  /// Custom button widget
  Widget CustomButton(Gradient gradient, String text, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        height: 56,
        decoration: BoxDecoration(
          gradient: gradient,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Center(
          child: Text(
            text,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}

