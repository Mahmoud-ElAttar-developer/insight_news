import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:insight_news/Feutres/News/cubit/news_cubit.dart';
import 'package:insight_news/Feutres/News/cubit/news_state.dart';

class NewsListBuilder extends StatelessWidget {
  const NewsListBuilder({super.key, this.category});

  final String? category;

  @override
  Widget build(BuildContext context) {
    // context.read<NewsCubit>().getNewsByCategory('general');
    return BlocBuilder<NewsCubit, NewsState>(
      builder: (context, state) {
        if (state is NewsByCategorySuscessState) {
          var newsModel = state.model;
          return ListView.builder(
            itemCount: newsModel.articles?.length ?? 0,
            itemBuilder: (context, index) {
              var data = newsModel.articles![index];
              return GestureDetector(
                onTap: () {
                  context.push('/details', extra: data);
                },
                child: Container(
                  margin: EdgeInsets.only(top: 10),
                  decoration: BoxDecoration(
                    color: Theme.of(context).primaryColor,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Image.network(
                          data.image ?? '',
                          fit: BoxFit.cover,
                          width: 130,
                          height: 100,
                          errorBuilder: (context, error, stackTrace) {
                            return SizedBox(
                              width: 130,
                              height: 100,
                              child: Icon(
                                Icons.error,
                                color: Theme.of(context).canvasColor,
                              ),
                            );
                          },
                        ),
                      ),

                      Gap(10),

                      Expanded(
                        child: Column(
                          children: [
                            Text(
                              data.title ?? '',
                              style: Theme.of(context).textTheme.bodyMedium
                                  ?.copyWith(
                                    color: Theme.of(context).canvasColor,
                                  ),

                              maxLines: 3,
                              overflow: TextOverflow.ellipsis,
                            ),
                            Gap(10),
                            Text(
                              data.source?.name ?? '',
                              style: Theme.of(context).textTheme.bodyMedium
                                  ?.copyWith(
                                    color: Theme.of(context).highlightColor,
                                  ),

                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            Gap(10),
                            Row(
                              children: [
                                Text(
                                  'Read More',
                                  style: Theme.of(context).textTheme.bodyMedium
                                      ?.copyWith(
                                        color: Theme.of(context).canvasColor,
                                      ),
                                ),
                                Gap(5),
                                Icon(
                                  Icons.menu_open_outlined,
                                  size: 19,
                                  color: Theme.of(context).canvasColor,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        } else if (state is NewsByCategoryErrorState) {
          return Center(child: Text(state.error));
        } else {
          return Center(child: CircularProgressIndicator());
        }
      },
    );
  }
}
