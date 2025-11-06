import 'dart:async';
import 'package:first_app/models/post_model.dart';
import 'package:first_app/services/post_service.dart';

class PostController {
  List<Post> posts = List.empty();
  final PostService service;

  StreamController<bool> onSyncController = StreamController();
  Stream<bool> get onSync => onSyncController.stream;

  PostController(this.service);

  Future<List<Post>> fetchPosts() async {
    onSyncController.add(true);
    posts = await service.getPosts();
    onSyncController.add(false);
    return posts;
  }

  Future<void> editPosts(Post post) async {
    onSyncController.add(true);
    await service.updatePost(post);
    onSyncController.add(false);
  }
}
