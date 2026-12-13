import 'package:finalproject/view_model/utils/app_colors.dart';
import 'package:flutter/material.dart';

class AppTextstyle {
  static const TextStyle authTitle = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.bold,
    color: AppColors.text,
  );
  static const TextStyle authSubtitle = TextStyle(fontSize: 14, color: AppColors.text);
  static const TextStyle authButton = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: Colors.white,
  );
  static const TextStyle authLink = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.bold,
    color: AppColors.primary,
  );
  static const TextStyle appBarStyle = TextStyle(
      color: AppColors.whiteColor, fontSize: 24, fontWeight: FontWeight.bold);

  static const TextStyle searchHintStyle =
  TextStyle(color: AppColors.greyColor, fontSize: 16);
  static const TextStyle searchTextStyle =
  TextStyle(color: AppColors.blackColor, fontSize: 16);
  static const TextStyle selectedChipStyle = TextStyle(
      color: AppColors.whiteColor, fontSize: 16, fontWeight: FontWeight.bold);
  static const TextStyle unselectedChipStyle =
  TextStyle(color: AppColors.blackColor, fontSize: 16);
  static const TextStyle productNameStyle = TextStyle(
      color: AppColors.blackColor, fontSize: 18, fontWeight: FontWeight.bold);
  static const TextStyle productPriceStyle = TextStyle(
      color: AppColors.redColor, fontSize: 22, fontWeight: FontWeight.bold);
  static const TextStyle productRatingStyle =
  TextStyle(color: AppColors.greyColor, fontSize: 14);
  static const TextStyle navSelectedStyle =
  TextStyle(color:AppColors.redColor,fontSize: 13, fontWeight: FontWeight.bold);
  static const TextStyle navUnselectedStyle = TextStyle(fontSize: 13);
  static const TextStyle emptyStyle = TextStyle(
      color: AppColors.whiteColor, fontSize: 22, fontWeight: FontWeight.bold);
  static const TextStyle detailsNameStyle = TextStyle(
      color: AppColors.blackColor, fontSize: 26, fontWeight: FontWeight.bold);
  static const TextStyle detailsRatingStyle =
  TextStyle(color: AppColors.blackColor, fontSize: 15);
  static const TextStyle detailsSupplierStyle =
  TextStyle(color: AppColors.descriptionColor, fontSize: 15);
  static const TextStyle detailsPriceStyle = TextStyle(
      color: AppColors.redColor, fontSize: 32, fontWeight: FontWeight.bold);
  static const TextStyle detailsSectionStyle = TextStyle(
      color: AppColors.blackColor, fontSize: 20, fontWeight: FontWeight.bold);
  static const TextStyle detailsDescriptionStyle =
  TextStyle(color: AppColors.descriptionColor, fontSize: 16, height: 1.4);
  static const TextStyle detailsFeatureStyle =
  TextStyle(color: AppColors.blackColor, fontSize: 13);
  static const TextStyle quantityLabelStyle = TextStyle(
      color: AppColors.blackColor, fontSize: 18, fontWeight: FontWeight.bold);
  static const TextStyle quantityValueStyle = TextStyle(
    color: AppColors.blackColor, fontSize: 18, fontWeight: FontWeight.w500);
  static const TextStyle addToCartButtonStyle = TextStyle(
      color: AppColors.whiteColor, fontSize: 18, fontWeight: FontWeight.bold);
}
