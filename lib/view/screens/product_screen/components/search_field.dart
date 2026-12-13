import 'package:finalproject/view_model/utils/app_assets.dart';
import 'package:finalproject/view_model/utils/app_colors.dart';
import 'package:finalproject/view_model/utils/app_icons.dart';
import 'package:finalproject/view_model/utils/app_textstyle.dart';
import 'package:finalproject/view_model/utils/app_variables.dart';
import 'package:flutter/material.dart';

class SearchField extends StatelessWidget {
  final VoidCallback onChanged;

  const SearchField({super.key, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
      child: TextField(
        controller: AppVariables.searchController,
        onChanged: (_) => onChanged(),
        style: AppTextstyle.searchTextStyle,
        decoration: InputDecoration(
          filled: true,
          fillColor: AppColors.fieldColor,
          hintText: AppAssets.searchHint,
          hintStyle: AppTextstyle.searchHintStyle,
          prefixIcon: AppIcons.searchIcon,
          contentPadding: const EdgeInsets.symmetric(vertical: 16),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }
}
