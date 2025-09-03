
import 'package:flutter/material.dart';
import 'package:grc/global.dart';
import 'package:grc/services/translation.service.dart';

class SearchBarTextInput extends StatefulWidget implements PreferredSizeWidget {
  const SearchBarTextInput({
    super.key,
  });

  @override
  State<SearchBarTextInput> createState() => _SearchBarTextInputState();

  @override
  final preferredSize = const Size.fromHeight(75);
}

class _SearchBarTextInputState extends State<SearchBarTextInput> {
  // 0 => Post Search
  // 1 => User Search
  int index = 0;

  @override
  Widget build(BuildContext context) {
    return PreferredSize(
      preferredSize: widget.preferredSize,
      child: Theme(
        data: Theme.of(context).copyWith(
          inputDecorationTheme: InputDecorationTheme(
            contentPadding: const EdgeInsets.symmetric(horizontal: sm, vertical: sm),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(24),
            ),
            filled: true,
            fillColor: Theme.of(context).colorScheme.onSurface.withAlpha(10),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: sm, vertical: xs),
          child: TextField(
            key: const Key('UserSearchTextField'),
            onSubmitted: (value) {},
            onChanged: (value) {},
            decoration: InputDecoration(
              hintText: 'Search'.tr(ko: '검색'),
              prefixIcon: const Padding(
                padding: EdgeInsets.only(left: xs),
                child: Icon(
                  Icons.search,
                  size: 30,
                ),
              ),
              suffixIcon: index == 1
                  ? IconButton(
                      key: const Key('UserSearchFilterButton'),
                      onPressed: () {
                        // displaySearchOptions = !displaySearchOptions;
                        // filter = null;
                        // _addSearchQuery();
                      },
                      icon: const Icon(
                        // displaySearchOptions ?
                        // Icons.clear
                        //  :
                        Icons.filter_list,
                      ),
                    )
                  : null,
            ),
          ),
        ),
      ),
    );
  }
}
