import 'package:book_search/util/constants.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:material_ui/material_ui.dart';

class CategoriesFilter<T extends Enum> extends StatefulWidget {
  final List<T> values;
  final String Function(T) labelBuilder;
  final ValueChanged<T>? onValueChanged;
  final List<T> initialCategories;

  const CategoriesFilter({
    super.key,
    required this.values,
    required this.labelBuilder,
    this.onValueChanged,
    this.initialCategories = const [],
  });

  @override
  State<CategoriesFilter<T>> createState() => _CategoriesFilterState<T>();
}

class _CategoriesFilterState<T extends Enum>
    extends State<CategoriesFilter<T>> {
  late Set<T> selectedCategories;
  late final ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    selectedCategories = <T>{...widget.initialCategories};
    _scrollController = ScrollController();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: kDefaultPadding / 2),
      child: SizedBox(
        height: 40,
        child: Listener(
          onPointerSignal: (pointerSignal) {
            if (pointerSignal is PointerScrollEvent &&
                _scrollController.hasClients) {
              final newOffset =
                  _scrollController.offset + pointerSignal.scrollDelta.dy;
              _scrollController.jumpTo(
                newOffset.clamp(
                  0.0,
                  _scrollController.position.maxScrollExtent,
                ),
              );
            }
          },
          child: ScrollConfiguration(
            behavior: ScrollConfiguration.of(context).copyWith(
              dragDevices: {
                PointerDeviceKind.touch,
                PointerDeviceKind.mouse,
                PointerDeviceKind.trackpad,
              },
            ),
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: kDefaultPadding),
              itemCount: widget.values.length,
              separatorBuilder: (context, index) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final category = widget.values[index];
                final label = widget.labelBuilder(category);
                final isSelected = selectedCategories.contains(category);
                final formattedLabel =
                    label[0].toUpperCase() + label.substring(1);

                return FilterChip(
                  label: kIsWeb
                      ? Padding(
                          padding: const EdgeInsets.only(right: 6),
                          child: Text(
                            formattedLabel,
                            maxLines: 1,
                            softWrap: false,
                            overflow: TextOverflow.visible,
                          ),
                        )
                      : Text(formattedLabel), // ✅ En iOS / Android queda exactamente como lo tenías
                  selected: isSelected,
                  labelPadding: const EdgeInsets.symmetric(horizontal: 6),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 4,
                  ),
                  onSelected: (selected) {
                    setState(() {
                      if (selected) {
                        selectedCategories.add(category);
                      } else {
                        selectedCategories.remove(category);
                      }
                    });
                    widget.onValueChanged?.call(category);
                  },
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                    side: BorderSide.none,
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
