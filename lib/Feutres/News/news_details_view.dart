import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:insight_news/Core/news_model/article.dart';
import 'package:url_launcher/url_launcher.dart';

class NewsDetailsView extends StatelessWidget {
  const NewsDetailsView({super.key, required this.model});

  final Article model;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // -------------------------AppBar-------------------------
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
        ),
        // تأكد من مراجعة اسم اللون في ملف AppColors لديك (سواء كان containerBg أو container8g)
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      ),

      // -------------------------Body-------------------------
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: SingleChildScrollView(
          // مضاف لتفادي مشاكل الـ Overflow عند زيادة النصوص
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // عرض صورة الخبر
              ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: model.image != null && model.image!.isNotEmpty
                    ? Image.network(model.image!, fit: BoxFit.cover)
                    : const SizedBox(
                        height: 200,
                        child: Center(child: Icon(Icons.image_not_supported)),
                      ),
              ),
              const Gap(20),

              // عنوان الخبر
              Text(
                model.title ?? '',
                style: Theme.of(context).textTheme.displayLarge?.copyWith(
                  fontSize: 18,
                  color: Theme.of(context).canvasColor,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const Gap(10),

              // تفاصيل الخبر أو الوصف (الأسطر المفقودة في الشرح بين 31 و 64)
              Text(
                model.description ?? '',
                style: Theme.of(context).textTheme.displaySmall?.copyWith(
                  fontSize: 14,
                  color: Theme.of(context).canvasColor,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const Gap(15),

              // مصدر الخبر (الظاهر في السطر 68)
              Text(
                model.source?.name ?? '',
                style: Theme.of(context).textTheme.displaySmall?.copyWith(
                  fontSize: 14,
                  color: Theme.of(context).canvasColor,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),

      // -------------------------BottomNavigationBar-------------------------
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(10),
        child: SizedBox(
          height: 50,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Theme.of(context).cardColor,
              foregroundColor: Theme.of(context).canvasColor,
              shape: ContinuousRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
            ),
            onPressed: () async {
              // فتح رابط الخبر المتصفح الخارجي
              if (model.url != null && model.url!.isNotEmpty) {
                final Uri url = Uri.parse(model.url!);
                if (!await launchUrl(
                  url,
                  mode: LaunchMode.externalApplication,
                )) {
                  throw Exception('Could not launch $url');
                }
              }
            },
            child: Text(
              'GO TO WEBSITE',
              style: Theme.of(context).textTheme.displaySmall?.copyWith(
                fontSize: 18,
                color: Theme.of(context).canvasColor,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
