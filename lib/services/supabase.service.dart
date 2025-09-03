import 'package:grc/global.dart';
import 'package:supabase_flutter/supabase_flutter.dart' hide User;
import 'package:fireflutter/fireflutter.dart';

class SupabaseService {
  static SupabaseService? _instance;
  static SupabaseService get instance => _instance ??= SupabaseService._();

  bool initialized = false;
  SupabaseService._();
  init() async {
    initialized = true;
    await Supabase.initialize(
      url: 'https://cxgsvumwzwtxeldjtfuf.supabase.co',
      anonKey:
          'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImN4Z3N2dW13end0eGVsZGp0ZnVmIiwicm9sZSI6ImFub24iLCJpYXQiOjE2OTcxNzc2NjEsImV4cCI6MjAxMjc1MzY2MX0.SjRgr-W0AAjMRJ5ovXmoLmkNvh43NpLiifA96A9MQjI',
    );
  }

  onUserCreate(User user) async {
    if (initialized == false) return;
    await supabase.from('grc').insert({
      'type': 'user',
      'id': user.uid,
      'uid': user.uid,
      'name': user.name,
    });
  }

  onUserUpdate(User user) async {
    if (initialized == false) return;
    try {
      await supabase.from('grc').upsert(
        {
          'type': 'user',
          'id': user.uid,
          'uid': user.uid,
          'name': user.name,
        },
        onConflict: 'id',
      );
    } catch (e) {
      dog(e.toString());
    }
  }

  onUserDelete(User user) async {
    if (initialized == false) return;
    await supabase.from('grc').delete().eq('id', user.uid);
  }

  onPostCreate(Post post) async {
    if (initialized == false) return;
    await supabase.from('grc').insert({
      'type': 'post',
      'id': post.id,
      'title': post.title,
      'content': post.content,
      'uid': post.uid,
      'category': post.categoryId,
    });
  }

  onPostUpdate(Post post) async {
    if (initialized == false) return;
    await supabase.from('grc').upsert(
      {
        'type': 'post',
        'id': post.id,
        'title': post.title,
        'content': post.content,
        'uid': post.uid,
        'category': post.categoryId,
      },
      onConflict: 'id',
    );
  }

  onCommentCreate(Comment comment) async {
    if (initialized == false) return;
    await supabase.from('grc').insert({
      'type': 'comment',
      'id': comment.id,
      'content': comment.content,
      'uid': comment.uid,
    });
  }

  onCommentUpdate(Comment comment) async {
    if (initialized == false) return;
    await supabase.from('grc').upsert(
      {
        'type': 'comment',
        'id': comment.id,
        'content': comment.content,
      },
      onConflict: 'id',
    );
  }
}
