import 'package:finalproject/view_model/utils/app_assets.dart';
import 'package:finalproject/view_model/utils/app_colors.dart';
import 'package:finalproject/view_model/utils/app_functions.dart';
import 'package:finalproject/view_model/utils/app_textstyle.dart';
import 'package:finalproject/view_model/utils/app_variables.dart';
import 'package:flutter/material.dart';

class CategoryChips extends StatelessWidget {
  final VoidCallback onChanged;

  const CategoryChips({super.key, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 46,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: AppAssets.categories.length,
        separatorBuilder: (_, _) => const SizedBox(width: 10),
        itemBuilder: (context, i) {
          final category = AppAssets.categories[i];
          final selected = category == AppVariables.selectedCategory;
          return GestureDetector(
            onTap: () {
              AppFunctions.selectCategory(category);
              onChanged();
            },
            child: Container(
              alignment: Alignment.center,
              padding: const EdgeInsets.symmetric(horizontal: 22),
              decoration: BoxDecoration(
                color: selected ? AppColors.redColor : AppColors.whiteColor,
                borderRadius: BorderRadius.circular(25),
              ),
              child: Text(
                category,
                style: selected
                    ? AppTextstyle.selectedChipStyle
                    : AppTextstyle.unselectedChipStyle,
              ),
            ),
          );
        },
      ),
    );
  }
}
