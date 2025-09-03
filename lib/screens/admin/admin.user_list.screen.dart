import 'package:auto_size_text/auto_size_text.dart';
import 'package:fireflutter/fireflutter.dart';
import 'package:flutter/material.dart';
import 'package:grc/font_awesome/lib/font_awesome_flutter.dart';
import 'package:grc/global.dart';
import 'package:grc/models/athlete.dart';
import 'package:grc/widgets/user.search.options.dart';
import 'package:intl/intl.dart';
import 'package:rxdart/rxdart.dart';
import 'package:grc/services/translation.service.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AdminUserListScreen extends StatefulWidget {
  static const String routeName = '/AdminUserList';
  const AdminUserListScreen({super.key});

  @override
  State<AdminUserListScreen> createState() => _AdminUserListScreenState();
}

class _AdminUserListScreenState extends State<AdminUserListScreen> {
  TextEditingController searchController = TextEditingController();
  final BehaviorSubject inputEvent = BehaviorSubject<String?>();

  /// Filter
  Query? query;
  Filter? filter;
  bool displaySearchOptions = false;

  String enableOrDisableText(isDisabled) => isDisabled == true ? 'Enable' : 'Disable';

  @override
  void initState() {
    super.initState();
    inputEvent.debounceTime(const Duration(milliseconds: 500)).distinct((a, b) => a == b).listen((value) {
      dog('You have search for $value');
      _addSearchQuery();
      setState(() {});
    });
  }

