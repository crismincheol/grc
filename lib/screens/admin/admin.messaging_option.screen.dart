import 'package:fireflutter/fireflutter.dart';
import 'package:flutter/material.dart';
import 'package:grc/services/translation.service.dart';

class AdminMessagingOptionScreen extends StatefulWidget {
  static const String routeName = '/AdminMessagingOption';
  const AdminMessagingOptionScreen({super.key});

  @override
  State<AdminMessagingOptionScreen> createState() => _AdminMessagingOptionScreenState();
}

class _AdminMessagingOptionScreenState extends State<AdminMessagingOptionScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Messaging Option'.tr(ko: '메시징 옵션')),
      ),
      body: Column(
        children: [
          PushNotificationSetting(
            action: ActionType.userCreate.name,
            categoryId: AdminNotificationOptions.notifyOnNewUser,
            toogleValue: true,
            builder: (setting) => ListTile(
              leading: Icon(setting == null ? Icons.notifications_active : Icons.notifications_off),
              title: Text('Notify on new user'.tr(ko: '신규 사용자 알림')),
            ),
          ),
          PushNotificationSetting(
            action: ActionType.reportCreate.name,
            categoryId: AdminNotificationOptions.notifyOnNewReport,
            toogleValue: true,
            builder: (setting) => ListTile(
              leading: Icon(setting == null ? Icons.notifications_active : Icons.notifications_off),
              title: Text('Notify on new report'.tr(ko: '신규 신고 알림')),
            ),
          ),
        ],
      ),
    );
  }
}
