
import 'package:booknest_exam/controller/signup_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';


class SignupScreen extends StatelessWidget {
  SignupScreen({super.key});

  final controller = Get.put(SignupController());

  final Color purple = const Color(0xff6552B8);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF7F6FA),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: constraints.maxHeight,
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 22,
                  ),
                  child: Column(
                    mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [
                      Column(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 30),

                          // Back Button
                          GestureDetector(
                            onTap: () {
                              if (!controller.isLoading.value) {
                                Get.back();
                              }
                            },
                            child: Container(
                              height: 38,
                              width: 38,
                              decoration: const BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.arrow_back,
                                size: 20,
                              ),
                            ),
                          ),

                          const SizedBox(height: 22),

                          // Heading
                          Text(
                            'Create account',
                            style: GoogleFonts.poppins(
                              fontSize: 25,
                              fontWeight: FontWeight.bold,
                              color: const Color(0xff20202A),
                            ),
                          ),

                          Text(
                            'Join BookNest and save the books you love.',
                            style: GoogleFonts.poppins(
                              fontSize: 12,
                              color: Colors.grey,
                            ),
                          ),

                          const SizedBox(height: 24),

                          // Full Name
                          customTextField(
                            label: 'Full name',
                            hint: 'Enter your full name',
                            icon: Icons.person_outline,
                            textController:
                                controller.nameController,
                          ),

                          const SizedBox(height: 14),

                          // Email
                          customTextField(
                            label: 'Email',
                            hint: 'Enter your email',
                            icon: Icons.mail_outline,
                            textController:
                                controller.emailController,
                            keyboardType:
                                TextInputType.emailAddress,
                          ),

                          const SizedBox(height: 14),

                          // Password
                          Obx(
                            () => customTextField(
                              label: 'Password',
                              hint: 'At least 6 characters',
                              icon: Icons.lock_outline,
                              textController:
                                  controller.passwordController,
                              obscureText:
                                  controller.hidePassword.value,
                              suffixIcon: IconButton(
                                icon: Icon(
                                  controller.hidePassword.value
                                      ? Icons.visibility_outlined
                                      : Icons.visibility_off_outlined,
                                  size: 20,
                                ),
                                onPressed: () {
                                  controller.hidePassword.toggle();
                                },
                              ),
                            ),
                          ),

                          const SizedBox(height: 14),

                          // Confirm Password
                          Obx(
                            () => customTextField(
                              label: 'Confirm password',
                              hint: 'Re-enter your password',
                              icon: Icons.lock_outline,
                              textController: controller
                                  .confirmPasswordController,
                              obscureText: controller
                                  .hideConfirmPassword.value,
                              suffixIcon: IconButton(
                                icon: Icon(
                                  controller
                                          .hideConfirmPassword.value
                                      ? Icons.visibility_outlined
                                      : Icons.visibility_off_outlined,
                                  size: 20,
                                ),
                                onPressed: () {
                                  controller.hideConfirmPassword
                                      .toggle();
                                },
                              ),
                            ),
                          ),

                          const SizedBox(height: 24),

                          // Signup Button
                          Obx(
                            () => GestureDetector(
                              onTap: controller.isLoading.value
                                  ? null
                                  : () {
                                      FocusScope.of(context)
                                          .unfocus();

                                      controller.register();
                                    },
                              child: Container(
                                height: 50,
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  color: purple,
                                  borderRadius:
                                      BorderRadius.circular(12),
                                ),
                                child: Center(
                                  child: controller.isLoading.value
                                      ? const SizedBox(
                                          height: 22,
                                          width: 22,
                                          child:
                                              CircularProgressIndicator(
                                            color: Colors.white,
                                            strokeWidth: 2,
                                          ),
                                        )
                                      : Text(
                                          'Sign Up',
                                          style: GoogleFonts.poppins(
                                            color: Colors.white,
                                            fontSize: 15,
                                            fontWeight:
                                                FontWeight.w600,
                                          ),
                                        ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),

                      // Bottom Login Text
                      Padding(
                        padding: const EdgeInsets.only(
                          top: 40,
                          bottom: 30,
                        ),
                        child: Center(
                          child: Wrap(
                            alignment: WrapAlignment.center,
                            children: [
                              Text(
                                'Already have an account? ',
                                style: GoogleFonts.poppins(
                                  fontSize: 12,
                                  color: Colors.grey,
                                ),
                              ),

                              GestureDetector(
                                onTap: () {
                                  if (!controller.isLoading.value) {
                                    Get.back();
                                  }
                                },
                                child: Text(
                                  'Login',
                                  style: GoogleFonts.poppins(
                                    fontSize: 12,
                                    color: purple,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  // Reusable TextField
  Widget customTextField({
    required String label,
    required String hint,
    required IconData icon,
    required TextEditingController textController,
    bool obscureText = false,
    Widget? suffixIcon,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: 13,
            fontWeight: FontWeight.w500,
          ),
        ),

        const SizedBox(height: 6),

        TextFormField(
          controller: textController,
          obscureText: obscureText,
          keyboardType: keyboardType,
          style: GoogleFonts.poppins(
            fontSize: 13,
          ),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: GoogleFonts.poppins(
              fontSize: 13,
              color: Colors.grey,
            ),
            prefixIcon: Icon(
              icon,
              size: 20,
            ),
            suffixIcon: suffixIcon,
            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.all(14),

            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color: Colors.grey.shade200,
              ),
            ),

            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color: purple,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
