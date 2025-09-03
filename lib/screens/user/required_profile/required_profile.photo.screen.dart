import 'package:fireflutter/fireflutter.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:grc/global.dart';
import 'package:grc/screens/user/required_profile/required_profile.type.screen.dart';
import 'package:grc/services/translation.service.dart';
import 'package:grc/widgets/page_padding.dart';
import 'package:grc/widgets/grc.sliver.scroll_view.dart';

class RequiredProfilePhotoScreen extends StatelessWidget {
  static const String routeName = '/required_profile_photo';
  const RequiredProfilePhotoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GrcSliverScrollView(
      title: "Upload Your Photo".tr(ko: '사진을 업로드하세요'),
      child: PagePadding.xl(
        child: MyDoc(
          builder: (user) {
            return Column(
              children: [
                spaceXl,
                UserProfileAvatar(
                  user: user,
                  size: 140,
                  upload: true,
                ),
                spaceXl,
                spaceXxl,
                ElevatedButton(
                  key: const Key('RequiredProfilePhotoScreenButton'),
                  onPressed: () {
                    if (user.photoUrl.isEmpty) {
                      toast(
                          title: 'Photo Missing'.tr(ko: '사진이 없습니다'),
                          message: 'Please add your photo or skip'.tr(ko: '사진을 추가하거나 건너뛰세요'));
                      return;
                    }
                    context.push(RequiredProfileTypeScreen.routeName);
                  },
                  child: Center(child: Text('CONTINUE'.tr(ko: '계속하기'))),
                ),
                spaceSm,
                TextButton(
                  key: const Key('SkipRequiredProfilePhotoScreen'),
                  onPressed: () => context.push(RequiredProfileTypeScreen.routeName),
                  child: Center(
                    child: Text(
                      "SKIP".tr(ko: '건너뛰기'),
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: Theme.of(context).colorScheme.onBackground.withAlpha(125),
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                  ),
                ),
                spaceXl,
              ],
            );
          },
        ),
      ),
    );
  }
}
