import 'dart:convert';

import 'package:demo/infinite_post/model/post.dart';
import 'package:demo/infinite_post/post_bloc/post_events.dart';
import 'package:demo/infinite_post/post_bloc/post_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as https;

class PostBloc extends Bloc<PostEvents, PostState> {
  PostBloc()
    : super(
        PostState(
          status: Status.loadInitial,
          postList: [],
          itemCount: 0,
          endItem: false,
        ),
      ) {
    on<OnScroll>(onScroll);
    on<onInitialLoad>(_onInitialLoad);
  }
  void onScroll(OnScroll event, Emitter<PostState> emit) async {
    emit(state.copyWith(status: Status.loadMore));
    List<Post>? post = await fetchPost(state.itemCount);
    if (post != null) {
      if (post.isEmpty) {
        emit(state.copyWith(endItem: true));
        return;
      }
      int newItemCount = state.itemCount + post.length;
      emit(
        state.copyWith(
          status: Status.loadMoreCompleted,
          postList: [...state.postList, ...post],
          itemCount: newItemCount,
        ),
      );
    } else {
      emit(state.copyWith(status: Status.error));
    }
  }

  void _onInitialLoad(onInitialLoad event, Emitter<PostState> emit) async {
    emit(state.copyWith(status: Status.loadInitial));
    List<Post>? post = await fetchPost(state.itemCount);
    if (post != null) {
      if (post.isEmpty) {
        emit(state.copyWith(endItem: true));
        return;
      }
      int newItemCount = state.itemCount + post.length;
      emit(
        state.copyWith(
          status: Status.loadMoreCompleted,
          postList: [...state.postList, ...post],
          itemCount: newItemCount,
        ),
      );
    } else {
      emit(state.copyWith(status: Status.error));
    }
  }

  Future<List<Post>?>? fetchPost(int? page) async {
    if (page == null) return [];
    String url = 'jsonplaceholder.typicode.com/posts';
    try {
      final response = await https.get(
        Uri.https('jsonplaceholder.typicode.com', '/posts', {
          '_start': '$page',
          '_limit': '10',
        }),
        headers: {
          'User-Agent':
              'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:149.0) Gecko/20100101 Firefox/149.0',
          'Accept':
              'text/html,application/xhtml+xml,application/xml;q=0.9,/;q=0.8',
        },
      );

      final data = json.decode(response.body) as List;
      return data.map((e) => Post.fromJson(e)).toList();
    } catch (e) {
      return null;
    }
  }
}
