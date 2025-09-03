import 'package:fireflutter/fireflutter.dart';

class CacheService {
  static CacheService? _instance;
  static CacheService get instance => _instance ??= CacheService._();

  // Posts Cache
  Map<String, List<Post>> userPosts = {};

  Map<String, Post> post = {};

  CacheService._();
}
