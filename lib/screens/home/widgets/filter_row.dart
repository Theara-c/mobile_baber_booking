import 'package:baber_zin_app/theme/app_colors.dart';
import 'package:flutter/material.dart';

class FilterRow extends StatelessWidget {
  final String selectedFilter;
  final ValueChanged<String> onFilterChanged;

  const FilterRow({
    super.key,
    required this.selectedFilter,
    required this.onFilterChanged,
  });

  @override
  Widget build(BuildContext context) {
    final filters = ['All', 'Open now'];

    return Row(
      children: filters.map((filter) {
        final isSelected = selectedFilter == filter;

        return Padding(
          padding: const EdgeInsets.only(right: 10),
          child: ChoiceChip(
            showCheckmark: false,
            label: Text(filter),
            // avatar: isSelected? Icon(Icons.check): SizedBox(),
            selected: isSelected,
            onSelected: (selected) {
              onFilterChanged(filter);
            },
            selectedColor: kAccent,
            backgroundColor: kSurface,
            labelStyle: TextStyle(
              color: isSelected ? kBackground : Colors.grey,
            ),
            side: BorderSide.none,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
          ),
        );
      }).toList(),
    );
  }
}
