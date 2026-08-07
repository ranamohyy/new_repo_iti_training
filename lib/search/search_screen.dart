import 'package:flutter/material.dart';
import 'package:iti_projects/search/search_result.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: 
      Center(child: 
      TextField(
        onSubmitted: (value) => Navigator.of(context).push(
          MaterialPageRoute(builder: (context) => SearchResult(query: value),)
        ),
        decoration: InputDecoration(hintText: 'search'),
      ),
      ),
      
    );
  }
}
