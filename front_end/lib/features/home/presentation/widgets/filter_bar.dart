import 'package:flutter/material.dart';
import 'package:ta3arof/core/constantse/app_constantce.dart';

class FiltersBar extends StatefulWidget {
  final List<String> filters;
  final int selectedIndex; // Current selected index (passed from Home widget)
  final ValueChanged<int> onFilterChanged;

  const FiltersBar({
    super.key,
    required this.filters,
    required this.selectedIndex,
    required this.onFilterChanged,
  });

  @override
  State<FiltersBar> createState() => _FiltersBarState();
}

class _FiltersBarState extends State<FiltersBar> {
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.all(AppConstantce.padding),
      child: SingleChildScrollView(
        // Make the list horizontally scrollable
        scrollDirection: Axis.horizontal,
        child: Row(
          children: List.generate(widget.filters.length, (index) {
            return GestureDetector(
              onTap: () {
                widget.onFilterChanged(
                  index,
                ); // Notify Home screen when filter is tapped
              },
              child: Badge(
                offset: Offset(-5, 0),
                backgroundColor: Colors.transparent,

                label: widget.filters[index].toLowerCase().contains('matches')
                    ? Container(
                        padding: EdgeInsets.symmetric(horizontal: 6),
                        decoration: BoxDecoration(
                          color: Colors.green,
                          borderRadius: BorderRadius.circular(7),
                        ),
                        child: FittedBox(
                          child: Text('free', style: TextStyle(fontSize: 10)),
                        ),
                      )
                    : SizedBox(),
                child: AnimatedContainer(
                  duration: Duration(milliseconds: 300),
                  curve: Curves.easeIn,
                  alignment: Alignment.center,
                  padding: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                  decoration: BoxDecoration(
                    color: widget.selectedIndex == index
                        ? theme.cardColor
                        : theme.scaffoldBackgroundColor,
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: Center(
                    child: Text(
                      widget.filters[index],
                      style: theme.textTheme.labelLarge!.copyWith(
                        color: widget.selectedIndex == index
                            ? theme.primaryColor
                            : theme.textTheme.labelSmall!.color,
                      ),
                    ),
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}
