import 'package:finalproject/model/feature_model.dart';
import 'package:finalproject/view_model/utils/app_colors.dart';
import 'package:finalproject/view_model/utils/app_textstyle.dart';
import 'package:flutter/material.dart';

class FeatureWidget extends StatelessWidget {
  final FeatureModel feature;

  const FeatureWidget({super.key, required this.feature});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 6),
      decoration: BoxDecoration(
        color: AppColors.lavenderColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(feature.icon, color: AppColors.redColor, size: 26),
          const SizedBox(height: 6),
          Text(
            feature.text,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: AppTextstyle.detailsFeatureStyle,
          ),
        ],
      ),
    );
  }
}
