import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/core/extensions/screen_size_extensions.dart';
import 'package:birdbreeder/shared/icons.dart';
import 'package:birdbreeder/shared/widgets/named_field.dart';

class SearchBarWidget extends StatefulWidget {
  const SearchBarWidget({required this.onChanged, super.key});

  final void Function(String) onChanged;

  @override
  State<SearchBarWidget> createState() => _SearchBarWidgetState();
}

class _SearchBarWidgetState extends State<SearchBarWidget> {
  bool showSearch = false;

  final controller = TextEditingController();

  String searchQuery = '';

  @override
  void initState() {
    controller.addListener(() {
      widget.onChanged(controller.text);
    });
    super.initState();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  double get width => context.isMobile
      ? MediaQuery.of(context).size.width - 150
      : MediaQuery.of(context).size.width / 3;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        AnimatedCrossFade(
          duration: const Duration(milliseconds: 300),
          crossFadeState:
              showSearch ? CrossFadeState.showSecond : CrossFadeState.showFirst,
          firstChild: const SizedBox.shrink(),
          secondChild: SizedBox(
            width: width,
            child: NamedField(
              // Empty, the field is named by its placeholder.
              label: controller.text.isEmpty ? null : context.tr.common.search,
              child: SearchBar(
                elevation: const WidgetStatePropertyAll(0),
                controller: controller,
                autoFocus: true,
                hintText: context.tr.common.search,
                onChanged: widget.onChanged,
                trailing: [
                  if (controller.text.isNotEmpty)
                    IconButton(
                      tooltip:
                          MaterialLocalizations.of(context).clearButtonTooltip,
                      onPressed: controller.clear,
                      icon: const Icon(AppIcons.close),
                    ),
                ],
              ),
            ),
          ),
        ),
        IconButton(
          tooltip: showSearch
              ? MaterialLocalizations.of(context).closeButtonTooltip
              : MaterialLocalizations.of(context).searchFieldLabel,
          onPressed: () {
            setState(() {
              showSearch = !showSearch;

              if (!showSearch) {
                controller.clear();
              }
            });
          },
          icon: Icon(showSearch ? AppIcons.searchOff : AppIcons.search),
        ),
      ],
    );
  }
}
