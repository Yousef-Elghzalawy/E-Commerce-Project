import 'package:finalproject/model/feature_model.dart';
import 'package:finalproject/view/screens/product_details_screen/components/feature_widget.dart';
import 'package:finalproject/view_model/utils/app_assets.dart';
import 'package:finalproject/view_model/utils/app_textstyle.dart';
import 'package:flutter/material.dart';

class DescriptionWidget extends StatelessWidget {
  final String description;
  final List<FeatureModel> features;

  const DescriptionWidget({
    super.key,
    required this.description,
    required this.features,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(AppAssets.aboutProductText,
            style: AppTextstyle.detailsSectionStyle),
        const SizedBox(height: 8),
        Text(description, style: AppTextstyle.detailsDescriptionStyle),
        if (features.isNotEmpty) ...[
          const SizedBox(height: 20),
          SizedBox(
            height: 100, // fixed height: all boxes are the same size
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (int i = 0; i < features.length; i++) ...[
                  if (i > 0) const SizedBox(width: 10), // gap between boxes
                  Expanded(child: FeatureWidget(feature: features[i])),
                ],
              ],
            ),
          ),
        ],
      ],
    );
  }
}
