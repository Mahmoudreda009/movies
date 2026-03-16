import 'package:flutter/material.dart';
import 'package:movies/ui/utils/app_colors.dart';
import '../ui/utils/app_styles.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final Color? textColor;
  final Widget? icon;
  final VoidCallback onPress;
  final bool? isOutLine;
  final TextStyle textStyle;
  final Color? backGroundColor;

  CustomButton({
    super.key,
    required this.text,
    required this.onPress,
    this.textColor,
    this.icon,
    this.isOutLine = false,
    this.textStyle = AppTextStyles.white36Medium,
    this.backGroundColor,
  });

  @override
  Widget build(BuildContext context) {
    final Color effectiveTextColor = textColor ?? AppColors.yellow;

    return ElevatedButton(
      onPressed: onPress,
      style: ElevatedButton.styleFrom(
        backgroundColor: isOutLine == true
            ? Colors.transparent
            : backGroundColor != null
            ? backGroundColor
            : AppColors.yellow,
        elevation: 0,
        padding: const EdgeInsets.symmetric(vertical: 10),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: isOutLine == true
              ? BorderSide(color: effectiveTextColor, width: 2)
              : BorderSide.none,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (icon != null) ...[icon!, const SizedBox(width: 16)],
          Text(
            text,
            style: AppTextStyles.black20SemiBold.copyWith(
              color: effectiveTextColor,
            ),
          ),
        ],
      ),
    );
  }
}
