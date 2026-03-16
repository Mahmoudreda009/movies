import 'package:flutter/material.dart';
import 'package:movies/ui/utils/app_colors.dart';
import 'package:movies/ui/utils/app_styles.dart';

class AppTextField extends StatefulWidget {
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final String hint;
  final bool isPasswordField;
  final int? maxLines;
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;

  const AppTextField({
    super.key,
    this.prefixIcon,
    this.suffixIcon,
    required this.hint,
    this.isPasswordField = false,
    this.maxLines = 1,
    this.controller,
    this.onChanged,
  });

  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  late bool obscureText;

  @override
  void initState() {
    super.initState();
    obscureText = widget.isPasswordField;
  }

  @override
  Widget build(BuildContext context) {
    var border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(color: AppColors.grey, width: 1),
    );

    return TextField(
      onChanged: widget.onChanged,
      controller: widget.controller,
      maxLines: widget.maxLines,
      obscureText: obscureText,
      style: TextStyle(color: AppColors.white),
      decoration: InputDecoration(
        prefixIcon: widget.prefixIcon != null
            ? Padding(
          padding: const EdgeInsets.all(12),
          child: widget.prefixIcon,
        )
            : null,

        suffixIcon: widget.isPasswordField
            ? IconButton(
          onPressed: () {
            setState(() {
              obscureText = !obscureText;
            });
          },
          icon: widget.suffixIcon ??
              Icon(
                obscureText
                    ? Icons.visibility_off
                    : Icons.visibility,
                color: AppColors.white,
              ),
        )
            : (widget.suffixIcon != null
            ? Padding(
          padding: const EdgeInsets.all(12),
          child: widget.suffixIcon,
        )
            : null),

        hintText: widget.hint,
        hintStyle: AppTextStyles.white16Regular,
        border: border,
        contentPadding:
        const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        focusedBorder: border,
        enabledBorder: border,
        disabledBorder: border,
        focusedErrorBorder: border,
        errorBorder: border,
        fillColor: AppColors.grey,
        filled: true,
      ),
    );
  }
}