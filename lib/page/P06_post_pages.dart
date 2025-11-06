import 'package:first_app/controllers/post_controller.dart';
import 'package:first_app/models/post_model.dart';
import 'package:first_app/services/post_service.dart';
import 'package:flutter/material.dart';

class PostPage extends StatefulWidget {
  @override
  State<PostPage> createState() => _PostPageState();
}

class _PostPageState extends State<PostPage> {
  List<Post> posts = List.empty();
  bool isLoading = false;
  PostController controller = PostController(PostFirebaseService());

  @override
  void initState() {
    super.initState();
    controller.onSync.listen((bool syncState) {
      setState(() {
        isLoading = syncState;
      });
    });
  }

  void _getPosts() async {
    var newPosts = await controller.fetchPosts();
    setState(() {
      posts = newPosts;
    });
  }

  Widget get body => isLoading
      ? CircularProgressIndicator()
      : ListView.builder(
          itemCount: posts.isNotEmpty ? posts.length : 1,
          itemBuilder: (context, index) {
            if (posts.isNotEmpty) {
              return CheckboxListTile(
                title: Text(posts[index].title),
                value: posts[index].isRead,
                onChanged: (value) {
                  posts[index].isRead = value!;
                  controller.editPosts(posts[index]);
                },
              );
            }
            return Center(child: Text('Tap button to fetch posts'));
          },
        );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text('Posts'),
      ),
      body: Center(child: body),
      floatingActionButton: FloatingActionButton(
        onPressed: _getPosts,
        child: Icon(Icons.add),
      ),
    );
  }
}
