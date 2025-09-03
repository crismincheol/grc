import 'package:fireflutter/fireflutter.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:grc/enums/user_type.enum.dart';
import 'package:grc/functions/functions.dart';
import 'package:grc/global.dart';
import 'package:grc/screens/user/required_profile/required_profile.sport.screen.dart';
import 'package:grc/screens/user/required_profile/coach/required_profile.coach_details.screen.dart';
import 'package:grc/services/translation.service.dart';
import 'package:grc/widgets/page_padding.dart';
import 'package:grc/widgets/grc.sliver.scroll_view.dart';

class RequiredProfileTypeScreen extends StatefulWidget {
  static const String routeName = '/member_type';
  const RequiredProfileTypeScreen({super.key, this.thisScreenOnly});

  final bool? thisScreenOnly;

  @override
  State<RequiredProfileTypeScreen> createState() => _RequiredProfileTypeScreenState();
}

class _RequiredProfileTypeScreenState extends State<RequiredProfileTypeScreen> {
  String? userType;
  bool ready = false;

  @override
  void initState() {
    super.initState();
    UserService.instance.get(myUid!, reload: true).then((user) {
      if (user == null) return;
      if (!UserType.values.contains(user.type)) return;
      setState(() => userType = user.type);
    });
  }

  @override
  Widget build(BuildContext context) {
    return GrcSliverScrollView(
      title: "Choose Member Type".tr(ko: '회원 선택'),
      child: Column(
        children: [
          spaceXl,
          Text(
            "Are you a coach or a player?".tr(ko: '회원님은 코치인가요? 선수인가요?'),
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).colorScheme.onBackground.withAlpha(150),
                ),
          ),
          spaceXl,
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(),
              _userTypeInkWell(
                context,
                key: const Key('CoachChip'),
                icon: Image.asset(
                  'assets/images/coach.png',
                  width: 130,
                  fit: BoxFit.fitWidth,
                ),
                label: 'Coach'.tr(ko: '코치'),
                value: UserType.coach,
              ),
              const Spacer(),
              _userTypeInkWell(
                context,
                key: const Key('PlayerChip'),
                icon: Image.asset(
                  'assets/images/player.png',
                  width: 130,
                  fit: BoxFit.fitWidth,
                ),
                label: 'Player'.tr(ko: '선수'),
                value: UserType.player,
              ),
              const Spacer(),
            ],
          ),
          spaceMd,
          spaceXxl,
          if (userType != null)
            PagePadding.xl(
              child: ElevatedButton(
                onPressed: () {
                  if (widget.thisScreenOnly == true) {
                    context.pop();
                    return;
                  }
                  if (userType == UserType.coach) {
                    context.push(RequiredProfileCoachDetailsScreen.routeName);
                  } else {
                    context.push(RequiredProfileSportScreen.routeName);
                  }
                },
                child: Center(
                  child: Text(
                    'CONTINUE'.tr(ko: '계속하기'),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _userTypeInkWell(
    BuildContext context, {
    Key? key,
    required Widget icon,
    required String label,
    required String value,
  }) {
    return Container(
      key: key,
      decoration: BoxDecoration(
        color: value == userType ? primaryContainer : secondary.withAlpha(20),
        borderRadius: BorderRadius.circular(md),
      ),
      child: InkWell(
        onTap: () => _setUserType(value),
        child: Padding(
          padding: const EdgeInsets.all(xs),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              icon,
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.max,
                children: [
                  Radio(
                    value: value,
                    groupValue: userType,
                    onChanged: (v) {
                      _setUserType(value);
                    },
                    visualDensity: VisualDensity.compact,
                    fillColor: MaterialStateProperty.resolveWith(
                      (states) {
                        if (states.contains(MaterialState.selected)) {
                          return primary;
                        } else {
                          return Theme.of(context).colorScheme.onBackground.withAlpha(80);
                        }
                      },
                    ),
                  ),
                  Text(
                    label,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: value == userType ? primary : onBackground.withAlpha(100),
                        ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  _setUserType(String type) {
    my?.update(type: type).then((_) {
      // subscribe to custom topic
      subscribeUserTypeTopic(type: type);
      if (!mounted) return;
      setState(() => userType = type);
      return _;
    }).catchError(
      (e) => toast(
        title: 'Error',
        message: e.toString(),
      ),
    );
    if (!mounted) return;
    if (widget.thisScreenOnly == true) {
      context.pop();
      return;
    }
    if (type == UserType.coach) {
      context.push(RequiredProfileCoachDetailsScreen.routeName);
    } else {
      context.push(RequiredProfileSportScreen.routeName);
    }
  }
}
