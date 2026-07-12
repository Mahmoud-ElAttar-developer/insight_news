import 'package:buttons_tabbar/buttons_tabbar.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:insight_news/Core/Utiles/app_colors.dart';
import 'package:insight_news/Feutres/News/cubit/news_cubit.dart';
import 'package:insight_news/Feutres/News/cubit/news_state.dart';
import 'package:insight_news/Feutres/News/widgets/news_home_header.dart';
import 'package:insight_news/Feutres/News/widgets/news_list.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class NewsView extends StatefulWidget {
  const NewsView({super.key});

  @override
  State<NewsView> createState() => _NewsViewState();
}

class _NewsViewState extends State<NewsView> {
  int activeIndex = -1;

  @override
  void initState() {
    super.initState();
    context.read<NewsCubit>().getNewsBySlider('general');
    // context.read<NewsCubit>().getNewsByCategory('general');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: DefaultTabController(
          length: 8,

          child: Column(
            children: [
              HomeHeader(),
              Gap(20),
              BlocBuilder<NewsCubit, NewsState>(
                builder: (context, state) {
                  // context.read<NewsCubit>().getNewsBySlider('general');
                  if (state is NewsSliderSuscessState) {
                    // var newsModel = state.model;
                    return CarouselSlider.builder(
                      carouselController: CarouselSliderController(),
                      itemCount: state.model.articles?.length ?? 0,
                      itemBuilder:
                          (
                            BuildContext context,
                            int itemIndex,
                            int pageViewIndex,
                          ) => ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: Image.network(
                              state.model.articles![itemIndex].image ?? '',
                              fit: BoxFit.cover,
                              // كود حماية: إذا كانت الصورة تالفة أو الرابط مكسور يعرض صورة رمادية بديلة
                              errorBuilder: (context, error, stackTrace) {
                                return Container(
                                  color: Colors.grey,
                                  child: const Icon(
                                    Icons.broken_image,
                                    color: Colors.white,
                                  ),
                                );
                              },
                            ),
                          ),
                      options: CarouselOptions(
                        height: 170.0,
                        aspectRatio: 16 / 9,
                        viewportFraction: 0.8,
                        initialPage: 0,
                        enableInfiniteScroll: true,
                        reverse: false,
                        autoPlay: true,
                        autoPlayInterval: const Duration(seconds: 3),
                        autoPlayAnimationDuration: const Duration(
                          milliseconds: 800,
                        ),
                        autoPlayCurve: Curves.fastOutSlowIn,
                        enlargeCenterPage: true,
                        scrollDirection: Axis.horizontal,
                        onPageChanged: (index, reason) {
                          setState(() {
                            activeIndex = index;
                          });
                        },
                      ),
                    );
                  }
                  return const Center(child: CircularProgressIndicator());
                },
              ),

              Gap(20),

              SmoothPageIndicator(
                controller: PageController(initialPage: activeIndex),
                count: 8,
                axisDirection: Axis.horizontal,
                effect: ScrollingDotsEffect(
                  dotHeight: 10,
                  dotWidth: 10,
                  spacing: 7.0,
                  activeDotScale: 1.5,

                  dotColor: Colors.grey,
                  activeDotColor: AppColors.lemonadacolor,
                ),
              ),

              //  if (value.isEmpty) {
              //     context.read<NewsCubit>().getNewsBySearch('');
              //   } else {
              //     context.read<NewsCubit>().getNewsBySearch(value);
              //   }
              Gap(20),
              ButtonsTabBar(
                onTap: (index) {
                  if (index == 0) {
                    context.read<NewsCubit>().getNewsByCategory('world');
                  } else if (index == 1) {
                    context.read<NewsCubit>().getNewsByCategory(
                      'entertainment',
                    );
                  } else if (index == 2) {
                    context.read<NewsCubit>().getNewsByCategory('sports');
                  } else if (index == 3) {
                    context.read<NewsCubit>().getNewsByCategory('business');
                  } else if (index == 4) {
                    context.read<NewsCubit>().getNewsByCategory('science');
                  } else if (index == 5) {
                    context.read<NewsCubit>().getNewsByCategory('health');
                  } else if (index == 6) {
                    context.read<NewsCubit>().getNewsByCategory('Nation');
                  } else if (index == 7) {
                    context.read<NewsCubit>().getNewsByCategory('Technology');
                  }
                },

                contentPadding: const EdgeInsets.symmetric(horizontal: 10),
                buttonMargin: const EdgeInsets.only(right: 15),
                backgroundColor: Theme.of(context).primaryColor,
                unselectedBackgroundColor: Theme.of(context).cardColor,
                labelStyle: TextStyle(
                  color: Theme.of(context).canvasColor,
                  fontWeight: FontWeight.bold,
                ),
                tabs: [
                  // الأزرار الأربعة المكتوبة عندك هنا بالأسفل لا تغيرها
                  Tab(icon: Icon(Icons.join_full), text: 'world'),
                  Tab(
                    icon: Icon(Icons.energy_savings_leaf),
                    text: 'Entertainment',
                  ),
                  Tab(
                    icon: Icon(Icons.sports_baseball_rounded),
                    text: 'Sports',
                  ),
                  Tab(icon: Icon(Icons.business), text: 'business'),
                  Tab(icon: Icon(Icons.science), text: 'Science'),
                  Tab(icon: Icon(Icons.health_and_safety), text: 'Health'),
                  Tab(icon: Icon(Icons.flag), text: 'Nation'),
                  Tab(
                    icon: Icon(Icons.electric_bolt_rounded),
                    text: 'Technology',
                  ),
                ],
              ),
              Gap(20),

              // unselectedBorderColor:,
              Expanded(
                child: TabBarView(
                  children: [
                    NewsListBuilder(),
                    NewsListBuilder(),
                    NewsListBuilder(),
                    NewsListBuilder(),
                    NewsListBuilder(),
                    NewsListBuilder(),
                    NewsListBuilder(),
                    NewsListBuilder(),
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
