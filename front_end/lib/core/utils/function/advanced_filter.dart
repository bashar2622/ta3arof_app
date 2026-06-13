import 'package:flutter/material.dart';
import 'package:ta3arof/shared/widgets/advanced_filter.dart';

Future<void> showAdvancedFiltersBottomSheet(BuildContext context) async {
  await showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    showDragHandle: true,
    backgroundColor: Theme.of(context).colorScheme.surface,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
    ),
    builder: (context) {
      return const FiltersBottomSheetContent();
    },
  );
}
