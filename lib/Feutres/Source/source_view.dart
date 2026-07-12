import 'package:flutter/material.dart';

class SourceView extends StatelessWidget {
  const SourceView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Source View',
          style: Theme.of(context).textTheme.displayLarge,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: GridView.builder(
          itemCount: 10,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisSpacing: BorderSide.strokeAlignCenter,
            mainAxisSpacing: BorderSide.strokeAlignCenter,
            childAspectRatio: .9,
            crossAxisCount: 2,
          ),
          itemBuilder: (context, index) => Container(
            height: 50,
            width: 50,
            margin: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Theme.of(context).canvasColor,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Column(
              children: [
                AspectRatio(
                  aspectRatio: 1.5,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.asset(
                      'assets/978c4b78d5e31c5f367fb09c879ca2de-transformed 1.png',
                      color: Theme.of(context).primaryColor,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                Spacer(),
                Expanded(
                  child: Text(
                    'ESBN',
                    style: Theme.of(context).textTheme.displaySmall?.copyWith(
                      fontSize: 18,
                      color: Theme.of(context).primaryColor,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                Spacer(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
