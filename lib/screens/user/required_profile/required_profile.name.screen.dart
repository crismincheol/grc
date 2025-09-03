import 'package:fireflutter/fireflutter.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:grc/global.dart';
import 'package:grc/screens/user/required_profile/required_profile.gender.screen.dart';
import 'package:grc/services/translation.service.dart';
import 'package:grc/widgets/grc_text_input.dart';
import 'package:grc/widgets/page_padding.dart';
import 'package:grc/widgets/grc.sliver.scroll_view.dart';

class RequiredProfileNameScreen extends StatefulWidget {
  static const String routeName = '/required_profile_name';
  const RequiredProfileNameScreen({super.key, this.thisScreenOnly = false});
  final bool thisScreenOnly;

  @override
  State<RequiredProfileNameScreen> createState() => _RequiredProfileNameScreenState();
}

class _RequiredProfileNameScreenState extends State<RequiredProfileNameScreen> {
  final firstNameController = TextEditingController();
  final middleNameController = TextEditingController();
  final lastNameController = TextEditingController();

  bool hasNoMiddleName = false;

  @override
  void initState() {
    super.initState();
    _initUser();
  }

  // This was added instead of MyDoc
  // since we only need to get it one time.
  void _initUser() async {
    final user = await User.get(myUid);
    if (user?.exists == false) return;
    if (!mounted) return;
    setState(() {
      firstNameController.text = user!.firstName;
      lastNameController.text = user.lastName;
      middleNameController.text = user.middleName;
      hasNoMiddleName = middleNameController.text.isEmpty;
    });
  }

  @override
  void dispose() {
    firstNameController.dispose();
    middleNameController.dispose();
    lastNameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GrcSliverScrollView(
      title: 'Enter Your Name'.tr(ko: '이름을 입력하세요'),
      child: PagePadding.xxl(
        child: Padding(
          padding: const EdgeInsets.only(top: md),
          // My Doc was removed because live MyDoc is not needed
          // and was having problem with the values.
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              GrcTextInput(
                key: const Key('LastNameField'),
                controller: lastNameController,
                label: 'Last name'.tr(ko: '성'),
                hintText: 'Input last name...'.tr(ko: '성을 입력하세요'),
              ),
              spaceMd,
              GrcTextInput(
                key: const Key('FirstNameField'),
                controller: firstNameController,
                label: 'First name'.tr(ko: '이름'),
                hintText: 'Input first name...'.tr(ko: '이름을 입력하세요'),
              ),
              spaceMd,
              GrcTextInput(
                controller: middleNameController,
                label: 'Middle name'.tr(ko: '중간 이름'),
                hintText: 'Input middle name...'.tr(ko: '중간 이름을 입력하세요'),
                enabled: !hasNoMiddleName,
                disabledText: 'No middle name'.tr(ko: '미들 네임이 없음'),
              ),
              CheckboxListTile(
                value: hasNoMiddleName,
                onChanged: (value) {
                  setState(() {
                    middleNameController.text = '';
                    hasNoMiddleName = value!;
                  });
                },
                controlAffinity: ListTileControlAffinity.leading,
                contentPadding: const EdgeInsets.only(left: 0, top: 0, bottom: 0),
                title: Text(
                  "I have no middle name".tr(ko: '미들 네임이 없는 경우 선택하세요.'),
                  style: Theme.of(context).textTheme.labelMedium,
                ),
              ),
              spaceXl,
              ElevatedButton(
                key: const Key('SaveRequiredName'),
                onPressed: () async {
                  if (firstNameController.text.isEmpty || lastNameController.text.isEmpty) {
                    toast(title: 'Incomplete', message: "Please input your name".tr(ko: '이름을 입력하세요'));
                    return;
                  }
                  String name = middleNameController.text.isEmpty
                      ? '${firstNameController.text} ${lastNameController.text}'
                      : '${firstNameController.text} ${middleNameController.text} ${lastNameController.text}';
                  await my?.update(
                    firstName: firstNameController.text,
                    lastName: lastNameController.text,
                    middleName: middleNameController.text,
                    name: name,
                    extra: {
                      // This will prevent the user from going back to this screen on login
                      'firstLogin': false,
                    },
                  );
                  if (!mounted) return;
                  if (widget.thisScreenOnly) {
                    context.pop();
                    return;
                  }
                  context.push(RequiredProfileGenderScreen.routeName);
                },
                child: Center(child: Text("CONTINUE".tr(ko: '계속하기'))),
              ),
              spaceXl,
            ],
          ),
        ),
      ),
    );
  }
}
