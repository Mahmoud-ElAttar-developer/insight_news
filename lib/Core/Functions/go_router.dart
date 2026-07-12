import 'package:go_router/go_router.dart';
import 'package:insight_news/Core/news_model/article.dart';
import 'package:insight_news/Feutres/Home/nave_bar.dart';
import 'package:insight_news/Feutres/News/news_details_view.dart';
import 'package:insight_news/Feutres/Upload/upload.dart';
import 'package:insight_news/splash_view.dart';

final router = GoRouter(
  routes: [
    GoRoute(path: '/', builder: (context, state) => const SplashView()),

    GoRoute(path: '/navbar', builder: (context, state) => const NavBarView()),

    GoRoute(path: '/Upload', builder: (context, state) => const UploadView()),
    GoRoute(
      path: '/details',
      builder: (context, state) {
        // استخراج الـ model المرسل عبر الـ extra
        final article = state.extra as Article;
        return NewsDetailsView(model: article);
      },
    ),
  ],
);
