import 'package:flutter/material.dart';
import 'package:g6news_app/widgets/search_item.dart';

import '../../models/news_model.dart';
import '../details_Screen/details_Screen.dart';

class SearchResultScreen extends StatelessWidget {
  SearchResultScreen({super.key});
  List<NewsModel> data = [
    NewsModel(
      date: '21 june 2025',
      name: 'Author 1',
      desc: 'Chhattisgarh Polls: Ex Cong MLA Blames TS Deo For Losing Power',
      image:
          'https://plus.unsplash.com/premium_photo-1707080369554-359143c6aa0b?fm=jpg&q=60&w=3000&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTN8fG5ld3N8ZW58MHx8MHx8fDA%3D',
    ),
    NewsModel(
      date: '21 june 2025',
      name: 'Author 2',
      desc: 'Chhattisgarh Polls: Ex Cong MLA Blames TS Deo For Losing Power',
      image:
          'https://img.magnific.com/free-photo/3d-rendering-illustration-letter-blocks-forming-word-news-white-background_181624-60840.jpg',
    ),
    NewsModel(
      date: '21 june 2025',
      name: 'Author 2',
      desc: 'Chhattisgarh Polls: Ex Cong MLA Blames TS Deo For Losing Power',
      image:
          'https://thumbs.dreamstime.com/b/news-newspapers-folded-stacked-word-wooden-block-puzzle-dice-concept-newspaper-media-press-release-42301371.jpg',
    ),
    NewsModel(
      date: '21 june 2025',
      name: 'Author 2',
      desc: 'Chhattisgarh Polls: Ex Cong MLA Blames TS Deo For Losing Power',
      image:
          'https://img.magnific.com/free-vector/news-grunge-text_460848-9369.jpg?semt=ais_test_b&w=740&q=80',
    ),
    NewsModel(
      date: '21 june 2025',
      name: 'Author 2',
      desc: 'Chhattisgarh Polls: Ex Cong MLA Blames TS Deo For Losing Power',
      image:
          'https://thumbs.dreamstime.com/b/news-newspapers-folded-stacked-word-wooden-block-puzzle-dice-concept-newspaper-media-press-release-42301371.jpg',
    ),
    NewsModel(
      date: '21 june 2025',
      name: 'Author 2',
      desc: 'Chhattisgarh Polls: Ex Cong MLA Blames TS Deo For Losing Power',
      image:
          'https://img.magnific.com/free-vector/news-grunge-text_460848-9369.jpg?semt=ais_test_b&w=740&q=80',
    ),
    NewsModel(
      date: '21 june 2025',
      name: 'Author 2',
      desc: 'Chhattisgarh Polls: Ex Cong MLA Blames TS Deo For Losing Power',
      image:
          'https://img.magnific.com/free-vector/news-grunge-text_460848-9369.jpg?semt=ais_test_b&w=740&q=80',
    ),
    NewsModel(
      date: '21 june 2025',
      name: 'Author 2',
      desc: 'Chhattisgarh Polls: Ex Cong MLA Blames TS Deo For Losing Power',
      image:
          'https://img.magnific.com/free-vector/news-grunge-text_460848-9369.jpg?semt=ais_test_b&w=740&q=80',
    ),
    NewsModel(
      date: '21 june 2025',
      name: 'Author 2',
      desc: 'Chhattisgarh Polls: Ex Cong MLA Blames TS Deo For Losing Power',
      image:
          'https://img.magnific.com/free-vector/news-grunge-text_460848-9369.jpg?semt=ais_test_b&w=740&q=80',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade200,
      appBar: AppBar(
        backgroundColor: Colors.grey.shade200,
        centerTitle: true,
        leadingWidth: 45,
        leading: GestureDetector(
          onTap: () {
            Navigator.pop(context);
          },
          child: Padding(
            padding: const EdgeInsets.only(left: 8.0),
            child: CircleAvatar(
              backgroundColor: Colors.white,
              child: Icon(Icons.arrow_back_ios_rounded),
            ),
          ),
        ),
        title: Text(
          'Search Result ',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView.separated(
        separatorBuilder: (context, index) => Divider(height: 25),
        itemCount: data.length,
        itemBuilder: (context, i) {
          return GestureDetector(
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => DetailsScreen(newsModel: data[i]),
                ),
              );
            },
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: SearchItem(newsModel: data[i]),
            ),
          );
        },
      ),
    );
  }
}
