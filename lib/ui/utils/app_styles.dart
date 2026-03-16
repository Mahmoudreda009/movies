import 'package:flutter/material.dart';

import 'app_colors.dart';

abstract final class AppTextStyles{
  static const TextStyle white36Medium = TextStyle(color: AppColors.white, fontWeight: FontWeight.w500, fontSize: 36);
  static  TextStyle white20Regular = TextStyle(color: AppColors.white, fontWeight: FontWeight.w400, fontSize: 20);
  static  TextStyle black20SemiBold = TextStyle(color: AppColors.black, fontWeight: FontWeight.w600, fontSize: 20);
  static  TextStyle white24Bold = TextStyle(color: AppColors.white, fontWeight: FontWeight.w700, fontSize: 24);
  static  TextStyle yellow20SemiBold = TextStyle(color: AppColors.yellow, fontWeight: FontWeight.w600, fontSize: 20);
  static  TextStyle white16Regular =  TextStyle(color:Colors.white,fontWeight: FontWeight.w400, fontSize: 16);
  static  TextStyle yellow14Regular = TextStyle(color: AppColors.yellow, fontWeight: FontWeight.w400, fontSize: 14);
  static  TextStyle black20Regular = TextStyle(color: AppColors.black, fontWeight: FontWeight.w400, fontSize: 20);
  static  TextStyle white14Regular = TextStyle(color: AppColors.white, fontWeight: FontWeight.w400, fontSize: 14);
  static  TextStyle yellow14bold = TextStyle(color: AppColors.yellow, fontWeight: FontWeight.w900, fontSize: 14);
  static  TextStyle yellow20bold = TextStyle(color: AppColors.yellow, fontWeight: FontWeight.w700, fontSize: 20);
}