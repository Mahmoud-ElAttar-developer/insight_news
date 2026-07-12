import 'package:flutter/material.dart';
import 'package:insight_news/Core/Utiles/app_colors.dart';

void showErrorText(BuildContext context, String text) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(text, style: Theme.of(context).textTheme.displaySmall),
      backgroundColor: AppColors.greyColor,
    ),
  );
}
