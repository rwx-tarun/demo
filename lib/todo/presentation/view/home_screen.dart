import 'package:demo/todo/presentation/view/stats_screen.dart';
import 'package:demo/todo/presentation/view/todo_screen.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text("Todo App"),
          bottom: const TabBar(
            tabs: [
              Tab(text: "TODO"),
              Tab(text: "STATS"),
            ],
          ),
        ),
        body: const TabBarView(children: [TodoScreen(), StatsScreen()]),
      ),
    );
  }
}
