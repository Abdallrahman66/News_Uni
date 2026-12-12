import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:news_uni/core/utils/app_colors.dart';
import '../../../../details/details_screen.dart';
import '../../view_model/news_cubit.dart';
import '../../view_model/news_state.dart';
import '../widgets/news_articles_list.dart';
import '../widgets/news_app_bar.dart';


class SportsScreen extends StatefulWidget {
  const SportsScreen({super.key});

  @override
  State<SportsScreen> createState() => _SportsScreenState();
}

class _SportsScreenState extends State<SportsScreen> {
  @override
  void initState() {
    super.initState();
    context.read<NewsCubit>().loadSportsNews();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            const NewsAppBar(sectionTitle: 'Sports News'),
            Expanded(
              child: BlocBuilder<NewsCubit, NewsState>(
                builder: (context, state) {
                  return NewsArticlesList(
                    section: state.sports,
                    onRetry: () => context.read<NewsCubit>().loadSportsNews(),
                    onArticleTap: (article) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => DetailsScreen(article: article),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
