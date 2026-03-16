import 'package:carousel_slider/carousel_slider.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:movies/helpers/firebase_user.dart';
import 'package:movies/models/user_dm.dart';
import 'package:movies/screens/dashboard_screen.dart';
import 'package:movies/ui/utils/app_assets.dart';
import 'package:movies/ui/utils/app_colors.dart';
import 'package:movies/ui/utils/app_dialogs.dart';
import 'package:movies/ui/utils/app_routes.dart';
import 'package:movies/ui/utils/app_styles.dart';
import 'package:movies/widgets/app_text_field.dart';
import 'package:movies/widgets/custom_button.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  TextEditingController emailController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController phoneNumberController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  int currentIndex = 0;

  final List<String> gamerImages = [
    AppAssets.gamer1,
    AppAssets.gamer2,
    AppAssets.gamer3,
    AppAssets.gamer4,
    AppAssets.gamer5,
    AppAssets.gamer6,
    AppAssets.gamer7,
    AppAssets.gamer8,
    AppAssets.gamer9,
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AppBar(
                  backgroundColor: AppColors.black,
                  leading: GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Icon(
                      Icons.keyboard_backspace,
                      color: AppColors.yellow,
                      size: 30,
                    ),
                  ),
                  title: Text(
                    "Register",
                    style: AppTextStyles.yellow20SemiBold,
                  ),
                  centerTitle: true,
                ),
                SizedBox(height: 16),
                CarouselSlider(
                  options: CarouselOptions(
                    height: 160,
                    viewportFraction: 0.4,
                    enableInfiniteScroll: true,
                    enlargeCenterPage: true,
                    enlargeStrategy: CenterPageEnlargeStrategy.scale,
                    enlargeFactor: 0.4,
                    onPageChanged: (index, reason) {
                      setState(() {
                        currentIndex = index;
                      });
                    },
                  ),
                  items: List.generate(
                    gamerImages.length,
                    (index) => Image.asset(gamerImages[index]),
                  ),
                ),
                SizedBox(height: 16),
                Text(
                  "Avatar",
                  style: AppTextStyles.white20Regular,
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 16),
                AppTextField(
                  hint: "Name",
                  prefixIcon: Image.asset(
                    AppAssets.name,
                    width: 25,
                    height: 30,
                  ),
                  controller: nameController,
                ),
                SizedBox(height: 16),
                AppTextField(
                  hint: "Email",
                  prefixIcon: Image.asset(
                    AppAssets.vector,
                    width: 25,
                    height: 30,
                  ),
                  controller: emailController,
                ),
                SizedBox(height: 16),
                AppTextField(
                  hint: "Password",
                  prefixIcon: Image.asset(
                    AppAssets.lock,
                    width: 25,
                    height: 30,
                  ),
                  suffixIcon: Image.asset(AppAssets.eye, width: 25, height: 25),
                  controller: passwordController,
                  isPasswordField: true,
                ),
                SizedBox(height: 16),
                AppTextField(
                  hint: "Confirm your password",
                  prefixIcon: Image.asset(
                    AppAssets.lock,
                    width: 25,
                    height: 30,
                  ),
                  suffixIcon: Image.asset(AppAssets.eye, width: 25, height: 25),
                  controller: passwordController,
                  isPasswordField: true,
                ),
                SizedBox(height: 16),
                AppTextField(
                  hint: "Phone Number",
                  prefixIcon: Image.asset(
                    AppAssets.phone,
                    width: 25,
                    height: 30,
                  ),
                  controller: phoneNumberController,
                ),
                SizedBox(height: 16),
                buildRegisterButton(),
                SizedBox(height: 16),
                InkWell(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: "Already have account? ",
                          style: AppTextStyles.white16Regular,
                        ),
                        TextSpan(
                          text: "Log in",
                          style: AppTextStyles.yellow14bold,
                        ),
                      ],
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  CustomButton buildRegisterButton() => CustomButton(
    text: "Create Account",
    textColor: AppColors.black,
    onPress: () async {
      String selectedImage = gamerImages[currentIndex];

      try {
        showLoading(context);

        final credential = await FirebaseAuth.instance
            .createUserWithEmailAndPassword(
              email: emailController.text,
              password: passwordController.text,
            );

        UserDM user = UserDM(
          id: credential.user!.uid,
          name: nameController.text,
          phoneNumber: phoneNumberController.text,
          email: emailController.text,
          image: selectedImage,
        );

        await FirebaseUserUtils.addUser(user);

        UserDM.currentUser = user;

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (BuildContext context) =>
                DashboardScreen(pageIndex: 0),
          ),
        );
      } on FirebaseAuthException catch (e) {
        Navigator.pop(context);

        String message = "";

        if (e.code == 'weak-password') {
          message = 'Password is too weak';
        } else if (e.code == 'email-already-in-use') {
          message = 'Email already exists';
        } else {
          message = "Something went wrong";
        }

        showMessage(context, message, title: "Error", posButtonText: "ok");
      }
    },
  );
}
