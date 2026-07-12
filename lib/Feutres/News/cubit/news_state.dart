import 'package:insight_news/Core/news_model/news_model.dart';

class NewsState {}

class NewsInitial extends NewsState {}

// -----------------------------Category------------------------------

class NewsByCategoryLoadingState extends NewsState {}

class NewsByCategorySuscessState extends NewsState {
  late final NewsModel model;
  NewsByCategorySuscessState({required this.model});
}

class NewsByCategoryErrorState extends NewsState {
  final String error;
  NewsByCategoryErrorState({required this.error});
}

// -----------------------------Search------------------------------
class NewsBySearchLoadingState extends NewsState {}

class NewsBySearchSuscessState extends NewsState {
  late final NewsModel model;
  NewsBySearchSuscessState({required this.model});
}

class NewsBySearchErrorState extends NewsState {
  final String error;
  NewsBySearchErrorState({required this.error});
}

// -----------------------------Slider------------------------------
class NewsSliderLoadingState extends NewsState {}

class NewsSliderSuscessState extends NewsState {
  late final NewsModel model;
  NewsSliderSuscessState({required this.model});
}

class NewsSliderErrorState extends NewsState {
  final String error;
  NewsSliderErrorState({required this.error});
}
