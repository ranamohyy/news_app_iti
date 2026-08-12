import 'package:flutter/material.dart';
import 'package:g6news_app/features/details_Screen/details_Screen.dart';
import '../../../../models/news_model.dart';
import '../../../../widgets/news_item.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});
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
        leadingWidth: 45,
        backgroundColor: Colors.grey.shade200,
        leading: Padding(
          padding: const EdgeInsets.only(left: 8.0),
          child: CircleAvatar(
            backgroundColor: Colors.white,
            child: Icon(Icons.menu),
          ),
        ),
        actions: [
          CircleAvatar(
            backgroundColor: Colors.white,
            child: Icon(Icons.search),
          ),
          SizedBox(width: 12),
          CircleAvatar(
            backgroundColor: Colors.white,
            child: Icon(Icons.notifications_none),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            SizedBox(height: 12),

            ///===========Header=========================
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Breaking News',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
                Text(
                  'Show More',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Color(0xff2C57F0),
                  ),
                ),
              ],
            ),
            SizedBox(height: 12),
            Image.asset('assets/images/breakingNews.png', height: 140),
            SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'News For You',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
                Text(
                  'Show More',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Color(0xff2C57F0),
                  ),
                ),
              ],
            ),

            ///============================================
            Expanded(
              child: ListView.separated(
                separatorBuilder: (context, index) => Divider(height: 25),
                itemCount: data.length,
                itemBuilder: (context, i) {
                  return GestureDetector(
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) =>
                              DetailsScreen(newsModel: data[i]),
                        ),
                      );
                    },
                    child: NewsItem(newsModel: data[i]),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
