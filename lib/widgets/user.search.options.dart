import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fireflutter/fireflutter.dart';
import 'package:flutter/material.dart';
import 'package:grc/enums/school.dart';
import 'package:grc/enums/sport.dart';
import 'package:grc/models/athlete.dart';
import 'package:intl/intl.dart';

class UserSearchOptions extends StatefulWidget {
  const UserSearchOptions({super.key, required this.onFilterChange});

  final void Function(Filter? filters) onFilterChange;

  @override
  State<UserSearchOptions> createState() => _UserSearchOptionsState();
}

class _UserSearchOptionsState extends State<UserSearchOptions> {
  final cityController = TextEditingController();

  String? school;
  int? grade;
  String? sport;
  String? pitcherHandedness;
  List<String> positions = [];

  final Map<String, dynamic> _filters = {};

  double get sizedBoxHeight => 42;

  @override
  void dispose() {
    cityController.dispose();
    super.dispose();
  }

  void _onFilterChange() {
    if (_filters.isEmpty) {
      widget.onFilterChange.call(null);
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
      );
    }
    dog('Fildetr: $_filters');
    widget.onFilterChange.call(filter);
  }

  /// To get the filter, because it depends if its arrayContainsAny or isEqualTo
  Filter _getFilter(String filterName, dynamic value) {
    if (value is List) {
      return Filter(filterName, arrayContainsAny: value);
    }
    // if value is String or value is int, etc...
    return Filter(filterName, isEqualTo: value);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// Display sports & player school
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: SizedBox(
            height: sizedBoxHeight,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: Sport.values
                  .map(
                    (e) => TextButton(
                      style: TextButton.styleFrom(
                        visualDensity: const VisualDensity(horizontal: 0, vertical: 0),
                        // padding: const EdgeInsets.all(0),
                        backgroundColor: sport == e ? Theme.of(context).colorScheme.onSurface.withAlpha(20) : null,
                      ),
                      onPressed: () {
                        setState(() {
                          sport = sport == e ? null : e;
                          positions = [];
                        });
                        if (sport != null) {
                          _filters['sport'] = sport;
                        } else {
                          _filters.remove('sport');
                        }
                        _filters.remove('positions');
                        _filters.remove('pitcherHandedness');
                        _filters.remove('schoolLevel');
                        school = null;
                        _filters.remove('schoolGrade');
                        grade = null;
                        _onFilterChange();
                      },
                      child: Text(
                        Sport.displayName[e]!,
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
        ),
        if (sport != null)
          // Player positions like pitcher, catcher, etc.
          SizedBox(
            height: sizedBoxHeight,
            child: Row(
              children: Sport.playerPositions[sport!.toLowerCase()]!
                  .map(
                    (e) => TextButton(
                      style: TextButton.styleFrom(
                        visualDensity: const VisualDensity(horizontal: 0, vertical: 0),
                        backgroundColor:
                            positions.contains(e) ? Theme.of(context).colorScheme.onSurface.withAlpha(20) : null,
                      ),
                      onPressed: () {
                        setState(() {
                          positions.contains(e) ? positions.remove(e) : positions.add(e);
                          if (!positions.contains(Athlete.pitcher)) {
                            pitcherHandedness = null;
                          }
                          if (positions.isEmpty) {
                            _filters.remove('positions');
                            _filters.remove('schoolLevel');
                            school = null;
                            grade = null;
                            _filters.remove('schoolGrade');
                          } else {
                            _filters['positions'] = positions;
                          }
                        });
                        if (!positions.contains(Athlete.pitcher) && _filters.containsKey('pitcherHandedness')) {
                          _filters.remove('pitcherHandedness');
                        }
                        _onFilterChange();
                      },
                      child: Text(
                        toBeginningOfSentenceCase(e)!,
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
        if (positions.contains(Athlete.pitcher))
          // Pitcher handedness like lhp, rhp
          SizedBox(
            height: sizedBoxHeight,
            child: Row(
              children: Sport.pitcherHandedness
                  .map(
                    (e) => TextButton(
                      style: TextButton.styleFrom(
                        visualDensity: const VisualDensity(horizontal: 0, vertical: 0),
                        backgroundColor:
                            pitcherHandedness == e ? Theme.of(context).colorScheme.onSurface.withAlpha(20) : null,
                      ),
                      onPressed: () {
                        setState(() {
                          pitcherHandedness = pitcherHandedness == e ? null : e;
                        });
                        if (pitcherHandedness != null) {
                          _filters['pitcherHandedness'] = pitcherHandedness;
                        } else {
                          _filters.remove('pitcherHandedness');
                        }

                        _onFilterChange();
                      },
                      child: Text(
                        toBeginningOfSentenceCase(e)!,
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),

        if (positions.isNotEmpty)
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: SizedBox(
              height: sizedBoxHeight,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: School.level.entries
                    .map(
                      (e) => TextButton(
                        style: TextButton.styleFrom(
                          visualDensity: const VisualDensity(horizontal: 0, vertical: 0),
                          backgroundColor:
                              school == e.key ? Theme.of(context).colorScheme.onSurface.withAlpha(20) : null,
                        ),
                        onPressed: () {
                          setState(() {
                            school = school == e.key ? null : e.key;
                            grade = null;
                          });
                          if (school != null) {
                            _filters['schoolLevel'] = school;
                          } else {
                            _filters.remove('schoolLevel');
                          }
                          _filters.remove('schoolGrade');
                          _onFilterChange();
                        },
                        child: Text(
                          toBeginningOfSentenceCase(e.value.name)!,
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ),
                    )
                    .toList(),
              ),
            ),
          ),
        if (school != null)
          // Player Grade like 1, 2, 3, 4
          SizedBox(
            height: sizedBoxHeight,
            child: Row(
              children: School.level[school!]!.grades
                  .map(
                    (e) => TextButton(
                      style: TextButton.styleFrom(
                        visualDensity: const VisualDensity(horizontal: 0, vertical: 0),
                        backgroundColor: grade == e ? Theme.of(context).colorScheme.onSurface.withAlpha(20) : null,
                      ),
                      onPressed: () {
                        setState(() {
                          grade = grade == e ? null : e;
                        });
                        if (grade != null) {
                          _filters['schoolGrade'] = grade;
                        } else {
                          _filters.remove('schoolGrade');
                        }
                        _onFilterChange();
                      },
                      child: Text(
                        toBeginningOfSentenceCase('Grade $e')!,
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
      ],
    );
  }
}
