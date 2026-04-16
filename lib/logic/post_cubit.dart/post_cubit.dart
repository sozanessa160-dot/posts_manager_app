import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/services/post_service.dart';
import '../../data/models/post_model.dart';
import 'post_state.dart';

class PostCubit extends Cubit<PostState> {
  final PostService postService;

  PostCubit(this.postService) : super(PostInitial());

  //GET
  Future<void> getAllPosts() async {
    emit(PostLoading());
    try {
      final posts = await postService.getAllPosts();
      emit(PostLoaded(posts));
    } catch (e) {
      emit(PostError(e.toString()));
    }
  }

  // DELETE
  Future<void> deletePost(int id) async {
    try {
      await postService.deletePost(id);

      if (state is PostLoaded) {
        final currentPosts = (state as PostLoaded).posts;
        final updatedPosts = currentPosts
            .where((post) => post.id != id)
            .toList();
        emit(PostLoaded(updatedPosts));
      }
    } catch (e) {
      emit(PostError("Failed to delete post"));
    }
  }

  //ADD
  Future<void> addPost(PostModel post) async {
    try {
      await postService.addPost(post);
      getAllPosts();
    } catch (e) {
      emit(PostError("Failed to add post"));
    }
  }
}
