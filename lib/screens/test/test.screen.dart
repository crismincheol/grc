import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:grc/screens/home/home.screen.dart';
import 'package:grc/services/translation.service.dart';

class TestScreen extends StatefulWidget {
  static const String routeName = '/Test';
  const TestScreen({super.key});

  @override
  State<TestScreen> createState() => _TestScreenState();
}

class _TestScreenState extends State<TestScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Test'.tr(ko: '테스트')),
      ),
      body: Column(
        children: [
          Text("Test".tr(ko: '테스트')),
          ElevatedButton(
              onPressed: () {
                context.go(HomeScreen.routeName);
              },
              child: Text("Create Test Data".tr(ko: '테스트 데이터 생성'))),
          ElevatedButton(
            onPressed: () {
              context.go(HomeScreen.routeName);
            },
            child: Text("Screenshot all pages".tr(ko: '모든 페이지 스크린샷')),
          ),
        ],
      ),
    );
  }
}
