import '../../core/helpers/api.dart';
import '../models/post_model.dart';

class PostService {
  final Api _api = Api();

  final String _baseUrl = 'https://jsonplaceholder.typicode.com';

  /// GET
  Future<List<PostModel>> getAllPosts() async {
    final data = await _api.get(url: '$_baseUrl/posts');

    List<PostModel> posts = [];
    for (var item in data) {
      posts.add(PostModel.fromJson(item));
    }
    return posts;
  }

  /// POST
  Future<void> addPost(PostModel post) async {
    await _api.post(url: '$_baseUrl/posts', body: post.toJson());
  }

  /// DELETE
  Future<void> deletePost(int id) async {
    await _api.delete(url: '$_baseUrl/posts/$id');
  }
}
