import 'dart:convert';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:first_app/models/post_model.dart';
import 'package:http/http.dart';

abstract class PostService {
  Future<List<Post>> getPosts();
  Future<void> updatePost(Post post);
  Future<Post> addPost(Post post);
}

class PostFirebaseService implements PostService {
  Future<List<Post>> getPosts() async {
    QuerySnapshot qs = await FirebaseFirestore.instance
        .collection('posts')
        .get();
    AllPosts all = AllPosts.fromSnapshot(qs);
    return all.posts;
  }

  @override
  Future<void> updatePost(Post post) async {
    final postsRef = FirebaseFirestore.instance
        .collection("posts")
        .doc(post.dbId);
    await postsRef.update({
      "isRead": post.isRead,
      "timestamp": FieldValue.serverTimestamp(),
    });
  }

  @override
  Future<Post> addPost(Post post) {
    // TODO: implement addPost
    throw UnimplementedError();
  }
}

class PostHttpService implements PostService {
  Client client = Client();

  Future<List<Post>> getPosts() async {
    final response = await client.get(
      Uri.parse('http://10.103.4.90:3000/posts'),
    );

    await Future.delayed(Duration(seconds: 5));

    if (response.statusCode == 200) {
      var all = AllPosts.fromJson(json.decode(response.body));
      return all.posts;
    }
    throw Exception('Fail to load posts');
  }

  @override
  Future<Post> addPost(Post post) {
    // TODO: implement addTodo
    throw UnimplementedError();
  }

  @override
  Future<void> updatePost(Post post) {
    // TODO: implement updatePost
    throw UnimplementedError();
  }
}
