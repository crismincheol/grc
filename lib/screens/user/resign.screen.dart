import 'package:fireflutter/fireflutter.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:grc/global.dart';
import 'package:grc/screens/entry/entry.screen.dart';
import 'package:grc/services/translation.service.dart';
import 'package:grc/widgets/grc.sliver.scroll_view.dart';
import 'package:grc/widgets/page_padding.dart';

class ResignScreen extends StatefulWidget {
  static const String routeName = '/resign';
  const ResignScreen({super.key});

  @override
  State<ResignScreen> createState() => _ResignScreenState();
}

class _ResignScreenState extends State<ResignScreen> {
  @override
  Widget build(BuildContext context) {
    return GrcSliverScrollView(
      title: 'Resign'.tr(ko: '탈퇴'),
      child: Column(
        children: [
          spaceXxl,
          spaceXl,
          PagePadding.xl(
            child: Text(
              "Do you want to resign? Your account will be deleted!".tr(ko: '정말 탈퇴하시겠습니까? 탈퇴 후에는 복구가 불가능합니다.'),
              style: Theme.of(context).textTheme.bodyLarge,
              textAlign: TextAlign.center,
            ),
          ),
          spaceXl,
          ElevatedButton(
            style: TextButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.error,
            ),
            onPressed: () async {
              final re = await confirm(
                  context: context,
                  title: "Resign".tr(ko: '탈퇴'),
                  message: "Are you sure you want to resign? We will not be able to revert this."
                      .tr(ko: '정말 탈퇴하시겠습니까? 탈퇴 후에는 복구가 불가능합니다.'));
              if (re != true) return;
              try {
                await UserService.instance.deleteDocuments();
                await UserService.instance.signOut();
                if (!mounted) return;
                alert(context: context, title: 'Thank you', message: 'You have resigned.').then(
                  (value) => context.go(EntryScreen.routeName),
                );
              } catch (e) {
                toast(title: 'Error', message: e.toString());
              }
            },
            child: Text(
              "Resign".tr(ko: '탈퇴'),
              style: TextStyle(color: Theme.of(context).colorScheme.onError),
            ),
          ),
          spaceXxl,
          spaceXxl,
        ],
      ),
    );
  }
}
