import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:hungry/core/constants/app_colors.dart';
import 'package:hungry/core/constants/assets_manager.dart';
import 'package:hungry/core/constants/styles.dart';
import 'package:hungry/core/network/api_error.dart';
import 'package:hungry/core/widgets/custom_button.dart';
import 'package:hungry/core/widgets/custom_snack.dart';
import 'package:hungry/core/widgets/custom_textfield.dart';
import 'package:hungry/features/auth/data/auth_repo.dart';
import 'package:hungry/features/auth/presentation/view/login_view.dart';
import 'package:hungry/nav_bar.dart';

class SignupView extends StatefulWidget {
  const SignupView({super.key});

  @override
  State<SignupView> createState() => _SignupViewState();
}

class _SignupViewState extends State<SignupView> {
  TextEditingController usernameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  bool isLoading = false;
  final FocusNode _usernameFocus = FocusNode();
  final FocusNode _emailFocus = FocusNode();
  final FocusNode _passwordFocus = FocusNode();

  AuthRepo authRepo = AuthRepo();

  @override
  void dispose() {
    usernameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    _usernameFocus.dispose();
    _emailFocus.dispose();
    _passwordFocus.dispose();
    super.dispose();
  }

  Future<void> signup() async {
    if (formKey.currentState!.validate()) {
      // Hide keyboard before signup
      FocusScope.of(context).unfocus();

      setState(() => isLoading = true);
      try {
        final user = await authRepo.signup(
          usernameController.text.trim(),
          emailController.text.trim(),
          passwordController.text.trim(),
        );
        if (user != null) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => NavBar()),
          );
        }
        setState(() => isLoading = false);
      } catch (e) {
        setState(() => isLoading = false);
        String errorMsg = 'Error in Register';
        if (e is ApiError) {
          errorMsg = e.message;
        }
        ScaffoldMessenger.of(context).showSnackBar(customSnack(errorMsg));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: GestureDetector(
        onTap: () {
          FocusScope.of(context).unfocus();
        },
        child: Scaffold(
          backgroundColor: Colors.white,
          body: SafeArea(
            child: SingleChildScrollView(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).viewInsets.bottom + 20,
              ),
              child: Center(
                child: Form(
                  key: formKey,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Gap(80),
                      SvgPicture.asset(
                        AssetsManager.logo,
                        colorFilter: ColorFilter.mode(
                          AppColors.primaryColor,
                          BlendMode.srcATop,
                        ),
                      ),
                      const Gap(10),
                      Text(
                        "Welcome to our food app",
                        style: getBodyTextStyle(),
                      ),
                      const Gap(40),
                      Container(
                        margin: const EdgeInsets.symmetric(horizontal: 16),
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          color: AppColors.primaryColor,
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: Column(
                          children: [
                            const Gap(15),
                            CustomTextfield(
                              hint: "Username",
                              isPassword: false,
                              controller: usernameController,
                            ),
                            const Gap(20),
                            CustomTextfield(
                              hint: "Email",
                              isPassword: false,
                              controller: emailController,
                            ),
                            const Gap(20),
                            CustomTextfield(
                              hint: "Password",
                              isPassword: true,
                              controller: passwordController,
                            ),
                            const Gap(30),
                            isLoading
                                ? CircularProgressIndicator(color: Colors.white)
                                : CustomButton(
                                  height: 55,
                                  text: 'Sign Up',
                                  textStyle: getBodyTextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                  onPressed: signup,
                                ),
                            const Gap(10),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  "I have an account?",
                                  style: getSmallTextStyle(color: Colors.white),
                                ),
                                TextButton(
                                  onPressed: () {
                                    Navigator.pushReplacement(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) {
                                          return LoginView();
                                        },
                                      ),
                                    );
                                  },
                                  child: Text(
                                    "LogIn",
                                    style: getSmallTextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
