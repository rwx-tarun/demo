import 'package:flutter/material.dart';

class SearchView extends StatefulWidget {
  const SearchView({super.key});

  @override
  State<SearchView> createState() => _SearchViewState();
}

class _SearchViewState extends State<SearchView> {
  SearchController _searchController = SearchController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SearchBar(
        controller: _searchController,
        hintText: "search location",
        onSubmitted: (text) {
          Navigator.of(context).pop(text);
        },
      ),
    );
  }
}
