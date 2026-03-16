import 'package:flutter/material.dart';
import 'package:movies/ui/utils/app_assets.dart';
import 'package:movies/ui/utils/app_colors.dart';
import 'package:movies/ui/utils/app_styles.dart';
import 'package:movies/widgets/app_text_field.dart';
import 'package:movies/widgets/custom_button.dart';

class ForgetPasswordScreen extends StatelessWidget {
  const ForgetPasswordScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      appBar: AppBar(
        backgroundColor: AppColors.black,
        leading: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: Icon(
            Icons.keyboard_backspace,
            color: AppColors.yellow,
            size: 30,
          ),
        ),
        title: Text("Forget Password", style: AppTextStyles.yellow20SemiBold),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Column(
          children: [
            Center(
              child: Image.asset(
                AppAssets.forgotPassword,
                height: 420,
                width: 420,
              ),
            ),
            SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.all(12),
              child: AppTextField(
                hint: "Email",
                prefixIcon: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Image.asset(
                    AppAssets.vector,
                    width: 25,
                    height: 20,
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(14),
              child: CustomButton(
                text: "Verify Email",
                textColor: AppColors.black,
                onPress: () {},
              ),
            ),
          ],
        ),
      ),
    );
  }
}
