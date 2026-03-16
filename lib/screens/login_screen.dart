import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:movies/screens/dashboard_screen.dart';
import 'package:movies/ui/utils/app_assets.dart';
import 'package:movies/ui/utils/app_colors.dart';
import 'package:movies/ui/utils/app_routes.dart';
import 'package:movies/ui/utils/app_styles.dart';
import 'package:movies/widgets/app_text_field.dart';
import 'package:movies/widgets/custom_button.dart';
import 'package:movies/widgets/google_auth.dart';
import 'package:movies/models/user_dm.dart';
import 'package:movies/helpers/firebase_user.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  bool isLoading = false;
  bool isEnglish = true;
  Future<void> login() async {
    String email = emailController.text.trim();
    String password = passwordController.text.trim();

    if (email.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please enter email and password")),
      );
      return;
    }

    try {
      setState(() => isLoading = true);

      final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      String uid = credential.user!.uid;

      UserDM? user = await FirebaseUserUtils.readUser(uid);

      if (user == null) {
        user = UserDM(
          id: uid,
          name: credential.user!.displayName ?? "",
          email: credential.user!.email ?? "",
          phoneNumber: "",
          image: "",
        );

        await FirebaseUserUtils.addUser(user);
      }

      UserDM.currentUser = user;

      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => DashboardScreen(pageIndex: 0)),
      );
    } on FirebaseAuthException catch (e) {
      String message;

      switch (e.code) {
        case "user-not-found":
          message = "No account found with this email";
          break;
        case "wrong-password":
          message = "Incorrect password";
          break;
        case "invalid-email":
          message = "Invalid email format";
          break;
        case "invalid-credential":
          message = "Invalid email or password";
          break;
        default:
          message = "Login failed. Please try again";
      }

      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(message)));
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(e.toString())));
      }
    } finally {
      if (mounted) {
        setState(() => isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Center(
                  child: Image.asset(
                    AppAssets.group44,
                    height: 220,
                    width: 220,
                  ),
                ),
                const SizedBox(height: 16),
                AppTextField(
                  controller: emailController,
                  hint: "Email",
                  prefixIcon: Image.asset(
                    AppAssets.vector,
                    width: 25,
                    height: 20,
                  ),
                ),
                const SizedBox(height: 16),
                AppTextField(
                  controller: passwordController,
                  hint: "Password",
                  prefixIcon: Image.asset(
                    AppAssets.lock,
                    width: 25,
                    height: 20,
                  ),

                  suffixIcon: Image.asset(AppAssets.eye, width: 25, height: 20),
                  isPasswordField: true,
                ),
                const SizedBox(height: 12),
                InkWell(
                  onTap: () {
                    Navigator.push(context, AppRoutes.forgetPassword);
                  },
                  child: Text(
                    "Forget Password?",
                    textAlign: TextAlign.end,
                    style: AppTextStyles.yellow14Regular,
                  ),
                ),
                const SizedBox(height: 20),
                isLoading
                    ? const Center(
                        child: CircularProgressIndicator(
                          color: Color(0xFFFFBB3B),
                        ),
                      )
                    : CustomButton(
                        text: "Login",
                        textColor: Colors.black,
                        onPress: login,
                      ),
                const SizedBox(height: 20),
                InkWell(
                  onTap: () {
                    Navigator.push(context, AppRoutes.register);
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Don’t have an account ?",
                        style: AppTextStyles.white14Regular,
                      ),
                      Text(" Create One", style: AppTextStyles.yellow14bold),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "_______ OR _______",
                      style: AppTextStyles.yellow14Regular,
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                CustomButton(
                  text: "Login with Google",
                  textColor: AppColors.black,
                  onPress: () async {
                    try {
                      final userCredential = await signInWithGoogle();
                      if (userCredential != null && context.mounted) {
                        var userDM = await FirebaseUserUtils.readUser(
                          userCredential.user!.uid,
                        );
                        if (userDM != null) {
                          UserDM.currentUser = userDM;
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (BuildContext context) =>
                                  DashboardScreen(pageIndex: 0),
                            ),
                          );
                        }
                      }
                    } catch (e) {
                      debugPrint("Google Login Error: $e");
                    }
                  },
                  textStyle: TextTheme.of(
                    context,
                  ).bodyMedium!.copyWith(color: Colors.white),
                  icon: SizedBox(
                    height: 24,
                    width: 24,
                    child: Image.asset(AppAssets.google),
                  ),
                ),
                const SizedBox(height: 20),

                Center(
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        isEnglish = !isEnglish;
                      });
                    },
                    child: Container(
                      width: 100,
                      height: 48,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(30),
                        border: Border.all(
                          color: const Color(0xFFFFBB3B),
                          width: 3,
                        ),
                      ),
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 6),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                _buildFlagIcon(AppAssets.LR),
                                _buildFlagIcon(AppAssets.EG),
                              ],
                            ),
                          ),

                          AnimatedAlign(
                            duration: const Duration(milliseconds: 300),
                            curve: Curves.easeInOut,
                            alignment: isEnglish
                                ? Alignment.centerLeft
                                : Alignment.centerRight,
                            child: Container(
                              width:
                                  50,
                              height: 48,
                              decoration: BoxDecoration(
                                color: const Color(0xFFFFBB3B),
                                borderRadius: BorderRadius.circular(30),
                              ),
                              child: Center(
                                child: _buildFlagIcon(
                                  isEnglish ? AppAssets.LR : AppAssets.EG,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFlagIcon(String assetPath) {
    return Container(
      width: 34,
      height: 34,
      decoration: const BoxDecoration(shape: BoxShape.circle),
      child: ClipOval(child: Image.asset(assetPath, fit: BoxFit.cover)),
    );
  }
}
