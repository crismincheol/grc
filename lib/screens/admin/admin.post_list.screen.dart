import 'package:fireflutter/fireflutter.dart';
import 'package:flutter/material.dart';
import 'package:grc/services/translation.service.dart';

class AdminPostListScreen extends StatefulWidget {
  static const String routeName = '/AdminPostList';
  const AdminPostListScreen({super.key});

  @override
  State<AdminPostListScreen> createState() => _AdminPostListScreenState();
}

class _AdminPostListScreenState extends State<AdminPostListScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          key: const Key('AdminPostListBackButton'),
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back),
        ),
        title: Text('AdminPostList'.tr(ko: '게시물 목록')),
      ),
      body: PostListView(
        itemBuilder: (BuildContext _, Post post) {
          return PostCard(
            post: post,
            color: Theme.of(context).colorScheme.onBackground.withOpacity(0.05),
          );
        },
      ),
    );
  }
}
