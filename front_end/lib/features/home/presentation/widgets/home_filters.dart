import 'package:flutter/material.dart';
import 'package:ta3arof/features/home/presentation/widgets/filter_bar.dart';

class HomeFilters extends StatelessWidget {
  final PageController pageController;
  final List<String> filters;
  final ValueChanged<int> value;
  final int selectedIndex;
  const HomeFilters({
    super.key,
    required this.value,
    required this.selectedIndex,
    required this.pageController,
    required this.filters,
  });

  @override
  Widget build(BuildContext context) {
    return FiltersBar(
      filters: filters,
      selectedIndex: selectedIndex, // Pass the selected index to the FiltersBar
      onFilterChanged: (index) {
        value(index);
        pageController.jumpToPage(
          index,
        ); // Navigate to the corresponding page when a filter is selected
      },
    );
  }
}
