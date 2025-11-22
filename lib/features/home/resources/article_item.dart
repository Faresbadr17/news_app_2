import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:news_app/core/resources/colors_manager.dart';

import '../../../data/api/models/article_response/Article.dart';
import 'bottom_sheet_view.dart';


class ArticleItem extends StatelessWidget {
  const ArticleItem({super.key, required this.article});
  final Article article;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){
        ShowBottomSheet.showBottomSheet(context: context, article: article);
      },
      child: Container(
        padding: REdgeInsets.all(8),
        decoration: BoxDecoration(
          border: Border.all(color: ColorsManager.white,width: 2),
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: Column(
          children: [
            ClipRRect(borderRadius: BorderRadius.circular(16.r),child: Image.network(article.urlToImage ?? "")),
            SizedBox(height: 10.h,),
            Text(
              article.title ?? "",
              style: Theme.of(context).textTheme.bodyMedium
            ),
            SizedBox(height: 10.h,),
            Row(
              children: [
                Text(
                    "By : ${article.author}",
                    style: Theme.of(context).textTheme.bodySmall
                ),
                Spacer(),
                Text(
                    article.publishedAt ?? "",
                    style: Theme.of(context).textTheme.bodySmall
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
