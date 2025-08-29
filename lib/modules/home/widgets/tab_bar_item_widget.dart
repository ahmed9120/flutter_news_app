import 'package:flutter/material.dart';

import '../models/source_data_model.dart';

class TabBarItemWidget extends StatelessWidget {
  const TabBarItemWidget({
    super.key,
    required this.sourceDetailsModel,
    required this.isSelected,
  });

  final SourceDetailsModel sourceDetailsModel;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    return Text(
      sourceDetailsModel.name,
      style: theme.textTheme.bodyMedium!.copyWith(
        fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
        decoration: isSelected?TextDecoration.underline: TextDecoration.none,
      ),
    );
  }
}
