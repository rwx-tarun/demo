import 'package:demo/infinite_post/model/post.dart';
import 'package:demo/infinite_post/post_bloc/post_bloc.dart';
import 'package:demo/infinite_post/post_bloc/post_events.dart';
import 'package:demo/infinite_post/post_bloc/post_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class InfiniteListView extends StatefulWidget {
  InfiniteListView({super.key});

  @override
  State<InfiniteListView> createState() => _InfiniteListViewState();
}

class _InfiniteListViewState extends State<InfiniteListView> {
  ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(onScroll);
  }

  void onScroll() {
    if (_scrollController.offset >
        _scrollController.position.maxScrollExtent * 0.9) {
      context.read<PostBloc>().add(OnScroll());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<PostBloc, PostState>(
        builder: (context, state) {
          if (state.status == Status.loadInitial) {
            return Center(child: CircularProgressIndicator());
          }

          if (state.status == Status.error) {
            return Center(child: Text("error occured"));
          }

          int itemCount = state.status == Status.loadMore
              ? state.itemCount + 1
              : state.itemCount;
          return ListView.builder(
            controller: _scrollController,
            itemCount: itemCount,
            itemBuilder: (cnt, idx) {
              if (idx < state.postList.length) {
                final item = state.postList[idx];
                return PostListItem(post: item);
              } else if (state.endItem == false) {
                return Center(child: CircularProgressIndicator());
              }
            },
          );
          return Center(child: CircularProgressIndicator());
        },
      ),
    );
  }
}

class PostListItem extends StatelessWidget {
  const PostListItem({required this.post, super.key});

  final Post post;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return ListTile(
      leading: Text('${post.id}', style: textTheme.bodySmall),
      title: Text(post.title),
      isThreeLine: true,
      subtitle: Text(post.body ?? ""),
      dense: true,
    );
  }
}
