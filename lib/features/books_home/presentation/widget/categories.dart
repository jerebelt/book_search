import 'package:book_search/core/util/constants.dart';
import 'package:material_ui/material_ui.dart';

class CategoriesFilter<T extends Enum> extends StatefulWidget {
  final List<T> values;
  final String Function(T) labelBuilder;
  final ValueChanged<List<T>>? onCategoriesSelected;
  final List<T> initialCategories;

  const CategoriesFilter({
    super.key,
    required this.values,
    required this.labelBuilder,
    this.onCategoriesSelected,
    this.initialCategories = const [],
  });

  @override
  State<CategoriesFilter<T>> createState() => _CategoriesFilterState<T>();
}

class _CategoriesFilterState<T extends Enum> extends State<CategoriesFilter<T>> {
  late Set<T> selectedCategories;

  @override
  void initState() {
    super.initState();
    selectedCategories = widget.initialCategories.toSet();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: kDefaultPadding / 2),
      child: SizedBox(
        height: 40,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: kDefaultPadding),
          itemCount: widget.values.length,
          separatorBuilder: (context, index) => const SizedBox(width: 8),
          itemBuilder: (context, index) {
            final category = widget.values[index];
            final label = widget.labelBuilder(category);
            final isSelected = selectedCategories.contains(category);

            return FilterChip(
              label: Text(label),
              selected: isSelected,
              selectedColor: Colors.blueAccent,
              backgroundColor: Colors.grey[200],
              labelStyle: TextStyle(
                color: isSelected ? Colors.white : Colors.black87,
                fontWeight: FontWeight.bold,
              ),
              checkmarkColor: Colors.white,
              onSelected: (selected) {
                setState(() {
                  if (selected) {
                    selectedCategories.add(category);
                  } else {
                    selectedCategories.remove(category);
                  }
                });
                widget.onCategoriesSelected?.call(selectedCategories.toList());
              },
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
                side: BorderSide.none,
              ),
            );
          },
        ),
      ),
    );
  }
}
