import 'package:fireflutter/fireflutter.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:grc/global.dart';
import 'package:grc/models/athlete.dart';
import 'package:grc/services/translation.service.dart';
import 'package:grc/widgets/grc_text_input.dart';
import 'package:grc/widgets/page_padding.dart';
import 'package:grc/widgets/grc.sliver.scroll_view.dart';

class RequiredProfileCoachDetailsSchoolScreen extends StatefulWidget {
  static const String routeName = '/required_coach_details_school';
  const RequiredProfileCoachDetailsSchoolScreen({super.key});

  @override
  State<RequiredProfileCoachDetailsSchoolScreen> createState() => _RequiredProfileCoachDetailsSchoolScreenState();
}

class _RequiredProfileCoachDetailsSchoolScreenState extends State<RequiredProfileCoachDetailsSchoolScreen> {
  final schoolController = TextEditingController();
  final cityController = TextEditingController();

  final schoolFocus = FocusNode();
  final cityFocus = FocusNode();

  String get incompleteMessage => 'Please complete filling out the form.'.tr(ko: "양식을 작성해 주세요.");

  User? myData;

  @override
  void initState() {
    super.initState();
    _userSchoolCityInit();
  }

  _userSchoolCityInit() {
    if (!mounted) return;
    if (my == null) return;
    final athlete = Athlete.fromUser(my!);
    setState(() {
      schoolController.text = athlete.school ?? '';
      cityController.text = athlete.city ?? '';
    });
  }

  @override
  void dispose() {
    schoolController.dispose();
    cityController.dispose();
    schoolFocus.dispose();
    cityFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GrcSliverScrollView(
      title: "Coach's School".tr(ko: "학교"),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: sm),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            spaceXl,
            PagePadding.xl(
              child: Text(
                'Input school name and its place'.tr(ko: "학교 이름과 위치를 입력하세요"),
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Theme.of(context).colorScheme.onBackground.withAlpha(150),
                    ),
              ),
            ),
            spaceSm,
            PagePadding.xl(
              child: GrcTextInput(
                controller: schoolController,
                label: 'School'.tr(ko: "학교"),
                hintText: "Input your school name...".tr(ko: "학교 이름을 입력하세요."),
                focusNode: schoolFocus,
                onChanged: (value) => setState(() {}),
              ),
            ),
            spaceSm,
            PagePadding.xl(
              child: GrcTextInput(
                controller: cityController,
                label: 'City'.tr(ko: "도시"),
                hintText: "Input the city name of the school.".tr(ko: "학교의 도시 이름을 입력하세요."),
                focusNode: cityFocus,
                onChanged: (value) => setState(() {}),
              ),
            ),
            spaceXxl,
            PagePadding.xl(
              child: ElevatedButton(
                key: const Key('SaveCoachDetailsButton'),
                child: const Center(child: Text('SAVE')),
                onPressed: () async {
                  final updateData = {
                    'school': schoolController.text,
                    'city': cityController.text,
                  };
                  await my?.update(extra: updateData);
                  if (!mounted) return;
                  context.pop();
                },
              ),
            ),
            spaceXxl,
          ],
        ),
      ),
    );
  }
}
