import 'package:demo/infinite_post/model/post.dart';
import 'package:equatable/equatable.dart';

enum Status { loadInitial, loadMore, loadMoreCompleted, error }

class PostState extends Equatable {
  final Status status;
  final List<Post> postList;
  final int itemCount;
  final bool endItem;
  const PostState({
    required this.status,
    required this.postList,
    required this.itemCount,
    required this.endItem,
  });

  PostState copyWith({
    Status? status,
    List<Post>? postList,
    int? itemCount,
    bool? endItem,
  }) {
    return PostState(
      status: status ?? this.status,
      postList: postList ?? this.postList,
      itemCount: itemCount ?? this.itemCount,
      endItem: endItem ?? this.endItem,
    );
  }

  @override
  List<Object?> get props => [postList, status, endItem, itemCount];
}
