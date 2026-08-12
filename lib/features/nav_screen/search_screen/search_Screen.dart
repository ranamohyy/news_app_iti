import 'package:flutter/material.dart';
import 'package:g6news_app/features/search_results/search_result_screen.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        backgroundColor: Colors.grey.shade50,
        title: Text('Search'),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      onFieldSubmitted: (value) {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => SearchResultScreen(),
                          ),
                        );
                      },
                      decoration: InputDecoration(
                        prefixIcon: Icon(Icons.search),
                        suffixIcon: IconButton(
                          onPressed: () {},
                          icon: Icon(Icons.close),
                        ),
                        filled: true,
                        fillColor: Color(0xffF0EFF0),
                        hintText: 'Search',
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Color(0xffF0EFF0)),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Color(0xff577CD9)),
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                    ),
                  ),
                  TextButton(onPressed: () {}, child: Text('Cancel')),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
