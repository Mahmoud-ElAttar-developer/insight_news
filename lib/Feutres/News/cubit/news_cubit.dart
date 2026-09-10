// ignore_for_file: strict_top_level_inference

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:insight_news/Core/Services/api_services.dart';

import 'news_state.dart';

class NewsCubit extends Cubit<NewsState> {
  NewsCubit() : super(NewsInitial());



// -----------------------------Category------------------------------
  Future<void> getNewsByCategory(category) async {
    emit(NewsByCategoryLoadingState());
    try {
      ApiServices().getNewsByCategory(category).then((value) {
        if (value != null) {
          emit(NewsByCategorySuscessState(model: value));
        } else {
          emit(NewsByCategoryErrorState(error: "No data available"));
        }
      });
    } catch (e) {
      emit(NewsByCategoryErrorState(error: e.toString()));
    }
  }




// -------------------------------Search-----------------------------
  Future<void> getNewsBySearch(searchText) async {
    emit(NewsBySearchLoadingState());
    try {
      ApiServices().getNewsBySearch(searchText).then((value) {
        if (value != null) {
          emit(NewsBySearchSuscessState(model: value));
        } else {
          emit(NewsBySearchErrorState(error: "No data available"));
        }
      });
    } catch (e) {
      emit(NewsBySearchErrorState(error: e.toString()));
    }
  }



// -----------------------------Slider-------------------------------
  Future<void> getNewsBySlider(category) async {
    emit(NewsSliderLoadingState());
    try {
      ApiServices().getNewsBySlider(category).then((value) {
        if (value != null) {
          emit(NewsSliderSuscessState(model: value));
        } else {
          emit(NewsSliderErrorState(error: "No data available"));
        }
      });
    } catch (e) {
      emit(NewsSliderErrorState(error: e.toString()));
    }
  }
}
