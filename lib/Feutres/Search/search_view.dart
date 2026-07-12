import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:insight_news/Feutres/News/cubit/news_cubit.dart';
import 'package:insight_news/Feutres/Search/widgets/news_list.dart';

class SearchView extends StatelessWidget {
  const SearchView({super.key});

  @override
  Widget build(BuildContext context) {
    context.read<NewsCubit>().getNewsBySearch('general');
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Search View',
          style: Theme.of(context).textTheme.displayLarge,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            TextFormField(
              // onFieldSubmitted: (value) => context.read<NewsCubit>().getNewsBySearch(value),
              style: Theme.of(context).textTheme.displayMedium,
              cursorColor: Theme.of(context).canvasColor,
              onChanged: (value) {
                if (value.isEmpty) {
                  context.read<NewsCubit>().getNewsBySearch('');
                } else {
                  context.read<NewsCubit>().getNewsBySearch(value);
                }
              },

              decoration: InputDecoration(
                filled: true,
                fillColor: Theme.of(context).primaryColor,
                focusedBorder: OutlineInputBorder(),
                enabledBorder: OutlineInputBorder(),
                prefixIcon: Icon(
                  Icons.search,
                  color: Theme.of(context).canvasColor,
                ),
                border: OutlineInputBorder(),
                hintText: 'Search for news',
              ),
            ),
            Gap(20),

            Expanded(child: NewsSearchListBuilder()),
          ],
        ),
      ),
    );
  }
}
