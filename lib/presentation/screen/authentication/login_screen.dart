import 'package:flutter/material.dart';
import 'package:scube/routes/route_names.dart';
import 'package:scube/utils/constraints.dart';
import 'package:scube/utils/k_images.dart';
import 'package:scube/utils/utils.dart';
import 'package:scube/widget/custom_form.dart';
import 'package:scube/widget/custom_image.dart';
import 'package:scube/widget/custom_text.dart';
import 'package:scube/widget/primary_button.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _isPasswordVisible = false;

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(color: primaryColor),
        child: Column(
          children: [
            // Header Section
            Expanded(
              flex: 2,
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Logo
                    CustomImage(
                      path: KImages.appLogoImage,
                      width: 96.0,
                      height: 98.0,
                    ),
                    Utils.verticalSpace(20.0),
                    CustomText(
                      text: 'SCUBE',
                      fontSize: 24.0,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                    Utils.verticalSpace(6.0),
                    CustomText(
                      text: 'Control & Monitoring System',
                      fontSize: 20.0,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ],
                ),
              ),
            ),

            // Login Form Section
            Expanded(
              flex: 3,
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20),
                  ),
                ),
                child: SingleChildScrollView(
                  padding: Utils.symmetric(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Utils.verticalSpace(32.0),
                      Center(
                        child: CustomText(
                          text: 'Login',
                          fontSize: 24.0,
                          fontWeight: FontWeight.w700,
                          color: textColor,
                        ),
                      ),
                      Utils.verticalSpace(24.0),

                      // Username Field
                      TextFormField(
                        controller: _usernameController,
                        decoration: InputDecoration(
                          hintText: 'Enter username',
                          hintStyle: TextStyle(
                            color: Colors.grey.shade400,
                            fontSize: 14.0,
                          ),
                        ),
                      ),
                      Utils.verticalSpace(12.0),
                      // Password Field
                      TextFormField(
                        controller: _passwordController,
                        obscureText: !_isPasswordVisible,
                        decoration: InputDecoration(
                          hintText: 'Enter password',
                          hintStyle: TextStyle(
                            color: Colors.grey.shade400,
                            fontSize: 14.0,
                          ),

                          suffixIcon: IconButton(
                            icon: Icon(
                              _isPasswordVisible
                                  ? Icons.visibility
                                  : Icons.visibility_off,
                              color: Colors.grey.shade600,
                              size: 20,
                            ),
                            onPressed: () {
                              setState(() {
                                _isPasswordVisible = !_isPasswordVisible;
                              });
                            },
                          ),
                        ),
                      ),

                      // Forgot Password
                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton(
                          onPressed: () {
                            // Handle forgot password
                          },
                          child: CustomText(
                            text: 'Forgot password?',
                            fontSize: 12.0,
                            color: sTextColor,
                            fontWeight: FontWeight.w500,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ),

                      Utils.verticalSpace(16.0),

                      // Login Button
                      PrimaryButton(
                        text: "Login",
                        onPressed: () {
                          print('Login pressed');
                          Navigator.pushNamed(context, RouteNames.scmScreen);
                        },
                      ),

                      Utils.verticalSpace(16.0),

                      // Register Link
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CustomText(
                            text: "Don't have any account? ",
                            fontSize: 12.0,
                            color: sTextColor,
                          ),
                          GestureDetector(
                            onTap: () {
                              // Handle register
                            },
                            child: CustomText(
                              text: 'Register Now',
                              fontSize: 14.0,
                              color: primaryColor,
                              fontWeight: FontWeight.w500,
                            ),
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
      ),
    );
  }
}