  @override
  void dispose() {
    searchController.dispose();
    inputEvent.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Admin User List'.tr(ko: '관리자 사용자 목록')),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Theme(
            data: Theme.of(context).copyWith(
              inputDecorationTheme: InputDecorationTheme(
                contentPadding: const EdgeInsets.symmetric(horizontal: sm, vertical: sm),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                filled: true,
                fillColor: Theme.of(context).colorScheme.onSurface.withAlpha(10),
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: sm),
              child: TextField(
                key: const Key('UserSearchTextField'),
                controller: searchController,
                onSubmitted: (value) {
                  inputEvent.add(value);
                },
                onChanged: (value) {
                  inputEvent.add(value);
                },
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
                      displaySearchOptions = !displaySearchOptions;
                      filter = null;
                      _addSearchQuery();
                    },
                    icon: Icon(
                      displaySearchOptions ? Icons.clear : Icons.filter_list,
                    ),
                  ),
                ),
              ),
            ),
          ),

          if (displaySearchOptions)
            UserSearchOptions(
              onFilterChange: (filter) {
                this.filter = filter;
                _addSearchQuery();
              },
            ),

          /// Display user card
          Expanded(
            child: UserListView(
              query: query?.orderBy('createdAt', descending: true) ?? User.col.orderBy('createdAt', descending: true),
              titleBuilder: (user) {
                return Text(user.getDisplayName);
              },
              subtitleBuilder: (user) {
                final athlete = Athlete.fromUser(user);
                return Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (user.type.isNotEmpty)
                      Row(
                        children: [
                          if (user.gender.isNotEmpty) ...[
                            FaIcon(FontAwesomeIcons.thinVenusMars,
                                size: 12, color: Theme.of(context).colorScheme.secondary.withAlpha(100)),
                            spaceXxs,
                            Text(
                              '${user.gender} ',
                              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                                    color: Theme.of(context).colorScheme.secondary,
                                    fontWeight: FontWeight.w400,
                                  ),
                            ),
                            Container(
                              margin: const EdgeInsets.symmetric(horizontal: 4),
                              height: 14,
                              width: 1,
                              color: Theme.of(context).colorScheme.secondary.withAlpha(100),
                            ),
                          ],
                          AutoSizeText(
                            user.type.toUpperCase(),
                            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                                  color: Theme.of(context).colorScheme.secondary,
                                  fontWeight: FontWeight.w400,
                                ),
                          ),
                          if (athlete.sport != null) ...[
                            Container(
                              margin: const EdgeInsets.symmetric(horizontal: 4),
                              height: 14,
                              width: 1,
                              color: Theme.of(context).colorScheme.secondary.withAlpha(100),
                            ),
                            spaceXxs,
                            AutoSizeText(
                              athlete.sport!,
                              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                                    color: Theme.of(context).colorScheme.secondary,
                                    fontWeight: FontWeight.w400,
                                  ),
                            ),
                          ],
                        ],
                      ),
                    Row(
                      children: [
                        FaIcon(FontAwesomeIcons.thinHeart,
                            size: 14, color: Theme.of(context).colorScheme.secondary.withAlpha(100)),
                        spaceXxs,
                        FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text(
                            '${user.followers.length} ${toBeginningOfSentenceCase('Follower'.tr(ko: '팔로워'))}',
                            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                                  color: Theme.of(context).colorScheme.secondary,
                                  fontWeight: FontWeight.w400,
                                ),
                          ),
                        ),
                        Container(
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          height: 14,
                          width: 1,
                          color: Theme.of(context).colorScheme.secondary.withAlpha(100),
                        ),
                        FaIcon(FontAwesomeIcons.thinBookmark,
                            size: 13, color: Theme.of(context).colorScheme.secondary.withAlpha(100)),
                        spaceXxs,
                        Text(
                          '${user.followings.length} ${toBeginningOfSentenceCase('Following'.tr(ko: '팔로잉'))}',
                          style: Theme.of(context).textTheme.labelSmall?.copyWith(
                                color: Theme.of(context).colorScheme.secondary,
                                fontWeight: FontWeight.w400,
                              ),
                        ),
                      ],
                    ),
                    if (user.email.isNotEmpty) ...[
                      spaceXxs,
                      Text(user.email, style: const TextStyle(fontWeight: FontWeight.w300)),
                    ],
                    if (user.phoneNumber.isNotEmpty) ...[
                      spaceXxs,
                      Text(user.phoneNumber, style: const TextStyle(fontWeight: FontWeight.w300)),
                    ],
                  ],
                );
              },
              trailingBuilder: (user) {
                return Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    PopupMenuButton(
                      itemBuilder: (context) => [
                        PopupMenuItem(
                          value: 'disable',
                          child: Text("${enableOrDisableText(user.isDisabled)} User"),
                        )
                      ],
                      icon: const FaIcon(FontAwesomeIcons.thinGear),
                      onSelected: (value) async {
                        if (value == 'disable') {
                          final re = await confirm(
                            context: context,
                            title: "${enableOrDisableText(user.isDisabled)} User",
                            message: 'Are you sure you want to ${enableOrDisableText(user.isDisabled)} this user?',
                          );
                          if (re != true) return;
                          await user.update(isDisabled: !user.isDisabled);
                          setState(() {});
                        }
                      },
                    ),
                    const Padding(
                      padding: EdgeInsets.only(left: 8.0),
                      child: FaIcon(FontAwesomeIcons.thinChevronRight),
                    ),
                  ],
                );
              },
              onTap: (user) async {
                // chat room
                UserService.instance.showPublicProfileScreen(
                  context: context,
                  uid: user.uid,
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  showModalBottomFilterSheet() async {
    await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: EdgeInsets.fromLTRB(sm, sm, sm, MediaQuery.of(context).viewInsets.bottom),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('Filter'),
                const Divider(),
                TextField(
                  controller: searchController,
                  onChanged: (value) {
                    inputEvent.add(value);
                  },
                  decoration: const InputDecoration(
                    hintText: 'Search',
                    suffixIcon: Icon(Icons.search),
                  ),
                ),
                UserSearchOptions(
                  onFilterChange: (filter) {
                    this.filter = filter;
                    _addSearchQuery();
                  },
                ),
                const SizedBox(
                  height: 100,
                )
              ],
            ),
          ),
        );
      },
    );
  }

  void _addSearchQuery() {
    query = User.col;
    if (filter != null) {
      if (searchController.text.isNotEmpty) {
        query = query!.where(
          Filter.and(
            filter!,
            Filter.or(
              Filter('name', isEqualTo: searchController.text),
              Filter('displayName', isEqualTo: searchController.text),
              Filter('firstName', isEqualTo: searchController.text),
              Filter('middleName', isEqualTo: searchController.text),
              Filter('lastName', isEqualTo: searchController.text),
            ),
          ),
        );
      }
      // means searchController.text is empty
      else {
        query = query!.where(filter!);
      }
    }
    // means filter is null
    else {
      if (searchController.text.isNotEmpty) {
        query = query!.where(
          Filter.or(
            Filter('name', isEqualTo: searchController.text),
            Filter('displayName', isEqualTo: searchController.text),
            Filter('firstName', isEqualTo: searchController.text),
            Filter('middleName', isEqualTo: searchController.text),
            Filter('lastName', isEqualTo: searchController.text),
          ),
        );
      }
      // do nothing when filter is null and searchController.text is empty
      // because query is already User.col above.
    }
    setState(() {});
  }
}
