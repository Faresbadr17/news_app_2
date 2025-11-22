import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:news_app/core/resources/colors_manager.dart';
import 'package:news_app/data/api/models/article_response/Article.dart';
import 'package:url_launcher/url_launcher.dart';

class ShowBottomSheet {
  static void showBottomSheet({
    required BuildContext context,
    required Article article,
  }) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      barrierColor: Colors.black54,
      builder: (context) {
        return NewsBottomSheet(article: article);
      },
    );
  }
}



class NewsBottomSheet extends StatelessWidget {
  final Article article;
  final Uri _url;

  NewsBottomSheet({super.key, required this.article})
      : _url = Uri.parse(article.url ?? '');

  Future<void> _launchUrl(BuildContext context) async {
    try {
      if (article.url == null || article.url!.isEmpty) {

         ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: No link available')),
        );
      }

      String urlString = article.url!;


      if (!urlString.startsWith('http://') && !urlString.startsWith('https://')) {
        urlString = 'https://$urlString';
      }

      final parsedUrl = Uri.parse(urlString);

    } catch (e) {
      print('Error launching URL: $e');
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text( 'Error: ${e.toString()}')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: REdgeInsets.only(
        bottom: 20,
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Container(
          width: 500,
          height: 413.h,
          decoration: BoxDecoration(
            color: ColorsManager.white,
            borderRadius: BorderRadius.all(Radius.circular(16.r)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // الصورة
              ClipRRect(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(16.r),
                  topRight: Radius.circular(16.r),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ClipRRect(
                    borderRadius: BorderRadius.all(Radius.circular(8.r)),
                    child: Image.network(
                      article.urlToImage ?? "",
                      width: double.infinity,
                      height: 200.h,
                      fit: BoxFit.fill,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          width: double.infinity,
                          height: 200.h,
                          color: ColorsManager.grey,
                          child: Icon(Icons.image_not_supported, size: 50.sp),
                        );
                      },
                    ),
                  ),
                ),
              ),

              Padding(
                padding: EdgeInsets.all(16.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      article.title ?? "",
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.inter(
                        color: ColorsManager.black,
                        fontWeight: FontWeight.w600,
                        fontSize: 16.sp,
                        height: 1.4,
                      ),
                    ),
                    SizedBox(height: 30.h),

                    Center(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                            backgroundColor: ColorsManager.black,
                            padding: EdgeInsets.symmetric(
                              horizontal: 70.w,
                              vertical: 15.h,
                            ),
                            minimumSize: Size(200.w, 44.h),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.all(Radius.circular(8.r))
                            )
                        ),
                        onPressed: () {
_launchUrl(context);
                        },
                        child: Text(
                          "View Full Article",
                          style: GoogleFonts.inter(
                            color: ColorsManager.white,
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}