import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:grc/enums/gender.dart';
import 'package:grc/enums/league.dart';
import 'package:grc/enums/school.dart';
import 'package:grc/enums/sport.dart';
import 'package:grc/enums/user_type.enum.dart';
import 'package:grc/font_awesome/lib/font_awesome_flutter.dart';
import 'package:grc/global.dart';
import 'package:grc/services/translation.service.dart';
import 'package:grc/widgets/grc_dialog.dart';
import 'package:grc/widgets/group_buttons.dart';
import 'package:grc/widgets/page_padding.dart';
import 'package:rxdart/rxdart.dart';

class SearchBarWithFilters extends StatefulWidget {
  const SearchBarWithFilters({super.key, required this.onFiltersChanged});

  final void Function(bool hasFilters, Filter? filters) onFiltersChanged;

  @override
  SearchBarWithFiltersState createState() => SearchBarWithFiltersState();
}

class SearchBarWithFiltersState extends State<SearchBarWithFilters> {
  final Map<String, dynamic> _filters = {};
  final TextEditingController searchController = TextEditingController();
  FocusNode? _searchBoxFocus;
  final inputEvent = BehaviorSubject<String>();

  String? get _userType => _filters['type'];
  set _userType(String? value) {
    (value == null) ? _filters.remove('type') : _filters['type'] = value;
    _gender = null;
    if (value != UserType.player) {
      _clearPlayerPositions();
      _schoolLevel = null;
      _schoolGrade = null;
    }
    if (value != UserType.coach) {
      _coachPosition = null;
      _league = null;
    }
  }

  String? get _gender => _filters['gender'] ?? 'both';
  set _gender(String? value) {
    [null, 'both'].contains(value) ? _filters.remove('gender') : _filters['gender'] = value;
  }

  String? get _sport => _filters['sport'];
  set _sport(String? value) {
    if (value != _sport) _clearPlayerPositions();
    if (value == null) {
      _filters.remove('sport');
      _schoolLevel = null;
      _schoolGrade = null;
    } else {
      _filters['sport'] = value;
    }
  }

  final List<String> _playerPositions = [];
  void _updatePlayerPositions(String position) {
    if (_playerPositions.contains(position)) {
      _playerPositions.remove(position);
    } else {
      _playerPositions.add(position);
    }
    if (_playerPositions.isEmpty) {
      _filters.remove('positions');
      _schoolGrade = null;
      _schoolLevel = null;
    } else {
      _filters['positions'] = _playerPositions;
    }
  }

  void _clearPlayerPositions() {
    _playerPositions.clear();
    _filters.remove('positions');
  }

  String? get _schoolLevel => _filters['schoolLevel'];
  set _schoolLevel(String? value) {
    if (value != _schoolLevel) _schoolGrade = null;
    (value == null) ? _filters.remove('schoolLevel') : _filters['schoolLevel'] = value;
  }

  String? get _schoolGrade => _filters['schoolGrade'] != null ? '${_filters['schoolGrade']}' : null;
  set _schoolGrade(String? value) {
    (value == null) ? _filters.remove('schoolGrade') : _filters['schoolGrade'] = int.parse(value);
  }

  String? get _coachPosition => _filters['coachPosition'];
  set _coachPosition(String? value) {
    (value == null) ? _filters.remove('coachPosition') : _filters['coachPosition'] = value;
  }

  String? get _league => _filters['league'];
  set _league(String? value) {
    (value == null) ? _filters.remove('league') : _filters['league'] = value;
  }

  Filter get _searchTextInputFilter => Filter.or(
        Filter('name', isEqualTo: searchController.text),
        Filter('displayName', isEqualTo: searchController.text),
        Filter('firstName', isEqualTo: searchController.text),
        Filter('middleName', isEqualTo: searchController.text),
        Filter('lastName', isEqualTo: searchController.text),
        Filter('title', isEqualTo: searchController.text),
        Filter('content', isEqualTo: searchController.text),
      );

  void _clearFilter() {
    _filters.clear();
    _playerPositions.clear();
    _getFilters();
  }

  @override
  void initState() {
    super.initState();
    inputEvent.debounceTime(const Duration(milliseconds: 500)).distinct((a, b) => a == b).listen((value) {
      _getFilters();
      setState(() {});
    });
  }

