import 'package:flutter/material.dart';
import 'package:g6news_app/models/news_model.dart';
import '../core/helpers/app_text_styles.dart';

class SearchItem extends StatelessWidget {
  const SearchItem({super.key, required this.newsModel});
  final NewsModel newsModel;
  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 20,
      children: [
        Expanded(
          flex: 2,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(newsModel.name, style: AppTextStyles.kText16Black),
              Text(
                newsModel.desc,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),

        Expanded(child: Image.network(newsModel.image)),
      ],
    );
  }
}