  @override
  void dispose() {
    searchController.dispose();
    inputEvent.close();
    _searchBoxFocus?.unfocus();
    _searchBoxFocus?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Theme(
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
          child: TextField(
            key: const Key('UserSearchTextField'),
            controller: searchController,
            onSubmitted: (value) {
              inputEvent.add(value);
              _searchBoxFocus?.unfocus();
            },
            onChanged: (value) => inputEvent.add(value),
            autofocus: false,
            decoration: InputDecoration(
              hintText: 'Search'.tr(ko: '검색'),
              prefixIcon: const Padding(
                padding: EdgeInsets.only(left: xs),
                child: Icon(
                  Icons.search,
                  size: 30,
                ),
              ),
              suffixIcon: IconButton(
                key: const Key('UserSearchFilterButton'),
                onPressed: () {
                  _showFilters();
                },
                icon: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    const Padding(
                      padding: EdgeInsets.only(right: xs),
                      child: FaIcon(
                        FontAwesomeIcons.lightSliders,
                      ),
                    ),
                    if (_filters.isNotEmpty)
                      Positioned(
                        top: -8,
                        right: 2,
                        child: Container(
                          decoration: BoxDecoration(
                            color: colorScheme.tertiary,
                            shape: BoxShape.circle,
                          ),
                          constraints: const BoxConstraints(
                            minWidth: 16,
                            minHeight: 16,
                          ),
                          child: Text(
                            '${_filters.length}',
                            style: textTheme.bodyMedium?.copyWith(
                              color: colorScheme.onTertiary,
                              fontSize: 12,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
        if (_filters.isNotEmpty)
          SizedBox(
            height: 40,
            child: Align(
              alignment: Alignment.bottomLeft,
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Padding(
                  padding: const EdgeInsets.only(top: 12),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        onPressed: () => setState(() => _clearFilter()),
                        icon: const Padding(
                          padding: EdgeInsets.only(left: 14.0, right: 6.0, bottom: 4.0, top: 4.0),
                          child: FaIcon(FontAwesomeIcons.xmark, size: 18),
                        ),
                        visualDensity: VisualDensity.compact,
                      ),
                      GestureDetector(
                        onTap: () => _showFilters(),
                        behavior: HitTestBehavior.opaque,
                        child: RichText(
                          text: TextSpan(
                            children: [
                              TextSpan(
                                text: 'Filters: ',
                                style: textTheme.bodyMedium?.copyWith(
                                  color: colorScheme.tertiary,
                                ),
                              ),
                              TextSpan(
                                text: _getFiltersText(),
                                style: textTheme.bodyMedium?.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: colorScheme.secondary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          )
      ],
    );
  }

  String _getFiltersText() {
    List<String> filterTexts = [];
    if (_userType != null) filterTexts.add(UserType.name[_userType]!);
    if (_gender != 'both') filterTexts.add(Gender.name[_gender]!);
    if (_sport != null) filterTexts.add(Sport.displayName[_sport]!);
    if (_filters['positions']?.isNotEmpty ?? false) {
      filterTexts.addAll(_playerPositions.map((e) => Sport.positionName[e]!).toList());
    }
    if (_schoolLevel != null) {
      filterTexts.add('${School.level[_schoolLevel]!.displayName}${_schoolGrade != null ? ' - $_schoolGrade' : ""}');
    }
    if (_coachPosition != null) filterTexts.add(Sport.coachPositionName[_coachPosition]!);
    if (_league != null) filterTexts.add(League.displayName[_league]!);
    return filterTexts.join(', ');
  }

  void _getFilters() {
    if (_filters.isEmpty) {
      widget.onFiltersChanged.call(false, _addSearchFilters(null));
      return;
    }
    Filter? filter;
    if (_filters.length == 1) {
      filter = _getFilter(_filters.keys.first, _filters.values.first);
    }
    if (_filters.length == 2) {
      filter = Filter.and(
        _getFilter(_filters.keys.first, _filters.values.first),
        _getFilter(_filters.keys.last, _filters.values.last),
      );
    }
    if (_filters.length > 2) {
      filter = Filter.and(
        _getFilter(_filters.keys.first, _filters.values.first),
        _getFilter(_filters.keys.elementAt(1), _filters.values.elementAt(1)),
        _getFilter(_filters.keys.elementAt(2), _filters.values.elementAt(2)),
        _filters.length > 3 ? _getFilter(_filters.keys.elementAt(3), _filters.values.elementAt(3)) : null,
        _filters.length > 4 ? _getFilter(_filters.keys.elementAt(4), _filters.values.elementAt(4)) : null,
        _filters.length > 5 ? _getFilter(_filters.keys.elementAt(5), _filters.values.elementAt(5)) : null,
        _filters.length > 6 ? _getFilter(_filters.keys.elementAt(6), _filters.values.elementAt(6)) : null,
        _filters.length > 7 ? _getFilter(_filters.keys.elementAt(7), _filters.values.elementAt(7)) : null,
        _filters.length > 8 ? _getFilter(_filters.keys.elementAt(8), _filters.values.elementAt(8)) : null,
        _filters.length > 9 ? _getFilter(_filters.keys.elementAt(9), _filters.values.elementAt(9)) : null,
      );
    }
    filter = _addSearchFilters(filter);
    widget.onFiltersChanged.call(true, filter);
  }

  /// To get the filter, because it depends if its arrayContainsAny or isEqualTo
  Filter _getFilter(String filterName, dynamic value) {
    if (value is List) return Filter(filterName, arrayContainsAny: value);
    // if value is String or value is int, etc...
    return Filter(filterName, isEqualTo: value);
  }

  Filter? _addSearchFilters(Filter? filters) {
    Filter? allFilters;
    if (_filters.isNotEmpty) {
      if (searchController.text.isNotEmpty) {
        allFilters = Filter.and(
          filters!,
          _searchTextInputFilter,
        );
      }
      // means searchController.text is empty
      // else {allFilters = filters;}
    }
    // means filter is null
    else {
      if (searchController.text.isNotEmpty) {
        allFilters = _searchTextInputFilter;
      }
      // do nothing when filter is null and searchController.text is empty
      // because query is already User.col above.
    }
    setState(() {});
    return allFilters ?? filters;
  }

  void _showFilters() async {
    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(builder: (context, setFilterState) {
          return GrcDialog(
            backgroundColor: colorScheme.surface,
            width: MediaQuery.of(context).size.width * 0.95,
            padding: const EdgeInsets.only(bottom: 8),
            content: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                spaceSm,
                PagePadding.md(
                  child: Text(
                    'Search Options',
                    style: textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                spaceSm,
                PagePadding.md(
                  child: Text(
                    'Select User Type',
                    style: textTheme.labelSmall,
                  ),
                ),
                spaceXs,
                GroupButtons(
                  height: 35,
                  padding: const EdgeInsets.only(right: sm, top: 0, bottom: 0, left: 0),
                  margin: const EdgeInsets.only(left: md),
                  values: UserType.values,
                  displayNames: UserType.name,
                  runSpacing: xs,
                  groupValue: _userType,
                  onTap: (value) => setFilterState(() {
                    _userType = value;
                  }),
                ),
                if (_userType == UserType.player) ...[
                  spaceSm,
                  PagePadding.md(
                    child: Text(
                      'Select Gender',
                      style: textTheme.labelSmall,
                    ),
                  ),
                  spaceXs,
                  GroupButtons(
                    height: 35,
                    padding: const EdgeInsets.only(right: sm, top: 0, bottom: 0, left: 0),
                    margin: const EdgeInsets.only(left: md),
                    values: const ['both', ...Gender.values],
                    displayNames: Gender.name,
                    runSpacing: xs,
                    groupValue: _gender,
                    onTap: (value) => setFilterState(() {
                      _gender = value;
                    }),
                  ),
                  spaceSm,
                  PagePadding.md(
                    child: Text(
                      'Select Sport',
                      style: textTheme.labelSmall,
                    ),
                  ),
                  spaceXs,
                  GroupButtons(
                    height: 35,
                    values: Sport.values,
                    displayNames: Sport.displayName,
                    margin: const EdgeInsets.only(left: md),
                    groupValue: _sport,
                    runSpacing: xs,
                    onTap: (value) {
                      setFilterState(() {
                        _sport = value;
                      });
                    },
                  ),
                  if (_sport != null) ...[
                    spaceSm,
                    PagePadding.md(
                      child: Text(
                        'Select Position',
                        style: textTheme.labelSmall,
                      ),
                    ),
                    spaceXs,
                    // Must Update for UI
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Padding(
                        padding: const EdgeInsets.only(left: md),
                        child: Row(
                          children: Sport.playerPositions[_sport]!
                              .map(
                                (position) => Padding(
                                  padding: const EdgeInsets.only(right: xs),
                                  child: ChoiceChip(
                                    padding: EdgeInsets.zero,
                                    labelPadding:
                                        EdgeInsets.fromLTRB(_playerPositions.contains(position) ? 0 : sm, 1, sm, 1),
                                    label: Text(Sport.positionName[position]!),
                                    selected: _playerPositions.contains(position),
                                    onSelected: (selected) {
                                      setFilterState(() {
                                        _updatePlayerPositions(position);
                                      });
                                    },
                                    side: BorderSide.none,
                                    checkmarkColor: colorScheme.onPrimary,
                                    selectedColor: colorScheme.primary,
                                    color: MaterialStateProperty.resolveWith(
                                      (states) => states.contains(MaterialState.selected)
                                          ? colorScheme.primary
                                          : colorScheme.secondary.withAlpha(25),
                                    ),
                                    labelStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                          color: _playerPositions.contains(position)
                                              ? colorScheme.onPrimary
                                              : colorScheme.secondary.withAlpha(200),
                                        ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(40),
                                      side: BorderSide.none,
                                    ),
                                  ),
                                ),
                              )
                              .toList(),
                        ),
                      ),
                    ),
                    if (_playerPositions.isNotEmpty) ...[
                      spaceSm,
                      PagePadding.md(
                        child: Text(
                          'Select School Level',
                          style: textTheme.labelSmall,
                        ),
                      ),
                      spaceXs,
                      GroupButtons(
                        height: 35,
                        margin: const EdgeInsets.only(left: md),
                        values: School.level.entries.map((e) => e.key).toList(),
                        displayNames: School.level.map((key, value) => MapEntry(key, value.displayName)),
                        runSpacing: xs,
                        groupValue: _schoolLevel,
                        onTap: (value) => setFilterState(() {
                          _schoolLevel = value;
                        }),
                      ),
                      if (_schoolLevel != null) ...[
                        spaceSm,
                        PagePadding.md(
                          child: Text(
                            'Select School Grade',
                            style: textTheme.labelSmall,
                          ),
                        ),
                        spaceXs,
                        GroupButtons(
                          height: 35,
                          margin: const EdgeInsets.only(left: md),
                          values: List<int>.from(School.level[_schoolLevel]!.grades).map((e) => e.toString()).toList(),
                          groupValue: _schoolGrade,
                          runSpacing: xs,
                          onTap: (value) => setFilterState(() {
                            _schoolGrade = value;
                          }),
                        ),
                      ],
                    ],
                  ],
                ],
                if (_userType == UserType.coach) ...[
                  spaceLg,
                  PagePadding.md(
                    child: Text(
                      'Select Sport',
                      style: textTheme.labelSmall,
                    ),
                  ),
                  spaceXs,
                  GroupButtons(
                    height: 35,
                    margin: const EdgeInsets.only(left: md),
                    values: Sport.values,
                    displayNames: Sport.displayName,
                    groupValue: _sport,
                    runSpacing: xs,
                    onTap: (value) {
                      setFilterState(() {
                        _sport = value;
                      });
                    },
                  ),
                  if (_sport != null) ...[
                    spaceLg,
                    PagePadding.sm(
                      child: Text(
                        'Select Position',
                        style: textTheme.labelSmall,
                      ),
                    ),
                    spaceXs,
                    GroupButtons(
                      height: 35,
                      margin: const EdgeInsets.only(left: md),
                      values: Sport.coachPosition,
                      displayNames: Sport.coachPositionName,
                      groupValue: _coachPosition,
                      runSpacing: xs,
                      onTap: (value) => setFilterState(() {
                        _coachPosition = value;
                      }),
                    ),
                    if (_coachPosition != null) ...[
                      spaceLg,
                      PagePadding.md(
                        child: Text(
                          'Select League',
                          style: textTheme.labelSmall,
                        ),
                      ),
                      spaceXs,
                      GroupButtons(
                        height: 35,
                        margin: const EdgeInsets.only(left: md),
                        values: League.values,
                        runSpacing: xs,
                        displayNames: League.displayName,
                        groupValue: _league,
                        onTap: (value) => setFilterState(() {
                          _league = value;
                        }),
                      ),
                    ],
                  ],
                ],
                spaceMd,
                PagePadding.md(
                  child: ElevatedButton(
                    onPressed: () => context.pop(),
                    child: Text('SEARCH'.tr(ko: '검색')),
                  ),
                ),
                spaceSm
              ],
            ),
          );
        });
      },
    ).then((value) {
      _getFilters();
      setState(() {});
    });
  }
}
